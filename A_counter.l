// Lex program to count number of a’s in given string.

%{
int count=0;
%}
%%
a count++;
.|\n ;
%%
int yywrap() { return 1; }
int main() {
    yylex();
    printf("Total count of 'a' is: %d\n", c);
    return 0;
}
