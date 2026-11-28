%{
/* Experiment 22 : print all the HTML tags of the input file */
#include <stdio.h>

int tags = 0;
%}

%%
"</"[^>\n]+">"      { printf("Closing tag : %s\n", yytext); tags++; }
"<"[^>\n]+">"       { printf("Opening tag : %s\n", yytext); tags++; }
.|\n                { }
%%

int yywrap(void)
{
    return 1;
}

int main(int argc, char *argv[])
{
    if (argc < 2) {
        printf("Usage: %s <html file>\n", argv[0]);
        return 1;
    }
    yyin = fopen(argv[1], "r");
    if (yyin == NULL) {
        printf("Cannot open %s\n", argv[1]);
        return 1;
    }
    yylex();
    fclose(yyin);

    printf("\nTotal number of tags : %d\n", tags);
    return 0;
}
