/* Lex program to give output code after removing white spaces and comment. */

%{
#include <stdio.h>
%}
%%
"//".*|"/*"([^*]|\*+[^*/])*\*+"/"|[ \t\n]+ ;
. ECHO;
%%
int yywrap() { return 1; }
int main() {
    yylex();
    return 0;
}
