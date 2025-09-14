*** Settings ***
Library    SeleniumLibrary
Resource   ${EXEC_DIR}/resources/Keywords/Login_Keywords.robot

*** Variables ***
#Add_User
${ADMIN_MENU_ITEM}            xpath://*[@class="oxd-main-menu-item" and .="Admin"]
${SYSTEMUSERS_HEADER}         xpath://h5[text()='System Users']
${ADD_BUTTON}                 xpath://button[contains(.,"Add")]
${USERNAME_FIELD}             xpath://input[contains(@class, 'oxd-input--active') and contains(@class, 'oxd-input--error')]
${USERROLE_DROPDOWNLIST}      xpath://div[contains(@class, 'oxd-input-group__label-wrapper')][.//label[text()='User Role']]
${EMPLOYEENAME_SUGGESTION}    xpath://input[@placeholder='Type for hints...'][.="${employee_name}"]
${STATUS_DROPDOWNLIST}        xpath://div[contains(@class, 'oxd-input-group__label-wrapper')][.//label[text()='Status']]
${PASSWORD_FIELD}             xpath://input[@type='password' and contains(@class, 'oxd-input') and contains(@class, 'oxd-input--active')]
${CONFIRMPASSWORD_FIELD}      xpath://input[@type='password' and contains(@class, 'oxd-input') and contains(@class, 'oxd-input--active')]
${SAVE_BUTTON}                xpath://button[contains(.,"Save")]



*** Keywords ***
Navigate To Admin
    Click Element    ${ADMIN_MENU_ITEM}
    Wait Until Page Contains Element    ${SYSTEMUSERS_HEADER}

Create System User
    [Arguments]    ${username}    ${employee_name}    ${user_role}    ${status}    ${password}
    Click Button    ${ADD_BUTTON}  
    Wait Until Element Is Visible    ${USERNAME_FIELD} 
    Select From List By Label    ${USERROLE_DROPDOWNLIST}    ${user_role}
    Input Text    ${EMPLOYEENAME_FIELD}    ${employee_name}
    # wait for employee suggestion then select
    Wait Until Element Is Visible    ${EMPLOYEENAME_SUGGESTION}
    Click Element    ${EMPLOYEENAME_SUGGESTION}
    Select From List By Label    ${STATUS_DROPDOWNLIST}    ${status}
    Input Text    ${USERNAME_FIELD}     ${username}
    Input Text    ${PASSWORD_FIELD}     ${password}
    Input Text    ${CONFIRMPASSWORD_FIELD}    ${password}
    Click Button    ${SAVE_BUTTON}
    Wait Until Page Contains    ${username}

Verify Login With New User
    [Arguments]    ${username}    ${password}
    Logout
    Input Text     ${USERNAME_LOGIN_FIELD}    ${username}
    Input Text     ${PASSWORD_LOGIN_FIELD}     ${password}
    Click Button   ${LOGIN_BUTTON}
    Wait Until Page Contains Element    ${ORANGEHRM_LOGO} 