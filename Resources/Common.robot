*** Settings ***
Library  SeleniumLibrary
Library  LambdaTestStatus.py

*** Variables ***

# Defaults for runs that pass no --variable; the Makefile targets override them
${browserName}      Chrome
${platform}         %{TARGET_OS=Windows 10}
${version}          latest
${visual}           true
${network}          true
${console}          true
${REMOTE_URL}       https://%{LT_USERNAME}:%{LT_ACCESS_KEY}@hub.lambdatest.com/wd/hub
${TIMEOUT}          3000

*** Keywords ***

Open test browser
    [Timeout]   ${TIMEOUT}
    ${options}=    Lambdatest Options    ${browserName}    ${version}    ${platform}
    ...    ${visual}    ${network}    ${console}
    Open browser  https://www.testmuai.com/selenium-playground/todo-app/  browser=${browserName}
    ...  remote_url=${REMOTE_URL}
    ...  options=${options}
    Set Selenium Implicit Wait    10 seconds

Open test browser for Selenium Playground
    [Timeout]   ${TIMEOUT}
    ${options}=    Lambdatest Options    ${browserName}    ${version}    ${platform}
    ...    ${visual}    ${network}    ${console}
    Open browser  https://www.testmuai.com/selenium-playground/  browser=${browserName}
    ...  remote_url=${REMOTE_URL}
    ...  options=${options}
    Set Selenium Implicit Wait    10 seconds    

Close test browser
    Run keyword if  '${REMOTE_URL}' != ''
    ...  Report Lambdatest Status
    ...  ${TEST_NAME} 
    ...  ${TEST_STATUS} 
    Close all browsers