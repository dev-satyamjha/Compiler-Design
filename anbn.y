%{
#include <stdio.h>
int yylex();
void yyerror(char *s) {
    printf("Invalid\n");
}
%}

%%
program: program line | line ;

line: S '\n'     { printf("Valid\nEnter string: "); }
    | error '\n' { printf("Enter string: "); yyerrok; }
    | '\n'       { printf("Enter string: "); }
    ;

S: 'a' S 'b' | 'a' 'b' ;
%%

int main() {
    printf("Enter string: ");
    yyparse();
    return 0;
}
