%{
/* Experiment 21 : count the vowels of a sentence */
#include <stdio.h>
#include <string.h>
#include <ctype.h>

static const char vowel_list[] = "aeiou";
int count[5], total = 0;
%}

%%
[aeiouAEIOU]    {
                    char c = (char)tolower((unsigned char)yytext[0]);

                    count[strchr(vowel_list, c) - vowel_list]++;
                    total++;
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
    printf("Enter a sentence: ");
    yylex();
    printf("Vowels : a=%d e=%d i=%d o=%d u=%d\n",
           count[0], count[1], count[2], count[3], count[4]);
    printf("Total number of vowels = %d\n", total);
    return 0;
}
