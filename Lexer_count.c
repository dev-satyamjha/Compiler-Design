// C program to count white spaces, numbers, words in a file.

#include <stdio.h>
#include <ctype.h>

int main() {
    int ch;
    int spaces = 0, numbers = 0, words = 0;

    while ((ch = getchar()) != EOF) {
        if (isspace(ch)) {
            spaces++;
        }
        else if (isdigit(ch)) {
            numbers++;
            while ((ch = getchar()) != EOF && (isdigit(ch) || ch == '.')) {
            }
            if (ch != EOF) {
                ungetc(ch, stdin);
            }
        }
        else if (isalpha(ch) || ch == '_') {
            words++;
            while ((ch = getchar()) != EOF && (isalnum(ch) || ch == '_')) {
            }
            if (ch != EOF) {
                ungetc(ch, stdin);
            }
        }
    }

    printf("White Spaces: %d\n", spaces);
    printf("Numbers     : %d\n", numbers);
    printf("Words       : %d\n", words);

    return 0;
}
