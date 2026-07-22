%{
#include<stdio.h>

int yylex();
void yyerror(const char *s);
%}

%token ID NUMBER

%left '+' '-'
%left '*' '/'

%%

input:
      statement '\n'
      {
          printf("Valid Assignment Statement\n");
      }
      ;

statement:
      ID '=' expr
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
    printf("Invalid Assignment Statement\n");
}

int main()
{
    printf("Enter Assignment:\n");
    yyparse();
    return 0;
}