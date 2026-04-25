/* Build parser using yacc to convert the infix expression to postfix expression. */

%{
#include "y.tab.h"
%}

%%
[a-zA-Z0-9] { yylval = yytext[0]; return ID; }
[-+*/()]    { return yytext[0]; }
\n          { return '\n'; }
[ \t]       { }
.           { return yytext[0]; }
%%

int yywrap() {
    return 1;
}
