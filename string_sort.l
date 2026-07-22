%{
#include<stdio.h>
#include<string.h>

char str[100];
%}

%%

[a-zA-Z]+ {

    strcpy(str, yytext);

    int len = strlen(str);

    for(int i = 0; i < len-1; i++)
    {
        for(int j = i+1; j < len; j++)
        {
            if(str[i] > str[j])
            {
                char temp = str[i];
                str[i] = str[j];
                str[j] = temp;
            }
        }
    }

    printf("Sorted String: %s\n", str);
    return 0;
}

%%

int yywrap()
{
    return 1;
}

int main()
{
    printf("Enter string: ");
    yylex();
    return 0;
}