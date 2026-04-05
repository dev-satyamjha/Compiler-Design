// Lex program to find 4th symbol as ‘a’ from RHS

%{
#include <stdio.h>
%}
%%
[^ \t\n]*a[^ \t\n][^ \t\n][^ \t\n] printf("Matched: %s\n", yytext);
[^ \t\n]+ ;
[ \t\n]+  ;
%%
int yywrap() { return 1; }
int main() {
    yylex();
    return 0;
}
