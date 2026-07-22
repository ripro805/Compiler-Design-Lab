%{
#include<stdio.h>

int yylex();
void yyerror(const char *s);
%}

%token IF ELSE ID

%%

program:
        statement
        {
            printf("Valid If-Else Statement\n");
        }
        ;

statement:
          IF '(' ID ')' '{' '}'
        | IF '(' ID ')' '{' '}' ELSE '{' '}'
        ;

%%

void yyerror(const char *s)
{
    printf("Invalid Statement\n");
}

int main()
{
    yyparse();
}