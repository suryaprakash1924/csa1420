%{
/* Experiment 34 : validate the date of birth of a student (dd/mm/yyyy) */
#include <stdio.h>

static int days_in(int month, int year)
{
    static const int days[] = { 31, 28, 31, 30, 31, 30,
                                31, 31, 30, 31, 30, 31 };
    int leap = (year % 4 == 0 && year % 100 != 0) || year % 400 == 0;

    return (month == 2 && leap) ? 29 : days[month - 1];
}
%}

%%
^"exit"$        { return 0; }
(0[1-9]|[12][0-9]|3[01])"/"(0[1-9]|1[0-2])"/"(19|20)[0-9][0-9]$  {
                    int d, m, y;

                    sscanf(yytext, "%d/%d/%d", &d, &m, &y);
                    if (d <= days_in(m, y))
                        printf("  %s : VALID date of birth\n", yytext);
                    else
                        printf("  %s : INVALID - month %d has only %d days\n",
                               yytext, m, days_in(m, y));
                }
.+              { printf("  %s : INVALID format (use dd/mm/yyyy)\n", yytext); }
\n              { return 1; }
%%

int yywrap(void)
{
    return 1;
}

int main(void)
{
    for (;;) {
        printf("Enter the date of birth (type exit to stop): ");
        if (yylex() == 0)
            break;
    }
    return 0;
}
