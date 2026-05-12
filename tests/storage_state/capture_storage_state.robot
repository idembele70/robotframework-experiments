*** Settings ***
Library     OperatingSystem
Library     Browser    timeout=20s    retry_assertions_for=20s


*** Variables ***
${FRONT_BASE_URL}           %{FRONT_BASE_URL=https://demo.realworld.show}
${STORAGE_STATE_PATH}       ${CURDIR}/.auth/%{env=dev}/%{username=toto}.storage.json


${SIGN_IN_HEADING_XPATH}    //h1[text()="Sign in"]


*** Test Cases ***
Exercise 1
    [Documentation]    ...
    [Setup]    Run Keywords    Open App    AND    Go To Login Page
    Login    %{email=toto@mail.fr}    %{password=toto}
    Wait For Authenticated Home Page
    Save To Storage
    Open App As Authenticated User    storage_state_path=${STORAGE_STATE_PATH}
    Go To Settings Page
    Settings Page Should Be Visible
    [Teardown]    Close Browser    ALL


*** Keywords ***
Open App
    [Documentation]    ...
    New Browser    browser=chromium    headless=${False}
    New Context    baseURL=${FRONT_BASE_URL}    ignoreHTTPSErrors=True
    New Page

Go To Login Page
    [Documentation]    ...
    Go To    /login
    Wait For Elements State    ${SIGN_IN_HEADING_XPATH}    attached

Login
    [Documentation]    ...
    [Arguments]    ${email}    ${password}
    Fill Text    //input[@placeholder="Email"]    ${email}
    Fill Text    //input[@placeholder="Password"]    ${password}
    Click    //button[normalize-space()="Sign in"]
    Wait For Elements State    ${SIGN_IN_HEADING_XPATH}    detached

Wait For Authenticated Home Page
    [Documentation]    ...
    Wait For Elements State    //a[@href="/settings"]    stable

Save To Storage
    [Documentation]    ...
    ${state_file} =    Save Storage State
    Move File    ${state_file}    ${STORAGE_STATE_PATH}

Open App As Authenticated User
    [Documentation]    ...
    [Arguments]    ${storage_state_path}
    New Browser    browser=chromium    headless=${False}
    New Context    baseURL=${FRONT_BASE_URL}    ignoreHTTPSErrors=True    storageState=${storage_state_path}
    New Page

Go To Settings Page
    [Documentation]    ...
    Go To    /settings

Settings Page Should Be Visible
    [Documentation]    ...
    Get Element States    //div[./h1[text()="Your Settings"]]/form    contains    visible
    Get Url    should end with    /settings
