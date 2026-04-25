/* Lex program to count the number of 'a's in a given string. */

%{
#include <stdio.h>
int count = 0;
%}

%%
a       { count++; }
.       { }
\n      { return 0; }
%%

int yywrap() {
    return 1;
}

int main() {
    printf("Enter string: ");
    yylex();
    printf("Count of 'a': %d\n", count);
    return 0;
}
