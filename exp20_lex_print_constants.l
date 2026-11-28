%{
/* Experiment 20 : print all the constants of a C source program */
#include <stdio.h>

int total = 0;
%}

digit   [0-9]

%%
"#include"[^\n]*                  { }
[A-Za-z_][A-Za-z0-9_]*            { }
{digit}+\.{digit}+                { printf("Floating constant : %s\n", yytext);
                                    total++; }
{digit}+                          { printf("Integer constant  : %s\n", yytext);
                                    total++; }
\"([^"\\\n]|\\.)*\"               { printf("String constant   : %s\n", yytext);
                                    total++; }
.|\n                              { }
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

    printf("Total constants   : %d\n", total);
    return 0;
}
