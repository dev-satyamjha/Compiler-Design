// Lex program to find # a’s divisible by 2 or b’s divisble by 3

%{
#include <stdio.h>
%}

%%
([^aA \t\n]*[aA][^aA \t\n]*[aA])+([^aA \t\n]*)                 printf("Even A/a: %s\n", yytext);
([^bB \t\n]*[bB][^bB \t\n]*[bB][^bB \t\n]*[bB])+([^bB \t\n]*) printf("Mult of 3 B/b: %s\n", yytext);
[ \t\n]+                                                      ;
[^ \t\n]+                                                     ;
%%

int yywrap() { return 1; }
int main() {
    yylex();
    return 0;
}
