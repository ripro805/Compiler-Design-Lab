%{
#include<stdio.h>

int yylex();
void yyerror(const char *s);
%}

%token INT FLOAT CHAR ID NUMBER

%%

program:
        datatype list ';'
        {
            printf("Valid Declaration\n");
        }
        ;

datatype:
        INT
      | FLOAT
      | CHAR
      ;

list:
      item
    | item ',' list
    ;

item:
      ID
    | ID '=' NUMBER
    ;

%%

void yyerror(const char *s)
{
    printf("Invalid Declaration\n");
}

int main()
{
    yyparse();
}