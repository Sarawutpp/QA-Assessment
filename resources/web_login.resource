*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${LOGIN_URL}        http://the-internet.herokuapp.com/login
${BROWSER}          Chrome
# Locators (ระบุตำแหน่ง Element ที่นี่ที่เดียว แก้ไขง่าย)
${INPUT_USERNAME}   id=username
${INPUT_PASSWORD}   id=password
${BTN_LOGIN}        xpath=//button[@type='submit']
${BTN_LOGOUT}       xpath=//a[@href='/logout']
${MSG_FLASH}        id=flash

*** Keywords ***
Open Login Page
    Open Browser    ${LOGIN_URL}    ${BROWSER}
    Maximize Browser Window
    Wait Until Element Is Visible    ${INPUT_USERNAME}

Input Credentials
    [Arguments]    ${username}    ${password}
    Input Text    ${INPUT_USERNAME}    ${username}
    Input Text    ${INPUT_PASSWORD}    ${password}

Click Login Button
    Click Element    ${BTN_LOGIN}

Click Logout Button
    Click Element    ${BTN_LOGOUT}

Verify Login Success Message
    [Documentation]    Checks if the success message is visible
    Wait Until Element Is Visible    ${MSG_FLASH}
    Element Should Contain    ${MSG_FLASH}    You logged into a secure area!

Verify Error Message
    [Arguments]    ${expected_message}
    Wait Until Element Is Visible    ${MSG_FLASH}
    Element Should Contain    ${MSG_FLASH}    ${expected_message}