%{
/* Experiment 39 : replace a word with another word in a file */
#include <stdio.h>
#include <string.h>

char from[64], to[64];
int replaced = 0;
%}

%%
[A-Za-z]+       {
                    if (strcmp(yytext, from) == 0) {
                        fputs(to, yyout);
                        replaced++;
                    } else {
                        ECHO;
                    }
                }
.|\n            { ECHO; }
%%

int yywrap(void)
{
    return 1;
}

int main(int argc, char *argv[])
{
    if (argc < 3) {
        printf("Usage: %s <input file> <output file>\n", argv[0]);
        return 1;
    }
    yyin = fopen(argv[1], "r");
    yyout = fopen(argv[2], "w");
    if (yyin == NULL || yyout == NULL) {
        printf("Cannot open the files\n");
        return 1;
    }
    printf("Enter the word to be replaced : ");
    if (scanf("%63s", from) != 1)
        return 1;
    printf("Enter the new word            : ");
    if (scanf("%63s", to) != 1)
        return 1;
    yylex();
    fclose(yyin);
    fclose(yyout);

    printf("Replaced %d occurrence(s), output written to %s\n", replaced,
           argv[2]);
    return 0;
}
