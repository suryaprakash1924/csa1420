%{
/* Experiment 37 : count the frequency of a given word in a sentence */
#include <stdio.h>
#include <string.h>
#include <ctype.h>

char word[64];
int count = 0;

/* compare two words ignoring the case of the letters */
static int same(const char *a, const char *b)
{
    while (*a && *b &&
           tolower((unsigned char)*a) == tolower((unsigned char)*b)) {
        a++;
        b++;
    }
    return *a == *b;
}
%}

%%
[A-Za-z]+       { if (same(yytext, word)) count++; }
\n              { return 1; }
.               { }
%%

int yywrap(void)
{
    return 1;
}

int main(void)
{
    printf("Enter the word to search : ");
    if (fgets(word, sizeof(word), stdin) == NULL)
        return 1;
    word[strcspn(word, "\n")] = '\0';
    printf("Enter the sentence       : ");
    yylex();
    printf("The word \"%s\" occurs %d time(s)\n", word, count);
    return 0;
}
