*** Settings ***
Resource         ../resources/common_keywords.robot
Test Setup       Open Swag Labs And Log In
Test Teardown    Capture Evidence And Close Browser
Test Timeout     45 seconds

*** Test Cases ***
TC-06 - Verify Two Product Checkout Amounts
    [Documentation]    Compare prices, independently calculated subtotal and total, and the demo tax baseline.
    [Tags]    TC-06    checkout    totals    positive    high
    Prepare Two Product Checkout
    Continue With Valid Information
    Two Product Amounts Should Match
