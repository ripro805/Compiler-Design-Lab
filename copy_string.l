%{
#include<stdio.h>
#include<string.h>

char str1[100], str2[100];
%}

%%

[a-zA-Z0-9]+ {
    strcpy(str1, yytext);
    strcpy(str2, str1);

    printf("Original String : %s\n", str1);
    printf("Copied String   : %s\n", str2);
    return 0;
}

%%

int yywrap()
{
    return 1;
}

int main()
{
    printf("Enter a string: ");
    yylex();
    return 0;
}