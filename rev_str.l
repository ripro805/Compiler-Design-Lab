%{
#include<stdio.h>
#include<string.h>

char str[1000];
%}

%%

.* {
    strcpy(str,yytext);

    int n=strlen(str);

    printf("Reverse = ");

    for(int i=n-1;i>=0;i--)
        printf("%c",str[i]);

    printf("\n");
}

%%

int main()
{
    printf("Enter String : ");
    yylex();
    return 0;
}

int yywrap()
{
    return 1;
}