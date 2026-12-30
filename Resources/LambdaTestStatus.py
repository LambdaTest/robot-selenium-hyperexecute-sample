import os
from robot.libraries.BuiltIn import BuiltIn

def report_lambdatest_status(name, status):
    selenium = BuiltIn().get_library_instance('SeleniumLibrary')

    # Mark test status pass/failed
    lambda_status = "passed"  if status=="PASS" else "failed"
    lambda_status_script = 'lambda-status={}'.format(lambda_status)
    selenium.execute_javascript(lambda_status_script)
    # Update test name
    lambda_status_script = 'lambda-name={}'.format(name)
    selenium.execute_javascript(lambda_status_script)

def lambdatest_options(browser, version, platform, visual, network, console):
    from selenium import webdriver

    classes = {
        "chrome": webdriver.ChromeOptions,
        "firefox": webdriver.FirefoxOptions,
        "edge": webdriver.EdgeOptions,
    }
    cls = classes.get(browser.lower())
    if cls is None:
        raise ValueError(f"Unsupported browserName '{browser}', expected one of {list(classes)}")
    options = cls()
    options.browser_version = version
    options.platform_name = platform
    options.set_capability("LT:Options", {
        "build": "RobotFramework HyperExecute Sample",
        "name": "RobotFramework LambdaTest",
        "visual": visual == "true",
        "network": network == "true",
        "console": console == "true",
    })
    return options
