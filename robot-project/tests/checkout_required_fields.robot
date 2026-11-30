*** Settings ***
Resource         ../resources/common_keywords.robot
Test Setup       Open Swag Labs And Log In
Test Teardown    Capture Evidence And Close Browser
Test Timeout     45 seconds

*** Test Cases ***
TC-04A - Reject All Checkout Fields Empty
    [Tags]    TC-04    negative    checkout    high
    Prepare Backpack Checkout
    Enter Checkout Information    ${EMPTY}    ${EMPTY}    ${EMPTY}
    Click    css=[data-test="continue"]
    Required Field Error Should Be Shown    Error: First Name is required

TC-04B - Reject Missing First Name
    [Tags]    TC-04    negative    checkout    high
    Prepare Backpack Checkout
    Enter Checkout Information    ${EMPTY}    ${CUSTOMER_LAST_NAME}    ${CUSTOMER_POSTAL_CODE}
    Click    css=[data-test="continue"]
    Required Field Error Should Be Shown    Error: First Name is required

TC-04C - Reject Missing Last Name
    [Tags]    TC-04    negative    checkout    high
    Prepare Backpack Checkout
    Enter Checkout Information    ${CUSTOMER_FIRST_NAME}    ${EMPTY}    ${CUSTOMER_POSTAL_CODE}
    Click    css=[data-test="continue"]
    Required Field Error Should Be Shown    Error: Last Name is required

TC-04D - Reject Missing Postal Code
    [Tags]    TC-04    negative    checkout    high
    Prepare Backpack Checkout
    Enter Checkout Information    ${CUSTOMER_FIRST_NAME}    ${CUSTOMER_LAST_NAME}    ${EMPTY}
    Click    css=[data-test="continue"]
    Required Field Error Should Be Shown    Error: Postal Code is required
