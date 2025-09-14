*** Settings ***
Library         SeleniumLibrary
Library         Screenshot
Resource        ${EXEC_DIR}/Resources/Keywords/Admin_Keywords.robot
Resource        ${EXEC_DIR}/Resources/Keywords/Login_Keywords.robot
Resource        ${EXEC_DIR}/Resources/Keywords/PIM_Keywords.robot
Resource        ${EXEC_DIR}/Resources/Keywords/Recruitment_Keywords.robot
Resource        ${EXEC_DIR}/Resources/Variables/OrangeHRM_Variables.robot
Suite Setup     Open Browser To Login
Suite Teardown  Close Browser
Test Teardown     Capture Page Screenshot On Failure

*** Test Cases ***

Create Employee (PIM Module)
    [Tags]    smoke
    Login As Admin
    Navigate To PIM
    Create Employee    ${EMPLOYEE_FIRST_NAME}    ${EMPLOYEE_LAST_NAME}
    Verify Employee Created    ${EMPLOYEE_FIRST_NAME}    ${EMPLOYEE_LAST_NAME}

Search Employee
    [Tags]    regression
    Navigate To PIM
    #${full_name}=    Set Variable    ${EMPLOYEE_FIRST_NAME} ${EMPLOYEE_LAST_NAME}
    Search Employee    ${EMPLOYEE_FIRST_NAME}    ${EMPLOYEE_LAST_NAME}
    Verify Employee Details    ${EMPLOYEE_FIRST_NAME}    ${EMPLOYEE_LAST_NAME}

Create Vacancy (Recruitment Module)
    [Tags]    smoke
    Navigate To Recruitment
    Create Vacancy    ${VACANCY_NAME}    ${JOB_TITLE}
    Verify Vacancy Created    ${VACANCY_NAME}

Add Candidate
    [Tags]    regression
    Navigate To Recruitment
    Navigate To Candidates
    Add Candidate    ${CANDIDATE_FIRST_NAME}    ${CANDIDATE_LAST_NAME}    ${CANDIDATE_EMAIL}    ${CANDIDATE_KEYWORD}
    Verify Candidate Added    ${CANDIDATE_FIRST_NAME}    ${CANDIDATE_LAST_NAME}

Create System User and Login
    [Tags]    smoke
    Navigate To Admin
    Create System User    ${NEW_USER_USERNAME}    ${EMPLOYEE_NAME}    ${USER_ROLE}    ${STATUS}    ${NEW_USER_PASSWORD}
    Verify Login With New User    ${NEW_USER_USERNAME}    ${NEW_USER_PASSWORD}