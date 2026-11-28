%{
/* Experiment 30 : count the consonants of a sentence */
#include <stdio.h>

int consonants = 0, vowels = 0;
%}

%%
[aeiouAEIOU]                        { vowels++; }
[b-df-hj-np-tv-zB-DF-HJ-NP-TV-Z]    { consonants++; }
\n                                  { return 1; }
.                                   { }
%%

int yywrap(void)
{
    return 1;
}

int main(void)
{
    printf("Enter a sentence: ");
    yylex();
    printf("Number of vowels     = %d\n", vowels);
    printf("Number of consonants = %d\n", consonants);
    return 0;
}
