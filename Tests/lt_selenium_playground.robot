*** Settings ***

Resource  ../Resources/Common.robot

Test Setup  Common.Open test browser for Selenium Playground
Test Teardown  Common.Close test browser

*** Variables ***

*** Test Cases ***

Demonstration of Robot framework on Selenium Playground
	[Timeout]   ${TIMEOUT}
	Wait Until Page Contains Element  xpath://a[.='Input Form Submit']  timeout=30s

	Click link  xpath=//a[.='Input Form Submit']
	Wait Until Page Contains Element  name:name  timeout=30s
	# The page is server-rendered: wait until React has attached the submit handler
	Wait For Condition  const f \= document.getElementById('seleniumform'); return !!f && Object.keys(f).some(k \=> k.startsWith('__reactProps'))  timeout=30s
	# Enter details in the input form

	# Name
	Input text  name:name   TestName
	Sleep   5

	# Email
	${email}   Set Variable    inputEmail4
	Input text  ${email}       testing@gmail.com

    # Password
	${passwd}   Set Variable    //input[@name='password']
	Input text  ${passwd}       Password1

	# Company
	${company}  Set Variable    //input[@id='company']
	Input text  ${company}      LambdaTest

	# Website
	${website}  Set Variable    css=#websitename
	Input text  ${website}      https://wwww.lambdatest.com

	# Country
	${country}   Set Variable    name:country
	select from list by value    ${country}     US

    # City
	${city}   Set Variable    //input[@id='inputCity']
	Input text  ${city}       San Jose

	# Address 1
	${address1}  Set Variable    id:inputAddress1
	Input text  ${address1}      Googleplex, 1600 Amphitheatre Pkwy

	# Website
	${address2}  Set Variable     id:inputAddress2
	Input text  ${address2}       Mountain View, CA 94043

	# State
	${state}      Set Variable      css=#inputState
	Input text    ${state}          California

    # City
	${city}   Set Variable    //input[@id='inputCity']
	Input text  ${city}       San Jose

	# Zip Code
	${address1}  Set Variable    css=#inputZip
	Input text  ${address1}      94088

	# Submit and check the message, which is hidden until the form is submitted
	Click button  css=#seleniumform button[type='submit']
	Wait Until Element Is Visible  css=.success-msg  timeout=20s
	Element Should Contain  css=.success-msg  Thanks for contacting us
