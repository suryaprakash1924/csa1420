/* Experiment 15 : Scan a file and count its characters, words and lines */
#include <stdio.h>
#include <ctype.h>

int main(void)
{
    char name[100];
    FILE *fp;
    int ch, last = '\n', in_word = 0;
    int chars = 0, words = 0, lines = 0;

    printf("Enter the file name: ");
    if (scanf("%99s", name) != 1)
        return 1;
    fp = fopen(name, "r");
    if (fp == NULL) {
        printf("Cannot open the file %s\n", name);
        return 1;
    }

    while ((ch = fgetc(fp)) != EOF) {
        chars++;
        if (ch == '\n')
            lines++;
        if (isspace(ch)) {                 /* a word ends at white space */
            in_word = 0;
        } else if (!in_word) {             /* first character of a word  */
            in_word = 1;
            words++;
        }
        last = ch;
    }
    if (last != '\n')                      /* last line has no new line  */
        lines++;
    fclose(fp);

    printf("\nNumber of characters : %d\n", chars);
    printf("Number of words      : %d\n", words);
    printf("Number of lines      : %d\n", lines);
    return 0;
}
