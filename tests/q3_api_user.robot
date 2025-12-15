*** Settings ***
Documentation     Automated Test for API GET Request (Question 3)
Library           RequestsLibrary
Library           Collections

*** Variables ***
${BASE_URL}       https://reqres.in
${USER_ID}        12
${NOT_FOUND_ID}   1234

*** Test Cases ***
Get User Profile Success
    [Documentation]    Verify get user profile api will return correct data.
    [Tags]    API
    Create Session    reqres    ${BASE_URL}    verify=true
    
    # 1. Send GET request
    ${response}=    GET On Session    reqres    /api/users/${USER_ID}
    
    # 2. Verify Status Code is 200
    Status Should Be    200    ${response}
    
    # 3. Verify Response Body (Data Validation)
    ${json}=    Set Variable    ${response.json()}
    ${data}=    Get From Dictionary    ${json}    data
    
    # Check specific fields as per requirement
    Dictionary Should Contain Item    ${data}    id            ${USER_ID}
    Dictionary Should Contain Item    ${data}    email         rachel.howell@reqres.in
    Dictionary Should Contain Item    ${data}    first_name    Rachel
    Dictionary Should Contain Item    ${data}    last_name     Howell
    Dictionary Should Contain Item    ${data}    avatar        https://reqres.in/img/faces/12-image.jpg

Get User Profile Not Found
    [Documentation]    Verify api returns 404 when user does not exist.
    [Tags]    API
    Create Session    reqres    ${BASE_URL}    verify=true
    
    # 1. Send GET request (Expected 404)
    ${response}=    GET On Session    reqres    /api/users/${NOT_FOUND_ID}    expected_status=404
    
    # 2. Verify Status Code is 404
    Status Should Be    404    ${response}
    
    # 3. Verify Response Body is empty dictionary {}
    # Note: reqres.in returns {} for 404, check that it is empty
    Should Be Empty    ${response.json()}