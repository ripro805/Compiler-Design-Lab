%{
#include <stdio.h>
#include <stdlib.h>

int yylex();
void yyerror(const char *s);
%}

%token A B

%%

input:
      S '\n'
      {
          printf("Valid String (a^n b^n)\n");
      }
    ;

S:
      A S B
    |
    ;

%%

void yyerror(const char *s)
{
    printf("Invalid String\n");
}

int main()
{
    printf("Enter string:\n");
    yyparse();
    return 0;
}