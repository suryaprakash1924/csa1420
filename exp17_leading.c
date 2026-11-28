/* Experiment 17 : LEADING() of every non-terminal - operator precedence parser
 * A terminal a is in LEADING(A) when A => a... or A => Ba...
 */
#include <stdio.h>
#include <string.h>
#include <ctype.h>

#define MAX_PROD 20

static char lhs[MAX_PROD];            /* left side of production p      */
static char rhs[MAX_PROD][20];        /* right side of production p     */
static int  nprod;
static int  leading[26][128];         /* leading[A][c] = 1: c in LEADING(A) */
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

static void compute_leading(void)
{
    int changed, p, c;

    do {
        changed = 0;
        for (p = 0; p < nprod; p++) {
            int *la = leading[lhs[p] - 'A'];
            char x = rhs[p][0], y = x ? rhs[p][1] : '\0';

            if (x == '\0' || x == '#')
                continue;
            if (!isupper((unsigned char)x)) {       /* A -> a ...  */
                changed |= add(la, x);
                continue;
            }
            if (y != '\0' && !isupper((unsigned char)y))
                changed |= add(la, y);              /* A -> B a ... */
            for (c = 1; c < 128; c++)               /* A -> B ...   */
                if (leading[x - 'A'][c])
                    changed |= add(la, c);
        }
    } while (changed);
}

static void print_set(char nt, const int *set)
{
    int c, printed = 0;

    printf("LEADING(%c) = { ", nt);
    for (c = 1; c < 128; c++)
        if (set[c])
            printf("%s%c", printed++ ? ", " : "", c);
    printf(" }\n");
}

int main(void)
{
    int i;

    read_grammar();
    compute_leading();
    printf("\n");
    for (i = 0; i < norder; i++)
        print_set(order[i], leading[order[i] - 'A']);
    return 0;
}
