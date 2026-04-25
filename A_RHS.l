/* Lex program to find 4th symbol as ‘a’ from RHS */

%{
#include <stdio.h>
%}

%%
.*a...$ { printf("Matched: %s\n", yytext); }
.* { printf("Not matched: %s\n", yytext); }
\n      { printf("Enter string: "); }
%%

int yywrap() {
    return 1;
}

int main() {
    printf("Enter string: ");
    yylex();
    return 0;
}
