//C program to design Finite automata to identify different tokens (identifiers, constants,operators, etc)

#include <stdio.h>
#include <ctype.h>
#include <string.h>

char kw[100][32], id[100][32], co[100][32], op[100][32];
int kw_c = 0, id_c = 0, co_c = 0, op_c = 0;
const char *k_list[] = {"int", "float", "char", "if", "else", "while", "return"};

int isKw(const char *s) {
    for (int i = 0; i < 7; i++) if (!strcmp(s, k_list[i])) return 1;
    return 0;
}

void add(char s[][32], int *c, const char *t) {
    for (int i = 0; i < *c; i++) if (!strcmp(s[i], t)) return;
    strcpy(s[(*c)++], t);
}

void print(const char *n, char s[][32], int c) {
    printf("%-11s = { ", n);
    for (int i = 0; i < c; i++) printf("%s%s", s[i], i < c - 1 ? ", " : "");
    printf(" }\n");
}

int main() {
    FILE *f = fopen("sample_code.c", "r");
    if (!f) return 1;

    int st = 0, c, b_i = 0;
    char b[32];

    while ((c = fgetc(f)) != EOF) {
        if (st == 0) {
            if (isalpha(c)) { b[b_i++] = c; st = 1; }
            else if (isdigit(c)) { b[b_i++] = c; st = 2; }
            else if (!isspace(c)) { char o[2] = {c, 0}; add(op, &op_c, o); }
        } else if (st == 1) {
            if (isalnum(c) || c == '_') b[b_i++] = c;
            else {
                b[b_i] = 0;
                isKw(b) ? add(kw, &kw_c, b) : add(id, &id_c, b);
                b_i = st = 0; ungetc(c, f);
            }
        } else if (st == 2) {
            if (isdigit(c) || c == '.') b[b_i++] = c;
            else {
                b[b_i] = 0; add(co, &co_c, b);
                b_i = st = 0; ungetc(c, f);
            }
        }
    }

    if (b_i > 0) {
        b[b_i] = 0;
        if (st == 1) isKw(b) ? add(kw, &kw_c, b) : add(id, &id_c, b);
        else if (st == 2) add(co, &co_c, b);
    }

    fclose(f);
    print("Keywords", kw, kw_c);
    print("Identifiers", id, id_c);
    print("Constants", co, co_c);
    print("Operators", op, op_c);

    return 0;
}
