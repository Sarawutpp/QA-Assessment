*** Settings ***
Documentation     Automated Test for Login Functionality (Question 2)
Resource          ../resources/web_login.resource
Test Teardown     Close All Browsers

*** Test Cases ***
Login Success - Correct Username and Password
    [Documentation]    Verify that users can login successfully.
    Open Login Page
    Input Credentials    tomsmith    SuperSecretPassword!
    Click Login Button
    Verify Login Success Message
    # Step 3 in requirement: Click Logout
    Click Logout Button
    Page Should Contain    You logged out of the secure area!

Login Failed - Password Incorrect
    [Documentation]    Verify login fails with correct username but wrong password.
    Open Login Page
    Input Credentials    tomsmith    WrongPassword!
    Click Login Button
    Verify Error Message    Your password is invalid!

Login Failed - Username Not Found
    [Documentation]    Verify login fails with non-existent username.
    Open Login Page
    Input Credentials    tomholland    Password!
    Click Login Button
    Verify Error Message    Your username is invalid!