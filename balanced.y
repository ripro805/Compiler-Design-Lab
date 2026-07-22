%{
#include <stdio.h>
#include <stdlib.h>

int yylex();
void yyerror(const char *s);
%}

%token LP RP

%%

input:
      S '\n'
      {
          printf("Balanced Parentheses\n");
      }
      ;

S:
      LP S RP S
    |
    ;

%%

void yyerror(const char *s)
{
    printf("Not Balanced\n");
}

int main()
{
    printf("Enter Parentheses:\n");
    yyparse();
    return 0;
}