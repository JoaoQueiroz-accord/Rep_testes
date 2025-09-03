*** Settings ***
Library    SeleniumLibrary

*** Variables ***

${eletronicos}    //a[contains(text(),'Eletrônicos')]
${nav_categoria}    //*[@id="a-page"]/div[1]/div[2]/div[3]/div[3]/div/div/div/div[1]/div/h2/span
${carrossel}    //*[@id="anonCarousel2"]/ol
${barra_pesquisa}    twotabsearchtextbox
${botao_pesquisa}    nav-search-submit-button
@{produtos_lista}    Iphone    Ipad    AppleWatch    AirPods

 
*** Keywords ***
Abrir navegador
    Open Browser    https://www.Amazon.com.br    chrome

Entrar no menu "Eletrônicos"
    Maximize Browser Window
    #Execute Javascript    document.body.style.zoom='75%'
    Wait Until Element Is Visible    locator=${eletronicos}    timeout=5
    Click Element    locator=${eletronicos}

Verificar se o título da página fica "Eletrônicos e Tecnologia | Amazon.com.br"
    Wait Until Page Contains    text=Eletrônicos e Tecnologia

Verificar se aparece a categoria "Computadores e Informática"
    Wait Until Element Is Visible    locator=${carrossel}
    #Click Element    locator=//*[@id="anonCarousel2"]/ol/li[1]

Escrever o nome do ${produto} na barra de Pesquisa
    Input Text    locator=${barra_pesquisa}    text=${produto}
    Click Element    locator=${botao_pesquisa}

Iterando a lista de produtos
    FOR    ${produto_lista}    IN    @{produtos_lista}
         Input Text    locator=${barra_pesquisa}    text=${produto_lista}
         Click Element    locator=${botao_pesquisa}
         Sleep    2s
         Capture Page Screenshot
         Go Back
    END

Fechar 
    Capture Page Screenshot
    Close Browser

Dado que estou na home page da Amazon
    Abrir navegador
    Entrar no menu "Eletrônicos"
    Verificar se o título da página fica "Eletrônicos e Tecnologia | Amazon.com.br"


