%{
/* Experiment 36 : basic mathematical operations  (+  -  *  /  %) */
#include <stdio.h>
%}

num     [0-9]+(\.[0-9]+)?

%%
^"exit"$                                { return 0; }
{num}[ \t]*[-+*/%][ \t]*{num}$          {
        double a, b, r = 0;
        char op;

        sscanf(yytext, "%lf %c %lf", &a, &op, &b);
        if (op == '%' && (long)b == 0)
            printf("  Error: modulo by zero\n");
        else if (op == '/' && b == 0)
            printf("  Error: division by zero\n");
        else if (op == '%')
            printf("  %g %% %g = %ld\n", a, b, (long)a % (long)b);
        else {
            if (op == '+') r = a + b;
            if (op == '-') r = a - b;
            if (op == '*') r = a * b;
            if (op == '/') r = a / b;
            printf("  %g %c %g = %g\n", a, op, b, r);
        }
    }
.+              { printf("  '%s' is not a valid expression\n", yytext); }
\n              { return 1; }
%%

int yywrap(void)
{
    return 1;
}

int main(void)
{
    for (;;) {
        printf("Enter an expression (type exit to stop): ");
        if (yylex() == 0)
            break;
    }
    return 0;
}
