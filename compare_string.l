%{
#include<stdio.h>
#include<string.h>

char str1[100], str2[100];
int count = 0;
%}

%%

[a-zA-Z0-9]+ {
    if(count==0)
    {
        strcpy(str1,yytext);
        count++;
    }
    else
    {
        strcpy(str2,yytext);

        if(strcmp(str1,str2)==0)
            printf("Strings are Equal\n");
        else
            printf("Strings are Not Equal\n");

        return 0;
    }
}

[ \t\n]+ ;

%%

int yywrap()
{
    return 1;
}

int main()
{
    printf("Enter two strings: ");
    yylex();
    return 0;
}