/* Experiment 16 : Back end of a compiler - target code generation
 * Every three address statement is translated into assembly instructions.
 */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

static const char *opcode(char op)
{
    switch (op) {
    case '+': return "ADD";
    case '-': return "SUB";
    case '*': return "MUL";
    default:  return "DIV";
    }
}

int main(void)
{
    char stmt[20][100], line[100], res[16], a[16], b[16], op;
    char in_r0[16] = "";              /* name of the value now held in R0 */
    int n, i, parts;

    printf("Enter the number of three address statements: ");
    if (fgets(line, sizeof(line), stdin) == NULL)
        return 1;
    n = atoi(line);
    if (n < 1 || n > 20)
        return 1;
    for (i = 0; i < n; i++) {
        printf("Statement %d: ", i + 1);
        if (fgets(stmt[i], sizeof(stmt[i]), stdin) == NULL)
            return 1;
        stmt[i][strcspn(stmt[i], "\n")] = '\0';
    }

    printf("\nTarget code:\n");
    for (i = 0; i < n; i++) {
        parts = sscanf(stmt[i], "%15s = %15s %c %15s", res, a, &op, b);
        printf("; %s\n", stmt[i]);
        if (parts != 2 && parts != 4) {
            printf("    ; invalid statement\n");
            continue;
        }
        if (strcmp(in_r0, a) != 0)            /* load the first operand */
            printf("    MOV R0, %s\n", a);
        if (parts == 4)                       /* x = a op b */
            printf("    %s R0, %s\n", opcode(op), b);
        printf("    MOV %s, R0\n", res);      /* store the result */
        strcpy(in_r0, res);
    }
    return 0;
}
