%{
/* Experiment 40 : FLEX scanner - token separation of a C program.
 * Every token is shown with its caption and the tokens are counted. */
#include <stdio.h>

enum { PRE, HDR, KEY, ID, NUM, STR, OP, SEP, KINDS };
int count[KINDS];

#define TOKEN(kind, caption)  \
    do { count[kind]++; printf("%-14s : %s\n", caption, yytext); } while (0)
%}

letter  [A-Za-z_]
digit   [0-9]
types   int|float|char|double|void|short|long
flow    if|else|for|while|do|switch|case|break|continue|return
other   struct|typedef|const|static|unsigned|signed|enum|union

%%
"#include"|"#define"                  { TOKEN(PRE, "Preprocessor"); }
"<"[A-Za-z0-9_.]+">"                   { TOKEN(HDR, "Header file"); }
{types}|{flow}|{other}                 { TOKEN(KEY, "Keyword"); }
{letter}({letter}|{digit})*            { TOKEN(ID, "Identifier"); }
{digit}+(\.{digit}+)?                  { TOKEN(NUM, "Constant"); }
\"([^"\\\n]|\\.)*\"                    { TOKEN(STR, "String literal"); }
"=="|"!="|"<="|">="|"&&"|"||"|"++"|"--"   { TOKEN(OP, "Operator"); }
[-+*/%=<>!&|]                          { TOKEN(OP, "Operator"); }
[;,(){}\[\]]                           { TOKEN(SEP, "Separator"); }
[ \t\n]+                               { }
.                                      { printf("Unknown : %s\n", yytext); }
%%

int yywrap(void)
{
    return 1;
}

int main(int argc, char *argv[])
{
    if (argc < 2) {
        printf("Usage: %s <source file>\n", argv[0]);
        return 1;
    }
    yyin = fopen(argv[1], "r");
    if (yyin == NULL) {
        printf("Cannot open %s\n", argv[1]);
        return 1;
    }
    yylex();
    fclose(yyin);

    printf("\nPreprocessor : %d   Headers    : %d   Keywords   : %d\n",
           count[PRE], count[HDR], count[KEY]);
    printf("Identifiers  : %d   Constants  : %d   Strings    : %d\n",
           count[ID], count[NUM], count[STR]);
    printf("Operators    : %d   Separators : %d\n", count[OP], count[SEP]);
    return 0;
}
