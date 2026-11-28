%{
/* Experiment 26 : check whether an email address is valid or not */
#include <stdio.h>
%}

label   [A-Za-z0-9]([A-Za-z0-9-]*[A-Za-z0-9])?

%%
^"exit"$        { return 0; }
[A-Za-z0-9._%+-]+"@"{label}(\.{label})*\.[A-Za-z]{2,}$  {
                    printf("  '%s' is a VALID email address\n", yytext);
                }
.+              { printf("  '%s' is NOT a valid email address\n", yytext); }
\n              { return 1; }
%%

int yywrap(void)
{
    return 1;
}

int main(void)
{
    for (;;) {
        printf("Enter an email address (type exit to stop): ");
        if (yylex() == 0)
            break;
    }
    return 0;
}
