// Lex program to identify pattern starting and ending with ‘a’

%{
#include <stdio.h>
%}
%%
a[A-Za-z]*a|a printf("Matched: %s\n", yytext);
[A-Za-z]+     ; 
.|\n          ; 
%%
int yywrap() { return 1; }
int main() {
    yylex();
    return 0;
}