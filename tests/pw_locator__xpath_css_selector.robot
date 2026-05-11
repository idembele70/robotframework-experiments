*** Settings ***
Library         Browser

Test Setup      Initialize App
Test Teardown    Highlight Questions Elements


*** Variables ***
&{CONTEXT_OPTIONS}      baseURL=https://demo.realworld.show/    bypassCSP=${True}    ignoreHTTPSErrors=${True}


*** Test Cases ***
Question 1
    [Documentation]     Sélectionne le lien Sign in du menu principal.
    ${pw_locator} =    Get Element By Role    LINK    name=Sign in
    Highlight Elements    ${pw_locator}    color=blue
    ${xpath_selector} =    Set Variable    //a[@href="/login"][normalize-space()="Sign in"]
    Highlight Elements    ${xpath_selector}    color=green
    ${css_selector} =    Set Variable    a[href="/login"]
    Highlight Elements    ${css_selector}    color=red

Question 2
    [Documentation]    Sélectionne le lien Sign up du menu principal.
    ${pw_locator} =    Get Element    a:has-text('Sign up')
    Highlight Elements    ${pw_locator}    color=blue
    ${xpath_selector} =    Set Variable    //a[@href="/register" and normalize-space()="Sign up"]
    Highlight Elements    ${xpath_selector}    color=green
    ${css_selector} =    Set Variable    a[routerlink="/register"]
    Highlight Elements    ${css_selector}    color=red

Question 3
    [Documentation]    Sélectionne le lien Home du menu principal.
    ${pw_locator} =    Get Element    a.navbar-brand:has(img[src="assets/conduit-logo.svg"])
    Highlight Elements    ${pw_locator}    color=yellow
    ${xpath_selector} =    Set Variable    //a[@class="navbar-brand"]
    Highlight Elements    ${xpath_selector}    color=blue
    ${css_selector} =    Set Variable    a.navbar-brand
    Highlight Elements    ${css_selector}    color=red

Question 4
    [Documentation]    Sélectionne le lien Global Feed dans la section des filtres d’articles.
    ${pw_locator} =    Get Element By Role    LINK    name=Global Feed
    ${xpath_selector} =    Set Variable    //a[normalize-space()="Global Feed"]
    ${css_selector} =    Set Variable    a[href="/"]
    Set Test Variable    ${pw_locator}    ${pw_locator}
    Set Test Variable    ${xpath_selector}    ${xpath_selector}
    Set Test Variable    ${css_selector}    ${css_selector}

Question 5
    [Documentation]    Sélectionne le titre du premier article JavaScript.
    ${pw_locator} =    Get Element    app-article-preview:has(h1:text-is('How to Learn JavaScript Efficiently'))
    ${xpath_selector} =    Set Variable    //app-article-preview/div[@class="article-preview"][a[@href="/article/how-to-learn-javascript-efficiently"]]
    ${css_selector} =    Set Variable    .article-preview:has(a[href="/article/how-to-learn-javascript-efficiently"])
    Set Test Variables For Teardown    ${pw_locator}    ${xpath_selector}    ${css_selector}

Question 6
    [Documentation]    Sélectionne l’auteur johndoe du premier article.
    ${pw_locator} =    Get Element By Role    LINK    name=johndoe
    ${xpath_selector} =    Set Variable    //div[@class="article-preview"]//a[@class="author" and @href="/profile/johndoe" and normalize-space()="johndoe"]
    ${css_selector} =    Set Variable    .article-preview a.author[href="/profile/johndoe"]
    Set Test Variables For Teardown    ${pw_locator}    ${xpath_selector}    ${css_selector}

Question 7
    [Documentation]    Sélectionne le bouton favori du premier article.
    ${pw_locator} =    Get Element    app-article-preview:has(h1:text-is('How to Learn JavaScript Efficiently')) >> button:has(i.ion-heart)
    ${xpath_selector} =    Set Variable    //div[@class="article-preview" and a[@href="/article/how-to-learn-javascript-efficiently"]]//button
    ${css_selector} =    Set Variable    .article-preview:has(a[href="/article/how-to-learn-javascript-efficiently"]) button
    Set Test Variables For Teardown    ${pw_locator}    ${xpath_selector}    ${css_selector}

Question 8
    [Documentation]    Sélectionne le tag javascript du premier article.
    ${pw_locator} =    Get Element    .preview-link[href="/article/how-to-learn-javascript-efficiently"] >> li.tag-default:text-matches("^ javascript $")
    ${xpath_selector} =    Set Variable    //a[@class="preview-link" and @href="/article/how-to-learn-javascript-efficiently"]//li[normalize-space()="javascript"]
    ${css_selector} =    Set Variable    .preview-link[href="/article/how-to-learn-javascript-efficiently"] li:nth-child(2)
    Set Test Variables For Teardown    ${pw_locator}    ${xpath_selector}    ${css_selector}

Question 9
    [Documentation]    Sélectionne le lien de l’article React Hooks.
    ${pw_locator} =    Get Element    a.preview-link[href="/article/react-hooks-best-practices"]
    ${xpath_selector} =    Set Variable    //a[@class="preview-link" and @href="/article/react-hooks-best-practices"]
    ${css_selector} =    Set Variable    a.preview-link[href="/article/react-hooks-best-practices"]
    Set Test Variables For Teardown    ${pw_locator}    ${xpath_selector}    ${css_selector}

Question 10
    [Documentation]    Sélectionne l’auteur janesmith du second article.
    ${pw_locator} =    Get Element By Role    LINK    name=janesmith
    ${xpath_selector} =    Set Variable    //a[@href="/profile/janesmith" and normalize-space()="janesmith"]
    ${css_selector} =    Set Variable    a.author[href="/profile/janesmith"]
    Set Test Variables For Teardown    ${pw_locator}    ${xpath_selector}    ${css_selector}
    


*** Keywords ***
Initialize App
    [Documentation]    ...
    New Browser    chromium    headless=${False}
    New Context    &{CONTEXT_OPTIONS}
    New Page    /

Highlight Questions Elements
    [Documentation]    ...
    Highlight Elements    ${pw_locator}    color=yellow    
    Highlight Elements    ${xpath_selector}    color=blue
    Highlight Elements    ${css_selector}    color=red

Set Test Variables For Teardown
    [Documentation]    ...
    [Arguments]    ${pw_locator}    ${xpath_selector}    ${css_selector}
    Set Test Variable    ${pw_locator}    ${pw_locator}
    Set Test Variable    ${xpath_selector}    ${xpath_selector}
    Set Test Variable    ${css_selector}    ${css_selector}