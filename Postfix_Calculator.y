%{
#include <stdio.h>
#include <stdlib.h>
int yylex();
void yyerror(char *s) {
    printf("Invalid\n");
}
%}

%token NUM

%%
program: program line | line ;

line: E '\n'     { printf("%d\nEnter expression: ", $1); }
    | error '\n' { printf("Enter expression: "); yyerrok; }
    | '\n'       { printf("Enter expression: "); }
    ;

E: E E '+' { $$ = $1 + $2; }
 | E E '-' { $$ = $1 - $2; }
 | E E '*' { $$ = $1 * $2; }
 | E E '/' { $$ = $1 / $2; }
 | NUM     { $$ = $1; }
 ;
%%

int main() {
    printf("Enter expression: ");
    yyparse();
    return 0;
}
