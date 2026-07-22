%{
#include<stdio.h>
#include<stdlib.h>

int yylex();
void yyerror(const char *s);
%}

%token INT FLOAT CHAR ID COMMA SEMICOLON

%%

program :
        declaration
        ;

declaration :
        datatype id_list SEMICOLON
        {
            printf("Valid Variable Declaration\n");
        }
        ;

datatype :
        INT
      | FLOAT
      | CHAR
      ;

id_list :
        ID
      | ID COMMA id_list
      ;

%%

void yyerror(const char *s)
{
    printf("Invalid Variable Declaration\n");
}

int main()
{
    printf("Enter declaration:\n");
    yyparse();
    return 0;
}