/* Build parsers using yacc to validate the C statements. E.g int a,b,c;(valid) */

%{
#include "y.tab.h"
%}

%%
"int"|"float"|"char"   { return TYPE; }
[a-zA-Z_][a-zA-Z0-9_]* { return ID; }
[;,]                   { return yytext[0]; }
\n                     { return '\n'; }
[ \t]                  { }
.                      { return yytext[0]; }
%%

int yywrap() {
    return 1;
}
