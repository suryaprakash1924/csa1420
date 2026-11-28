%{
/* Experiment 23 : add line numbers to a C program and display it */
#include <stdio.h>

int lineno = 0;
%}

%%
^.*\n       { printf("%3d  %s", ++lineno, yytext); }
^.+         { printf("%3d  %s\n", ++lineno, yytext); }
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
    return 0;
}
