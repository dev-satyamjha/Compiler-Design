%{
#include <stdio.h>
%}

%%
([^aA\n]*[aA][^aA\n]*[aA])+([^aA\n]*)             { printf("Matched (Even A/a): %s\n", yytext); }
([^bB\n]*[bB][^bB\n]*[bB][^bB\n]*[bB])+([^bB\n]*) { printf("Matched (Mult of 3 B/b): %s\n", yytext); }
.* { printf("Not matched: %s\n", yytext); }
\n                                                { printf("Enter string: "); }
%%

int yywrap() {
    return 1;
}

int main() {
    printf("Enter string: ");
    yylex();
    return 0;
}
