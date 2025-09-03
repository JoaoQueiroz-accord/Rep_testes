*** Settings ***
Resource    resource_testes.robot

*** Test Cases ***
Caso de teste 1 - Acesso ao menu "Eletrônicos"
    Abrir navegador
    Entrar no menu "Eletrônicos"
    Verificar se o título da página fica "Eletrônicos e Tecnologia | Amazon.com.br"
    Verificar se aparece a categoria "Computadores e Informática"

Caso de teste 2 - Pesquisa de um Produto
    Escrever o nome do Notebook Acer na barra de Pesquisa
    Fechar
    
Caso de teste 3 - Pesquisando uma lista de produtos
    Abrir navegador
    Entrar no menu "Eletrônicos"
    Verificar se o título da página fica "Eletrônicos e Tecnologia | Amazon.com.br"
    Iterando a lista de produtos
    Fechar
    
