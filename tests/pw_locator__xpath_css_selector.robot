*** Settings ***
Library    Browser

Test Setup    Initialize App

*** Variables ***
&{CONTEXT_OPTIONS}    baseURL=https://demo.realworld.show/    bypassCSP=${True}    clientCertificates=${None}


*** Test Cases ***
Question 1
    [Documentation]     Cible le bouton de pagination actif numéroté "1" de la liste d'articles.
    ${pw_locator} =    Get Element By Role    BUTTON    name=1    exact=True
    Highlight Elements    ${pw_locator}
    ${xpath_selector} =    Set Variable    //button[@class="page-link"][normalize-space()="1"]
    Highlight Elements    ${xpath_selector}
    ${css_selector} =    Set Variable    button.page-link
    Highlight Elements    ${css_selector}

*** Keywords ***
Initialize App
    [Documentation]    ...
    New Context    &{CONTEXT_OPTIONS}
    New Page
