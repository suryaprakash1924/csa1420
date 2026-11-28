%{
/* Experiment 20b : count the macros defined and the header files included */
#include <stdio.h>

int macros = 0, headers = 0;
%}

%%
^[ \t]*"#define"[^\n]*          { printf("Macro  : %s\n", yytext); macros++; }
^[ \t]*"#include"[^\n]*         { printf("Header : %s\n", yytext); headers++; }
.|\n                            { }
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

    printf("\nMacros defined        : %d\n", macros);
    printf("Header files included : %d\n", headers);
    return 0;
}
