*** Settings ***
Resource         ../resources/common_keywords.robot
Test Setup       Open Swag Labs And Log In
Test Teardown    Close Browser

*** Test Cases ***
Verify Two Product Checkout Totals
    [Documentation]    Verify product prices and the expected checkout amounts.
    [Tags]    checkout    totals    positive

    Click    css=[data-test="add-to-cart-sauce-labs-backpack"]
    Click    css=[data-test="add-to-cart-sauce-labs-bike-light"]
    Click    css=.shopping_cart_link
    Click    css=[data-test="checkout"]

    Enter Checkout Information    ${CUSTOMER_FIRST_NAME}    ${CUSTOMER_LAST_NAME}    ${CUSTOMER_POSTAL_CODE}
    Click    css=[data-test="continue"]

    Get Text    css=.title    ==    Checkout: Overview
    Get Element Count    css=.cart_item    ==    2

    Get Text    css=.cart_item:has-text("Sauce Labs Backpack") .inventory_item_price    ==    $29.99
    Get Text    css=.cart_item:has-text("Sauce Labs Bike Light") .inventory_item_price    ==    $9.99

    Get Text    css=.summary_subtotal_label    ==    Item total: $39.98
    Get Text    css=.summary_tax_label    ==    Tax: $3.20
    Get Text    css=.summary_total_label    ==    Total: $43.18