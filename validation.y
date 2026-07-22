%{
#include<stdio.h>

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
          printf("Expression is Valid\n");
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
    printf("Expression is Invalid\n");
}

int main()
{
    printf("Enter Expression:\n");
    yyparse();
    return 0;
}