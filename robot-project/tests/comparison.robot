*** Settings ***
Resource         ../resources/common_keywords.robot
Test Setup       Open Swag Labs And Log In
Test Teardown    Capture Evidence And Close Browser
Test Timeout     45 seconds

*** Test Cases ***
CMP-01 - Shared Two Product Purchase Journey
    [Documentation]    Same data, actions and assertions as the Playwright CMP-01 comparison test.
    [Tags]    CMP-01    comparison    checkout    positive
    Prepare Two Product Checkout
    Continue With Valid Information
    Two Product Amounts Should Match
    Finish Order And Verify Empty Cart
