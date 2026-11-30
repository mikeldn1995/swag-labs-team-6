*** Settings ***
Library     Browser
Resource    ../variables/test_data.robot

*** Keywords ***
Open Swag Labs And Log In
    New Browser    chromium    headless=False
    New Context
    New Page    ${BASE_URL}
    Fill Text    css=[data-test="username"]    ${USERNAME}
    Fill Text    css=[data-test="password"]    ${PASSWORD}
    Click    css=[data-test="login-button"]
    Get Text    css=.title    ==    Products

Enter Checkout Information
    [Arguments]    ${first_name}    ${last_name}    ${postal_code}
    Fill Text    css=[data-test="firstName"]    ${first_name}
    Fill Text    css=[data-test="lastName"]    ${last_name}
    Fill Text    css=[data-test="postalCode"]    ${postal_code}