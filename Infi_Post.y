%{
#include <stdio.h>
int yylex();
void yyerror(char *s) {
    printf("\nInvalid");
}
%}

%token ID
%left '+' '-'
%left '*' '/'

%%
program: program line | line ;

line: E '\n'     { printf("\nEnter expression: "); }
    | error '\n' { printf("\nEnter expression: "); yyerrok; }
    | '\n'       { printf("Enter expression: "); }
    ;

E: E '+' E { printf("+"); }
 | E '-' E { printf("-"); }
 | E '*' E { printf("*"); }
 | E '/' E { printf("/"); }
 | '(' E ')'
 | ID      { printf("%c", yylval); }
 ;
%%

int main() {
    printf("Enter expression: ");
    yyparse();
    return 0;
}
