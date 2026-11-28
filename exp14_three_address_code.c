/* Experiment 14 : Three address code for an assignment statement */
#include <stdio.h>
#include <string.h>
#include <ctype.h>

static const char *p;          /* current position in the statement     */
static int ntemp = 0;          /* temporaries t1, t2, ... used so far   */

static void skip_blanks(void)
{
    while (*p == ' ')
        p++;
}

static void expr(char *res);

/* factor -> ( expr ) | identifier | number */
static void factor(char *res)
{
    int n = 0;

    skip_blanks();
    if (*p == '(') {
        p++;
        expr(res);
        skip_blanks();
        if (*p == ')')
            p++;
    } else {
        while ((isalnum((unsigned char)*p) || *p == '_') && n < 15)
            res[n++] = *p++;
        res[n] = '\0';
    }
}

/* write  t = a op b  and return the new temporary in res */
static void emit(char *res, const char *a, char op, const char *b)
{
    sprintf(res, "t%d", ++ntemp);
    printf("    %s = %s %c %s\n", res, a, op, b);
}

/* term -> factor { (*|/) factor } */
static void term(char *res)
{
    char rhs[16], t[16];

    factor(res);
    skip_blanks();
    while (*p == '*' || *p == '/') {
        char op = *p++;

        factor(rhs);
        emit(t, res, op, rhs);
        strcpy(res, t);
        skip_blanks();
    }
}

/* expr -> term { (+|-) term } */
static void expr(char *res)
{
    char rhs[16], t[16];

    term(res);
    skip_blanks();
    while (*p == '+' || *p == '-') {
        char op = *p++;

        term(rhs);
        emit(t, res, op, rhs);
        strcpy(res, t);
        skip_blanks();
    }
}

int main(void)
{
    char stmt[100], lhs[16], res[16];
    int n;

    for (;;) {
        printf("Enter an assignment statement (type exit to stop): ");
        if (scanf(" %99[^\n]", stmt) != 1 || strcmp(stmt, "exit") == 0)
            break;

        p = stmt;
        ntemp = 0;
        skip_blanks();
        for (n = 0; isalnum((unsigned char)*p) && n < 15; p++)
            lhs[n++] = *p;
        lhs[n] = '\0';
        skip_blanks();
        if (*p != '=') {
            printf("  Error: '=' expected after %s\n\n", lhs);
            continue;
        }
        p++;
        printf("Three address code:\n");
        expr(res);
        printf("    %s = %s\n\n", lhs, res);
    }
    return 0;
}
