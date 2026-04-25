%{
#include <stdio.h>
int yylex();
void yyerror(char *s) {
    printf("Invalid\n");
}
%}

%token TYPE ID

%%
program: program line | line ;

line: S '\n'     { printf("Valid\nEnter statement: "); }
    | error '\n' { printf("Enter statement: "); yyerrok; }
    | '\n'       { printf("Enter statement: "); }
    ;

S: TYPE L ';' ;

L: L ',' ID | ID ;
%%

int main() {
    printf("Enter statement: ");
    yyparse();
    return 0;
}
