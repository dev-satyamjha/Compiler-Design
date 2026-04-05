// Lex program to identify different patterns like aa, ab, not containing a, etc. in given string .

%%
[A-Za-z]*aa[A-Za-z]* printf("Has aa: %s\n", yytext);
[A-Za-z]*ab[A-Za-z]* printf("Has ab: %s\n", yytext);
[^aA\s]+             printf("No a: %s\n", yytext);
[A-Za-z]+            ; 
.|\n                 ; 
%%
int yywrap() { return 1; }
int main() {
    yylex();
    return 0;
}