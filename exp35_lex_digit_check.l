%{
/* Experiment 35 : check whether the given input is a digit or not */
#include <stdio.h>
%}

%%
^"exit"$        { return 0; }
^[0-9]$         { printf("  '%s' is a DIGIT\n", yytext); }
^[0-9]+$        { printf("  '%s' is a number, not a single digit\n", yytext); }
.+              { printf("  '%s' is NOT a digit\n", yytext); }
\n              { return 1; }
%%

int yywrap(void)
{
    return 1;
}

int main(void)
{
    for (;;) {
        printf("Enter a value (type exit to stop): ");
        if (yylex() == 0)
            break;
    }
    return 0;
}
