*** Settings ***
Library    SeleniumLibrary

*** Variables ***
#Add_Employee
${PIM_MENU_ITEM}      xpath://span[text()='PIM']
${PIM_HEADER}         xpath://h6[text()="PIM"]
${ADD_BUTTON}         xpath://button[contains(.,"Add")]
${FIRSTNAME_FIELD}    xpath://input[@name='firstName']
${LASTNAME_FIELD}     xpath://input[@name='lastName']
${SAVE_BUTTON}        xpath://button[contains(.,"Save")]
${EMPLOYEENAME_FIELD}    xpath://h6[contains(@class, 'oxd-text--h6') and contains(@class, '--strong')]

#Employee_List
${EMPLOYEE_NAME}      xpath://input[@placeholder='Type for hints...']
${SEARCH_BUTTON}      xpath://button[contains(.,"Search")]
${EMPLOYEENAME_LIST}    xpath:////div[@role='columnheader' and contains(text(), 'First')]

*** Keywords ***
Navigate To PIM
    Click Element     ${PIM_MENU_ITEM}
    Wait Until Page Contains Element    ${PIM_HEADER}    5s

Create Employee
    [Arguments]    ${first_name}    ${last_name}
    Click Button    ${ADD_BUTTON}
    Wait Until Element Is Visible    ${FIRSTNAME_FIELD}
    Input Text    ${FIRSTNAME_FIELD}    ${first_name}
    Input Text    ${LASTNAME_FIELD}     ${last_name}
    Click Button    ${SAVE_BUTTON}
    Wait Until Element Is Visible         ${EMPLOYEENAME_FIELD}  10s

Verify Employee Created
    [Arguments]    ${first_name}    ${last_name}
    Should Be Equal    ${EMPLOYEE_FIRST_NAME}   ${first_name}
    Should Be Equal    ${EMPLOYEE_LAST_NAME}    ${last_name}

Search Employee
    [Arguments]    ${first_name}    ${last_name}
    Wait Until Element Is Visible    ${EMPLOYEE_NAME}
    Input Text    ${EMPLOYEE_NAME}    ${first_name} ${last_name}
    Click Button    ${SEARCH_BUTTON}
    Execute JavaScript    window.scrollBy(0, 500)
    Wait Until Page Contains    ${first_name}  10s

Verify Employee Details
    [Arguments]    ${first_name}    ${last_name}
    Page Should Contain    ${first_name}
    Page Should Contain    ${last_name}