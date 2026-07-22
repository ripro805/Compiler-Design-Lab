%{
#include<stdio.h>
#include<string.h>

char str[100];
int visited[256]={0};
int i;
%}

%%

[a-zA-Z]+ {

    strcpy(str,yytext);

    printf("After Removing Duplicates: ");

    for(i=0; str[i]!='\0'; i++)
    {
        if(visited[(unsigned char)str[i]]==0)
        {
            printf("%c",str[i]);
            visited[(unsigned char)str[i]]=1;
        }
    }

    printf("\n");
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