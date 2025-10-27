%{
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
int cont_linha = 1;
%}


%x COMENTARIO

L         [a-zA-Z_]
D         [0-9]

%%

 /* comentario uma linha */
¢.* { } 

<INITIAL>"!@"       {BEGIN(COMENTARIO);}
<COMENTARIO>"@!"    {BEGIN(INITIAL);}

 /* regras para o estado COMENTARIO */
<COMENTARIO>"\n" {cont_linha++;}
<COMENTARIO>. { }

"read <="                                           { printf("T_LEIA:\t\t%s\n", yytext); }
"write =>"                                          { printf("T_LEIA:\t\t%s\n", yytext); }
"int"|"float"|"char"|"string"|"bool"                { printf("T_TIPO:\t\t%s\n", yytext); }
"<"|">"|"=="|"&&"|">="|"<="|"!="|"and"|"or"|"||"    { printf("T_LOGICO:\t\t%s\n", yytext); } 
"++"|"--"                                           { printf("T_INC_DEC:\t\t%s\n", yytext); }
"+="|"-="                                           { printf("T_ATRIB_COMP:\t\t%s\n", yytext); }
"+"|"-"|"*"|"/"                                     { printf("T_ARITIMETICO:\t\t%s\n", yytext); 
                                                      return yytext[0]; }
"="                                                 { printf("T_ATRIBUICAO:\t\t%s\n", yytext); }
"for"|"do"|"while"                                  { printf("T_REPETICAO:\t\t%s\n", yytext); }
"return"                                            { printf("T_RETORNO:\t\t%s\n", yytext); }
"true"|"false"                                      { printf("T_BOOLEANO:\t\t%s\n", yytext); }
"if"|"else"                                         { printf("T_CONDICIONAL:\t\t%s\n", yytext); }
"&"                                                 { printf("T_MEMORIA:\t\t%s\n", yytext); }
"["|"]"|"{"|"}"|"("|")"|";"|":"|","|"."             { printf("T_DELIMITADORES:\t\t%s\n", yytext); }

{D}+             { printf("INT:\t\t%s\n", yytext); }
{D}+\.{D}+       { printf("FLOAT:\t\t%s\n", yytext); }
\"[^\n\"]*\"     { printf("STRING:\t\t%s\n", yytext); }
'([^\n'])'       { printf("CHAR:\t\t\t%s\n", yytext); }
{L}({L}|{D})*    { printf("ID:\t\t%s\n", yytext); }

[ \t\r]+        { }
\n              { cont_linha++; }

.               { printf("ERRO: Caractere nao reconhecido '%s' na linha %d\n", yytext, cont_linha); }

%%

//implementação utilizando C

int yywrap() {
    return 1;
}

int main(int argc, char *argv[]) {
    FILE *arquivo;

    if (argc > 1) {
        arquivo = fopen(argv[1], "r");
        if (!arquivo) {
            printf("Erro ao abrir o arquivo %s\n", argv[1]);
            return 1;
        }
        yyin = arquivo;
        printf("=== Analise Lexica do arquivo: %s ===\n\n", argv[1]);
    } else {
        printf("=== Analise Lexica (entrada padrao) ===\n");
        printf("Digite o codigo (Ctrl+D para finalizar):\n\n");
    }

    yylex();

    if (argc > 1) {
        fclose(arquivo);
    }

    printf("\n=== Analise Lexica Concluida ===\n");
    return 0;
}


