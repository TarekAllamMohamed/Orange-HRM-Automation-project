*** Settings ***
Library    SeleniumLibrary
Suite Setup    Open Browser To Login
Suite Teardown    Close Browser

*** Variables ***
#LOGIN
${USERNAME_LOGIN_FIELD}    xpath://input[@name='username']
${PASSWORD_LOGIN_FIELD}    xpath://input[@name='password']
${LOGIN_BUTTON}            xpath://button[normalize-space()='Login']
${ORANGEHRM_LOGO}          xpath://img[@alt='client brand banner']
#LOGOUT
${EMPLOYEE_DROPDOWNLIST}    xpath://span[contains(@class, 'oxd-userdropdown-tab')]
${LOGOUT_BUTTON}            xpath://a[text()="Logout"]

*** Keywords ***

Open Browser To Login
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window
    Wait Until Element Is Visible    ${USERNAME_LOGIN_FIELD}    10s

Login As Admin
    [Documentation]    Logs in OrangeHRM System
    Input Text    ${USERNAME_LOGIN_FIELD}    ${USERNAME}
    Input Text    ${PASSWORD_LOGIN_FIELD}    ${PASSWORD}
    Click Button    ${LOGIN_BUTTON}
    Wait Until Page Contains Element    ${ORANGEHRM_LOGO}    10s

Logout
    Click Element    ${EMPLOYEE_DROPDOWNLIST}
    Click Element    ${LOGOUT_BUTTON}
    Wait Until Element Is Visible    ${LOGIN_BUTTON}    10s

Close Browser
    Close Browser