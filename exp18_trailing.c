/* Experiment 18 : TRAILING() of every non-terminal - operator precedence parser
 * A terminal a is in TRAILING(A) when A => ...a or A => ...aB
 */
#include <stdio.h>
#include <string.h>
#include <ctype.h>

#define MAX_PROD 20

static char lhs[MAX_PROD];            /* left side of production p      */
static char rhs[MAX_PROD][20];        /* right side of production p     */
static int  nprod;
static int  trailing[26][128];        /* trailing[A][c] = 1: c in TRAILING(A) */
static char order[26];                /* non-terminals in order of appearance */
static int  norder;

static int add(int *set, int c)       /* returns 1 if the set changed */
{
    if (set[c])
        return 0;
    set[c] = 1;
    return 1;
}

static void read_grammar(void)
{
    char buf[100], *alt;
    int n, i, j;

    printf("Enter the number of productions: ");
    scanf("%d", &n);
    printf("Enter the productions (| between alternatives, i = id)\n");
    for (i = 0; i < n; i++) {
        printf("Production %d: ", i + 1);
        scanf("%99s", buf);
        for (j = 0; j < norder && order[j] != buf[0]; j++)
            ;
        if (j == norder)
            order[norder++] = buf[0];
        for (alt = strtok(buf + 3, "|"); alt != NULL && nprod < MAX_PROD;
             alt = strtok(NULL, "|")) {
            lhs[nprod] = buf[0];
            snprintf(rhs[nprod], sizeof(rhs[nprod]), "%s", alt);
            nprod++;
        }
    }
}

static void compute_trailing(void)
{
    int changed, p, c;

    do {
        changed = 0;
        for (p = 0; p < nprod; p++) {
            int *ta = trailing[lhs[p] - 'A'];
            int len = (int)strlen(rhs[p]);
            char x, y;

            if (len == 0 || rhs[p][0] == '#')
                continue;
            x = rhs[p][len - 1];                    /* last symbol        */
            y = len > 1 ? rhs[p][len - 2] : '\0';   /* one before the last */
            if (!isupper((unsigned char)x)) {       /* A -> ... a  */
                changed |= add(ta, x);
                continue;
            }
            if (y != '\0' && !isupper((unsigned char)y))
                changed |= add(ta, y);              /* A -> ... a B */
            for (c = 1; c < 128; c++)               /* A -> ... B   */
                if (trailing[x - 'A'][c])
                    changed |= add(ta, c);
        }
    } while (changed);
}

static void print_set(char nt, const int *set)
{
    int c, printed = 0;

    printf("TRAILING(%c) = { ", nt);
    for (c = 1; c < 128; c++)
        if (set[c])
            printf("%s%c", printed++ ? ", " : "", c);
    printf(" }\n");
}

int main(void)
{
    int i;

    read_grammar();
    compute_trailing();
    printf("\n");
    for (i = 0; i < norder; i++)
        print_set(order[i], trailing[order[i] - 'A']);
    return 0;
}
