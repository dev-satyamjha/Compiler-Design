// C program to count white spaces, numbers, words in a file.

#include <stdio.h>
#include <ctype.h>

int main(int argc, char *argv[]) {

    if (argc != 2) {
        fprintf(stderr, "Usage: %s <filename>\n", argv[0]);
        return 0;
    }

    FILE *file = fopen(argv[1], "r");
    if (!file) {
        perror("Error opening file");
        return 0;
    }

    int ch;
    int spaces = 0, numbers = 0, words = 0;


    int in_token = 0;
    int is_num = 1;

    while ((ch = fgetc(file)) != EOF) {
        if (isspace(ch)) {
            spaces++;


            if (in_token) {
                if (is_num) {
                    numbers++;
                } else {
                    words++;
                }
                in_token = 0;
            }
        } else {

            if (!in_token) {
                in_token = 1;
                is_num = 1;
            }


            if (!isdigit(ch) && ch != '.') {
                is_num = 0;
            }
        }
    }


    if (in_token) {
        if (is_num) numbers++;
        else words++;
    }

    fclose(file);

    printf("Analysis Complete:\n");
    printf("White Spaces: %d\n", spaces);
    printf("Numbers     : %d\n", numbers);
    printf("Words       : %d\n", words);

    return 0;
}
