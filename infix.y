%{
#include <stdio.h>
#include <stdlib.h>

int yylex();
void yyerror(const char *s);
%}

%token NUMBER ID

%left '+' '-'
%left '*' '/'

%%

input:
      expr '\n'
      {
          printf("Valid Infix Expression\n");
      }
      ;

expr:
      expr '+' expr
    | expr '-' expr
    | expr '*' expr
    | expr '/' expr
    | '(' expr ')'
    | NUMBER
    | ID
    ;

%%

void yyerror(const char *s)
{
    printf("Invalid Infix Expression\n");
}

int main()
{
    printf("Enter an Infix Expression:\n");
    yyparse();
    return 0;
}