*** Settings ***
Library           AppiumLibrary
Library           String
Library           DateTime

*** Variables ***
${REMOTE_URL}          http://127.0.0.1:4723
${PLATFORM_NAME}       Android
${AUTOMATION_NAME}     UiAutomator2
${DEVICE_NAME}         Android Emulator
${APP_PACKAGE}         com.avjindersinghsekhon.minimaltodo
${APP_ACTIVITY}        com.example.avjindersinghsekhon.toodle.MainActivity

${FAB_ADD}             id=${APP_PACKAGE}:id/addToDoItemFAB
${TODO_LIST_CONTAINER} id=${APP_PACKAGE}:id/toDoRecyclerView

${INPUT_TITLE}         id=${APP_PACKAGE}:id/userToDoEditText
${SWITCH_REMINDER}     id=${APP_PACKAGE}:id/toDoHasDateSwitchCompat
${INPUT_DATE_ID}       id=${APP_PACKAGE}:id/newTodoDateEditText
${INPUT_TIME_ID}       id=${APP_PACKAGE}:id/newTodoTimeEditText
${BTN_SAVE}            id=${APP_PACKAGE}:id/makeToDoFloatingActionButton

${PICKER_OK_BTN}       xpath=//*[@text="OK"]
${PICKER_CANCEL_BTN}   xpath=//*[@text="CANCEL"]

*** Keywords ***
Open Minimal Todo App
    Open Application    ${REMOTE_URL}
    ...    platformName=${PLATFORM_NAME}
    ...    automationName=${AUTOMATION_NAME}
    ...    deviceName=${DEVICE_NAME}
    ...    appPackage=${APP_PACKAGE}
    ...    appActivity=${APP_ACTIVITY}
    ...    autoGrantPermissions=true
    ...    newCommandTimeout=300
    ...    noReset=false
    Wait Until Home Screen Ready

Close App
    Run Keyword And Ignore Error    Capture Page Screenshot
    Run Keyword And Ignore Error    Close Application

Wait Until Home Screen Ready
    Wait Until Page Contains Element    ${FAB_ADD}    timeout=20s

Go To Add New Todo
    Click Element    ${FAB_ADD}
    Wait Until Page Contains Element    ${INPUT_TITLE}    timeout=10s

Select Tomorrow Date In Picker
    ${tomorrow_date}=    Get Current Date    increment=1 day    result_format=%d %B %Y
    Log    Selecting date: ${tomorrow_date}
    ${selector}=    Set Variable    android=new UiScrollable(new UiSelector().scrollable(true)).scrollIntoView(new UiSelector().description("${tomorrow_date}"))
    Click Element    ${selector}
    Wait Until Page Contains Element    ${PICKER_OK_BTN}    timeout=5s
    Click Element    ${PICKER_OK_BTN}

Input Task Details With Reminder
    [Arguments]    ${task_title}
    Input Text    ${INPUT_TITLE}    ${task_title}
    Hide Keyboard
    Wait Until Page Contains Element    ${SWITCH_REMINDER}    timeout=5s
    Click Element    ${SWITCH_REMINDER}
    Wait Until Page Contains Element    ${INPUT_DATE_ID}    timeout=5s
    Sleep    1s
    Click Element    ${INPUT_DATE_ID}
    Wait Until Page Contains Element    ${PICKER_OK_BTN}    timeout=5s
    Select Tomorrow Date In Picker

Save Todo Item
    Click Element    ${BTN_SAVE}
    Wait Until Home Screen Ready

Edit Task Title
    [Arguments]    ${old_title}    ${new_title}
    Wait Until Page Contains    ${old_title}    timeout=10s
    Click Element    xpath=//*[@text="${old_title}"]
    Wait Until Page Contains Element    ${INPUT_TITLE}    timeout=5s
    Clear Text    ${INPUT_TITLE}
    Input Text    ${INPUT_TITLE}    ${new_title}
    Hide Keyboard
    Click Element    ${BTN_SAVE}
    Wait Until Home Screen Ready
    Verify Task Exists    ${new_title}

Swipe To Delete Task
    [Arguments]    ${task_title}
    ${element_xpath}=    Set Variable    xpath=//*[@text="${task_title}"]
    Wait Until Page Contains Element    ${element_xpath}    timeout=10s
    ${window_height}=    Get Window Height
    ${element_location}=    Get Element Location    ${element_xpath}
    ${element_size}=    Get Element Size    ${element_xpath}
    ${center_y_pixel}=    Evaluate    ${element_location['y']} + (${element_size['height']} / 2)
    ${y_percent}=    Evaluate    (${center_y_pixel} / ${window_height}) * 100
    Log    Swiping Row '${task_title}' at ${y_percent}% height.
    Swipe By Percent    90    ${y_percent}    10    ${y_percent}    2000
    Sleep    2s
    Verify Task Not Exists    ${task_title}

Verify Task Exists
    [Arguments]    ${task_title}
    Wait Until Page Contains    ${task_title}    timeout=10s

Verify Task Not Exists
    [Arguments]    ${task_title}
    Page Should Not Contain Text    ${task_title}