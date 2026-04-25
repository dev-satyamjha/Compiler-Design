/* Build Parser using yacc for L(G) where rule set of G is { S ->aSb, S->bSa, S->c} over {a,b,c}. */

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
