%{
/* Experiment 32 : identify and count the positive and negative numbers */
#include <stdio.h>

int positive = 0, negative = 0, zero = 0;
%}

%%
^"exit"$                        { return 0; }
[+-]?0+(\.0+)?                  { printf("  %-8s : ZERO\n", yytext); zero++; }
-[0-9]+(\.[0-9]+)?              { printf("  %-8s : NEGATIVE\n", yytext);
                                  negative++; }
\+?[0-9]+(\.[0-9]+)?            { printf("  %-8s : POSITIVE\n", yytext);
                                  positive++; }
\n                              { return 1; }
.                               { }
%%

int yywrap(void)
{
    return 1;
}

int main(void)
{
    for (;;) {
        printf("Enter numbers (type exit to stop): ");
        positive = negative = zero = 0;
        if (yylex() == 0)
            break;
        printf("  Positive = %d, Negative = %d, Zero = %d\n\n",
               positive, negative, zero);
    }
    return 0;
}
