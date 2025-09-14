*** Settings ***
Library    SeleniumLibrary

*** Variables ***
#Add_Vacancy
${RECRUITMENT_MENU_ITEM}      xpath://span[text()='Recruitment']
${RECRUITMENT_HEADER}         xpath://h6[text()='Recruitment']
${VACANCIES_BUTTON}           xpath://a[text()="Vacancies"]
${ADD_BUTTON}                 xpath://button[contains(.,"Add")]
${VACANCYNAME_FIELD}          xpath://div[@data-v-957b4417]//input[contains(@class, 'oxd-input') and contains(@class, 'oxd-input--active')]
${JOBTITLE_LIST}              xpath://div[contains(@class, 'oxd-select-wrapper')]//div[contains(@class, 'oxd-select-text-input')]
${SAVE_BUTTON}                xpath://button[contains(.,"Save")]

#Add_Candidate
${CANDIDATES_BUTTON}           xpath://a[text()="Candidates"]
${CANDIDATE_NAME_FIELD}        xpath://input[@placeholder='Type for hints...']
${ADD_CANDIDATE_BUTTON}        xpath://button[contains(.,"Add")]
${FIRSTNAME_FIELD}             xpath://input[@name='firstName']
${LASTNAME_FIELD}              xpath://input[@name='lastName']
${EMAIL_FIELD}                 xpath://input[contains(@class, 'oxd-input--active') and @placeholder='Type here']
${KEYWORDS_FIELD}              xpath://input[@placeholder='Enter comma seperated words...']
${SAVE_CANDIDATE_BUTTON}       xpath://button[contains(.,"Save")]
${CANDIDATE_NAME_CELL}         xpath://div[@class="oxd-table-body"]//div[contains(@class,"oxd-table-row")]/div[3]/div

*** Keywords ***
Navigate To Recruitment
    Click Element    ${RECRUITMENT_MENU_ITEM}
    Wait Until Page Contains Element    ${RECRUITMENT_HEADER}

Create Vacancy
    [Arguments]    ${vacancy_name}    ${job_title}
    Click Element    ${VACANCIES_BUTTON}
    Wait Until Element Is Visible    ${ADD_BUTTON}
    Click Button    ${ADD_BUTTON}
    Wait Until Element Is Visible    ${VACANCYNAME_FIELD}
    Input Text    ${VACANCYNAME_FIELD}     ${vacancy_name}
    Select From List By Label    ${JOBTITLE_LIST}   ${job_title}
    Click Button    ${SAVE_BUTTON}
    Wait Until Page Contains    ${VACANCYNAME_FIELD}

Verify Vacancy Created
    [Arguments]    ${vacancy_name}
    Wait Until Page Contains    ${VACANCYNAME_FIELD}   5s

Navigate To Candidates
    Click Element    ${CANDIDATES_BUTTON}
    Wait Until Page Contains Element    ${CANDIDATE_NAME_FIELD}

Add Candidate
    [Arguments]    ${first_name}    ${last_name}    ${email}    ${keyword}
    Click Button    ${ADD_CANDIDATE_BUTTON}
    Wait Until Element Is Visible    ${FIRSTNAME_FIELD}
    Input Text    ${FIRSTNAME_FIELD}   ${first_name}
    Input Text    ${LASTNAME_FIELD}     ${last_name}
    Input Text    ${EMAIL_FIELD}          ${email}
    Input Text    ${KEYWORDS_FIELD}       ${keyword}
    Click Button    ${SAVE_CANDIDATE_BUTTON}
    Wait Until Page Contains    ${first_name}    ${last_name}

Verify Candidate Added
    [Arguments]    ${first_name}    ${last_name}
    ${candidate_name_cell}=    Get Text    ${CANDIDATE_NAME_CELL}
    Should Contain    ${candidate_name_cell}    ${first_name} ${last_name}