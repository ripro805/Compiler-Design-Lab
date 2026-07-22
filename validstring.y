%{
#include<stdio.h>
#include<stdlib.h>
int yylex();
void yyerror();
%}
%token A B C D NEWLINE
%%
stmt: S NEWLINE { printf("VALID\n");
return 1;
 }
 ;
S: X Y
 ;

X: A X B
 |
 ;
Y: C Y D
 |
 ;
%%
void main()
{
printf("Enter the string: \n");
yyparse();

}

void yyerror() {
	printf("INVALID!");
	exit(-1);
}