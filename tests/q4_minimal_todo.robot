*** Settings ***
Documentation     Test Suite for Minimal Todo App targeting Core Features
Resource          ../resources/keywords.resource
Suite Setup       Open Minimal Todo App
Suite Teardown    Close App
Test Setup        Wait Until Home Screen Ready
Test Teardown     Run Keyword And Ignore Error    Capture Page Screenshot

*** Variables ***
${TEST_TASK_TITLE}    Meeting with QA Team
${TEST_TASK_DATE}     2025

*** Test Cases ***
TC001_Create_New_Todo_With_Reminder
    [Documentation]    Verify that a user can create a new Todo item with a reminder date.
    Go To Add New Todo
    Input Task Details With Reminder    ${TEST_TASK_TITLE}
    Save Todo Item
    Verify Task Exists    ${TEST_TASK_TITLE}
    Page Should Contain Text    ${TEST_TASK_DATE}

TC002_Edit_Existing_Todo
    [Documentation]    Verify that user can edit details of an existing task.
    ${EDITED_TITLE}=    Set Variable    Edit Task
    Edit Task Title    ${TEST_TASK_TITLE}    ${EDITED_TITLE}
    Set Suite Variable    ${TEST_TASK_TITLE}    ${EDITED_TITLE}

TC003_Delete_Todo_By_Swipe
    [Documentation]    Verify that a user can delete an existing Todo item by swiping.
    Verify Task Exists    ${TEST_TASK_TITLE}
    Swipe To Delete Task    ${TEST_TASK_TITLE}
    Verify Task Not Exists    ${TEST_TASK_TITLE}