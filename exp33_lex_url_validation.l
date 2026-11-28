%{
/* Experiment 33 : validate a URL (http, https or ftp) */
#include <stdio.h>
%}

label   [A-Za-z0-9]([A-Za-z0-9-]*[A-Za-z0-9])?
scheme  (http|https|ftp)

%%
^"exit"$        { return 0; }
{scheme}"://"{label}(\.{label})*\.[A-Za-z]{2,}(:[0-9]{1,5})?("/"[^ \t\n]*)?$ {
                    printf("  '%s' is a VALID URL\n", yytext);
                }
.+              { printf("  '%s' is NOT a valid URL\n", yytext); }
\n              { return 1; }
%%

int yywrap(void)
{
    return 1;
}

int main(void)
{
    for (;;) {
        printf("Enter a URL (type exit to stop): ");
        if (yylex() == 0)
            break;
    }
    return 0;
}
