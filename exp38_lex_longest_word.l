%{
/* Experiment 38 : find the length of the longest word of a sentence */
#include <stdio.h>
#include <string.h>

char longest[128];
int max = 0;
%}

%%
^"exit"$        { return 0; }
[A-Za-z]+       {
                    if (yyleng > max) {
                        max = yyleng;
                        strncpy(longest, yytext, sizeof(longest) - 1);
                    }
                }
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
        printf("Enter a sentence (type exit to stop): ");
        max = 0;
        longest[0] = '\0';
        if (yylex() == 0)
            break;
        printf("Longest word : %s (length %d)\n\n", longest, max);
    }
    return 0;
}
