/* Experiment 13 : Top down parsing - table driven predictive (LL(1)) parser
 *     E  -> T E'          E' -> + T E' | epsilon
 *     T  -> F T'          T' -> * F T' | epsilon
 *     F  -> ( E ) | i             (i stands for id)
 * Inside the program E' is written as e and T' is written as t.
 */
#include <stdio.h>
#include <string.h>

static const char nonterm[] = "EeTtF";      /* rows of the parsing table    */
static const char term[]    = "i+*()$";     /* columns of the parsing table */

static const char *table[5][6] = {
    /*         i      +      *      (      )     $   */
    /* E */ { "Te",  NULL,  NULL,  "Te",  NULL, NULL },
    /* e */ { NULL,  "+Te", NULL,  NULL,  "",   ""   },
    /* T */ { "Ft",  NULL,  NULL,  "Ft",  NULL, NULL },
    /* t */ { NULL,  "",    "*Ft", NULL,  "",   ""   },
    /* F */ { "i",   NULL,  NULL,  "(E)", NULL, NULL }
};

/* copy s to out, writing e as E' and t as T' */
static void expand(const char *s, char *out)
{
    *out = '\0';
    for (; *s != '\0'; s++) {
        if (*s == 'e')
            strcat(out, "E'");
        else if (*s == 't')
            strcat(out, "T'");
        else
            strncat(out, s, 1);
    }
}

static int parse(const char *text)
{
    char input[100], stack[100], names[100], shown[100], act[100];
    int sp = 1, ip = 0, i;

    snprintf(input, sizeof(input), "%s$", text);
    stack[0] = '$';
    stack[1] = 'E';
    printf("%-14s %-10s %s\n", "STACK", "INPUT", "ACTION");
    for (;;) {
        char top = stack[sp], a = input[ip], lhs[8], rhs[16], one[2];
        const char *row = strchr(nonterm, top);
        const char *col = strchr(term, a);
        const char *prod = NULL;
        int fail = 0, done = 0;

        for (i = 0; i <= sp; i++)              /* write the stack top first */
            names[i] = stack[sp - i];
        names[sp + 1] = '\0';
        expand(names, shown);

        if (top == '$' && a == '$') {
            snprintf(act, sizeof(act), "accept");
            done = 1;
        } else if (row == NULL) {              /* a terminal is on the top */
            if (top == a) {
                snprintf(act, sizeof(act), "match %c", a);
            } else {
                snprintf(act, sizeof(act), "error: expected %c", top);
                fail = 1;
            }
        } else {                               /* a non-terminal is on top */
            one[0] = top;
            one[1] = '\0';
            expand(one, lhs);
            if (col != NULL)
                prod = table[row - nonterm][col - term];
            if (prod == NULL) {
                snprintf(act, sizeof(act), "error: no entry M[%s, %c]", lhs, a);
                fail = 1;
            } else {
                expand(prod, rhs);
                snprintf(act, sizeof(act), "%s -> %s", lhs,
                         *prod != '\0' ? rhs : "epsilon");
            }
        }
        printf("%-14s %-10s %s\n", shown, input + ip, act);
        if (done)
            return 1;
        if (fail)
            return 0;
        sp--;                                  /* pop the top symbol */
        if (row == NULL) {
            ip++;                              /* terminal matched   */
        } else {
            for (i = (int)strlen(prod) - 1; i >= 0; i--)
                stack[++sp] = prod[i];         /* push the right side */
        }
    }
}

int main(void)
{
    char str[90];
    int ok;

    for (;;) {
        printf("Enter the input string (type exit to stop): ");
        if (scanf("%89s", str) != 1 || strcmp(str, "exit") == 0)
            break;
        ok = parse(str);
        printf("Result: \"%s\" is %s\n\n", str, ok ? "ACCEPTED" : "REJECTED");
    }
    return 0;
}
