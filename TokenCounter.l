// Lex program to Identify all tokens of C programs.

%{
#include <stdio.h>
int total_count = 0;
%}

%%
"int"|"float"|"char"|"if"|"else"|"while"|"for"|"return"|"void"|"do" { total_count++; printf("Keyword   : %s\n", yytext); }
[a-zA-Z_][a-zA-Z0-9_]* { total_count++; printf("Identifier: %s\n", yytext); }
[0-9]+(\.[0-9]+)?                                                   { total_count++; printf("Constant  : %s\n", yytext); }
\"[^\"\n]*\"|\'[^'\n]*\'                                            { total_count++; printf("Literal   : %s\n", yytext); }
"++"|"--"|"=="|"!="|"<="|">="|"&&"|"||"|[-+*/=<>!&|]                { total_count++; printf("Operator  : %s\n", yytext); }
[{}()\[\],;]                                                        { total_count++; printf("Punctuator: %s\n", yytext); }
"//".* ;
"/*"([^*]|\*+[^*/])*\*+"/"                                          ;
[ \t\n]+                                                            ;
.                                                                   { total_count++; printf("Unknown   : %s\n", yytext); }
%%

int yywrap() { return 1; }

int main() {
    printf("Lexical Analysis Output\n");
    yylex();
    printf("-------------------------------\n");
    printf("Total Tokens Counted: %d\n", total_count);
    return 0;
}
