*** Settings ***
Resource         ../resources/common_keywords.robot
Test Setup       Open Swag Labs And Log In
Test Teardown    Close Browser

*** Test Cases ***
Checkout Rejects Missing Last Name
    [Documentation]    Verify that checkout requires a last name.
    [Tags]    checkout    negative

    Click    css=[data-test="add-to-cart-sauce-labs-backpack"]
    Click    css=.shopping_cart_link
    Click    css=[data-test="checkout"]

    Enter Checkout Information    ${CUSTOMER_FIRST_NAME}    ${EMPTY}    ${CUSTOMER_POSTAL_CODE}
    Click    css=[data-test="continue"]

    Get Text    css=[data-test="error"]    *=    Last Name is required
    Get Url    ==    ${BASE_URL}checkout-step-one.html

Checkout Rejects Missing Postal Code
    [Documentation]    Verify that checkout requires a postal code.
    [Tags]    checkout    negative

    Click    css=[data-test="add-to-cart-sauce-labs-backpack"]
    Click    css=.shopping_cart_link
    Click    css=[data-test="checkout"]

    Enter Checkout Information    ${CUSTOMER_FIRST_NAME}    ${CUSTOMER_LAST_NAME}    ${EMPTY}
    Click    css=[data-test="continue"]

    Get Text    css=[data-test="error"]    *=    Postal Code is required
    Get Url    ==    ${BASE_URL}checkout-step-one.html