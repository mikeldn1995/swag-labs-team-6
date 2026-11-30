*** Settings ***
Resource         ../resources/common_keywords.robot
Test Setup       Open Swag Labs And Log In
Test Teardown    Close Browser

*** Test Cases ***
Cancel From Checkout Information
    [Documentation]    Verify that cancelling returns to the cart and retains the product.
    [Tags]    checkout    cancellation    positive

    Click    css=[data-test="add-to-cart-sauce-labs-backpack"]
    Click    css=.shopping_cart_link
    Click    css=[data-test="checkout"]

    Get Text    css=.title    ==    Checkout: Your Information
    Click    css=[data-test="cancel"]

    Get Url    ==    ${BASE_URL}cart.html
    Get Text    css=.title    ==    Your Cart
    Get Element Count    css=.cart_item    ==    1
    Get Text    css=.cart_list    *=    Sauce Labs Backpack
    Get Text    css=.cart_quantity    ==    1
    Get Text    css=.inventory_item_price    ==    $29.99

Cancel From Checkout Overview
    [Documentation]    Verify that cancelling returns to Products and retains the product.
    [Tags]    checkout    cancellation    positive

    Click    css=[data-test="add-to-cart-sauce-labs-backpack"]
    Click    css=.shopping_cart_link
    Click    css=[data-test="checkout"]

    Enter Checkout Information    ${CUSTOMER_FIRST_NAME}    ${CUSTOMER_LAST_NAME}    ${CUSTOMER_POSTAL_CODE}
    Click    css=[data-test="continue"]

    Get Text    css=.title    ==    Checkout: Overview
    Click    css=[data-test="cancel"]

    Get Url    ==    ${BASE_URL}inventory.html
    Get Text    css=.title    ==    Products
    Get Text    css=.shopping_cart_badge    ==    1

    Click    css=.shopping_cart_link

    Get Element Count    css=.cart_item    ==    1
    Get Text    css=.cart_list    *=    Sauce Labs Backpack
    Get Text    css=.cart_quantity    ==    1
    Get Text    css=.inventory_item_price    ==    $29.99