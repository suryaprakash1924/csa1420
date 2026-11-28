%{
/* Experiment 25 : identify the capital words (all letters in capitals) */
#include <stdio.h>

int count = 0;
%}

%%
^"exit"$        { return 0; }
[A-Z]+          { printf("Capital word : %s\n", yytext); count++; }
[A-Za-z]+       { }
\n              { return 1; }
.               { }
%%

int yywrap(void)
{
    return 1;
}

int main(void)
{
    for (;;) {
        printf("Enter the text (type exit to stop): ");
        count = 0;
        if (yylex() == 0)
            break;
        printf("Capital words found : %d\n\n", count);
    }
    return 0;
}
