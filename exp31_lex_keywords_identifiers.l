%{
/* Experiment 31 : separate the keywords and the identifiers of a statement */
#include <stdio.h>

int keywords = 0, identifiers = 0;
%}

kw1     auto|break|case|char|const|continue|default|do|double|else|enum
kw2     extern|float|for|goto|if|int|long|register|return|short|signed
kw3     sizeof|static|struct|switch|typedef|union|unsigned|void|volatile|while

%%
^"exit"$                    { return 0; }
{kw1}|{kw2}|{kw3}           { printf("  KEYWORD    : %s\n", yytext);
                              keywords++; }
[A-Za-z_][A-Za-z0-9_]*      { printf("  IDENTIFIER : %s\n", yytext);
                              identifiers++; }
\n                          { return 1; }
.                           { }
%%

int yywrap(void)
{
    return 1;
}

int main(void)
{
    for (;;) {
        printf("Enter a statement (type exit to stop): ");
        keywords = identifiers = 0;
        if (yylex() == 0)
            break;
        printf("  Keywords = %d, Identifiers = %d\n\n", keywords, identifiers);
    }
    return 0;
}
