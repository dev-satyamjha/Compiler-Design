/* Lex program to identify pattern starting and ending with ‘a’ */

%{
#include <stdio.h>
%}

%%
a[a-zA-Z]*a|a { printf("Matched: %s\n", yytext); }
[a-zA-Z]+     { printf("Not Matched");}
\n            { return 0; }
.             { }
%%

int yywrap() {
    return 1;
}

int main() {
    printf("Enter string: ");
    yylex();
    return 0;
}
