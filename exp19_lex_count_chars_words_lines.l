%{
/* Experiment 19 : count the characters, words and lines of a C program */
#include <stdio.h>

int chars = 0, words = 0, lines = 0;
%}

%%
\n              { lines++; chars++; }
[ \t]+          { chars += yyleng; }
[^ \t\n]+       { words++; chars += yyleng; }
%%

int yywrap(void)
{
    return 1;
}

int main(int argc, char *argv[])
{
    if (argc < 2) {
        printf("Usage: %s <source file>\n", argv[0]);
        return 1;
    }
    yyin = fopen(argv[1], "r");
    if (yyin == NULL) {
        printf("Cannot open %s\n", argv[1]);
        return 1;
    }
    yylex();
    fclose(yyin);

    printf("Number of characters : %d\n", chars);
    printf("Number of words      : %d\n", words);
    printf("Number of lines      : %d\n", lines);
    return 0;
}
