%{
#include<stdio.h>
#include<string.h>

char str[100], sub[100];
int step = 0;
%}

%%

[a-zA-Z]+ {

    if(step == 0)
    {
        strcpy(str, yytext);
        step++;
    }
    else
    {
        strcpy(sub, yytext);

        if(strstr(str, sub))
            printf("Substring Found\n");
        else
            printf("Substring Not Found\n");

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
    printf("Enter main string and substring: ");
    yylex();
    return 0;
}