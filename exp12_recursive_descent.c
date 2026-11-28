/* Experiment 12 : Recursive descent parser for the grammar
 *     E  -> T E'
 *     E' -> + T E' | epsilon
 *     T  -> F T'
 *     T' -> * F T' | epsilon
 *     F  -> ( E ) | id
 */
#include <stdio.h>
#include <string.h>

static const char *input;      /* start of the string being parsed */
static const char *ip;         /* next unread symbol               */

static int E(void);
static int Eprime(void);
static int T(void);
static int Tprime(void);
static int F(void);

static int pos(void)
{
    return (int)(ip - input) + 1;
}

static int E(void)
{
    printf("  E  -> T E'\n");
    return T() && Eprime();
}

static int Eprime(void)
{
    if (*ip == '+') {
        printf("  E' -> + T E'\n");
        ip++;
        return T() && Eprime();
    }
    printf("  E' -> epsilon\n");
    return 1;
}

static int T(void)
{
    printf("  T  -> F T'\n");
    return F() && Tprime();
}

static int Tprime(void)
{
    if (*ip == '*') {
        printf("  T' -> * F T'\n");
        ip++;
        return F() && Tprime();
    }
    printf("  T' -> epsilon\n");
    return 1;
}

static int F(void)
{
    if (*ip == '(') {
        printf("  F  -> ( E )\n");
        ip++;
        if (!E())
            return 0;
        if (*ip != ')') {
            printf("  Error: ')' expected at position %d\n", pos());
            return 0;
        }
        ip++;
        return 1;
    }
    if (strncmp(ip, "id", 2) == 0) {
        printf("  F  -> id\n");
        ip += 2;
        return 1;
    }
    printf("  Error: 'id' or '(' expected at position %d\n", pos());
    return 0;
}

int main(void)
{
    char str[100];
    int ok;

    for (;;) {
        printf("Enter the input string (type exit to stop): ");
        if (scanf("%99s", str) != 1 || strcmp(str, "exit") == 0)
            break;

        input = ip = str;
        printf("Productions used:\n");
        ok = E();
        if (ok && *ip != '\0') {
            printf("  Error: unexpected '%c' at position %d\n", *ip, pos());
            ok = 0;
        }
        printf("Result: \"%s\" is %s\n\n", str, ok ? "ACCEPTED" : "REJECTED");
    }
    return 0;
}
