*** Settings ***
Resource         ../resources/common_keywords.robot
Test Setup       Open Swag Labs And Log In
Test Teardown    Close Browser

*** Test Cases ***
Checkout Rejects Missing First Name
    [Documentation]    Verify that checkout requires a first name.
    [Tags]    checkout    negative

    Click    css=[data-test="add-to-cart-sauce-labs-backpack"]
    Click    css=.shopping_cart_link
    Click    css=[data-test="checkout"]

    Fill Text    css=[data-test="lastName"]    ${CUSTOMER_LAST_NAME}
    Fill Text    css=[data-test="postalCode"]    ${CUSTOMER_POSTAL_CODE}
    Click    css=[data-test="continue"]

    Get Text    css=[data-test="error"]    *=    First Name is required
    Get Url    ==    ${BASE_URL}checkout-step-one.html

Complete Checkout With Valid Information
    [Documentation]    Verify that a customer can finish an order.
    [Tags]    checkout    positive

    Click    css=[data-test="add-to-cart-sauce-labs-backpack"]
    Click    css=.shopping_cart_link
    Click    css=[data-test="checkout"]

    Enter Checkout Information    ${CUSTOMER_FIRST_NAME}    ${CUSTOMER_LAST_NAME}    ${CUSTOMER_POSTAL_CODE}
    Click    css=[data-test="continue"]

    Get Text    css=.title    ==    Checkout: Overview
    Get Element Count    css=.cart_item    ==    1
    Get Text    css=.cart_list    *=    Sauce Labs Backpack

    Click    css=[data-test="finish"]

    Get Text    css=.title    ==    Checkout: Complete!
    Get Text    css=.complete-header    ==    Thank you for your order!
    Get Element Count    css=.shopping_cart_badge    ==    0