/* Build parsers using yacc for L(G)={𝑎𝑛𝑏𝑛 | 𝑛 >= 1} over {a,b} */

%{
#include "y.tab.h"
%}

%%
\n { return '\n'; }
.  { return yytext[0]; }
%%

int yywrap() {
    return 1;
}
