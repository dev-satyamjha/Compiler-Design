%{
#include <stdio.h>
%}

%%
.*aa.* { printf("Pattern: contains 'aa'\n"); }
.*ab.* { printf("Pattern: contains 'ab'\n"); }
[^a\n]+     { printf("Pattern: does not contain 'a'\n"); }
.* { printf("Pattern: other\n"); }
\n          { printf("Enter string: "); }
%%

int yywrap() {
    return 1;
}

int main() {
    printf("Enter string: ");
    yylex();
    return 0;
}
