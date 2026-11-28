%{
/* Experiment 27 : convert the substring abc to ABC in the input string */
#include <stdio.h>
#include <string.h>

char out[256];
%}

%%
^"exit"$        { return 0; }
abc             { strcat(out, "ABC"); }
\n              { return 1; }
.               { strncat(out, yytext, 1); }
%%

int yywrap(void)
{
    return 1;
}

int main(void)
{
    for (;;) {
        printf("Enter a string (type exit to stop): ");
        out[0] = '\0';
        if (yylex() == 0)
            break;
        printf("Converted string : %s\n\n", out);
    }
    return 0;
}
