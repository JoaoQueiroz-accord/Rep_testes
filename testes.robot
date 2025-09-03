*** Settings ***
Resource    resource_testes.robot

*** Test Cases ***
Caso de teste 1 - Acesso ao menu "Eletrônicos"
    Dado que estou na home page da Amazon
    Verificar se aparece a categoria "Computadores e Informática"
    Fechar

Caso de teste 2 - Pesquisa de um Produto
    Dado que estou na home page da Amazon
    Escrever o nome do Notebook Acer na barra de Pesquisa
    Fechar
    
Caso de teste 3 - Pesquisando uma lista de produtos
    Dado que estou na home page da Amazon
    Iterando a lista de produtos
    Fechar
    
