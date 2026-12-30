*** Settings ***

Resource  ../Resources/Common.robot

Test Setup  Common.Open test browser
Test Teardown  Common.Close test browser
 
*** Variables ***

*** Test Cases ***

Example of connecting to Lambdatest via Robot Framework 
	[Timeout]   ${TIMEOUT}
	Wait Until Page Contains Element  name:li1  timeout=30s
	Page should contain element  name:li2

	# The page is server-rendered: wait until React has hydrated, or typed text is lost
	Wait For Condition  return Object.keys(document.getElementById('sampletodotext')).some(k => k.startsWith('__reactProps'))  timeout=30s

	Click element  name:li1	
	Click element  name:li2	
		
	Input text  id:sampletodotext  Yey Let's add it to list
	Click button  id:addbutton
	# The new item fades in from opacity 0, and Get Text returns empty until it is visible
	Wait Until Element Contains    xpath=//input[@name='li6']/following-sibling::span    Yey Let's add it to list    timeout=10s
	${response}    Get Text    xpath=//input[@name='li6']/following-sibling::span
	Should Be Equal As Strings    ${response}    Yey Let's add it to list