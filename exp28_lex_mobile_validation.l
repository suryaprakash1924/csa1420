%{
/* Experiment 28 : check whether a mobile number is valid or not
 * A valid number has 10 digits and starts with 6, 7, 8 or 9.
 * The country code +91 may be written in front of it. */
#include <stdio.h>
%}

%%
^"exit"$                            { return 0; }
(\+91[- ]?)?[6-9][0-9]{9}$          {
                    printf("  '%s' is a VALID mobile number\n", yytext);
                }
.+              { printf("  '%s' is NOT a valid mobile number\n", yytext); }
\n              { return 1; }
%%

int yywrap(void)
{
    return 1;
}

int main(void)
{
    for (;;) {
        printf("Enter a mobile number (type exit to stop): ");
        if (yylex() == 0)
            break;
    }
    return 0;
}
