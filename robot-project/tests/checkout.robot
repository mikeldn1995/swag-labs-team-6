*** Settings ***
Resource         ../resources/common_keywords.robot
Test Setup       Open Swag Labs And Log In
Test Teardown    Capture Evidence And Close Browser
Test Timeout     45 seconds

*** Test Cases ***
TC-05 - Continue With Valid Checkout Information
    [Documentation]    Two products reach overview with correct quantity/price and no required-field error.
    [Tags]    TC-05    checkout    positive    high
    Prepare Two Product Checkout
    Continue With Valid Information
    Both Product Rows Should Match

TC-07 - Complete Two Product Order And Empty Cart
    [Documentation]    Confirm the order, return home, and open the cart to prove it is empty.
    [Tags]    TC-07    checkout    positive    high
    Prepare Two Product Checkout
    Continue With Valid Information
    Both Product Rows Should Match
    Finish Order And Verify Empty Cart
