*** Settings ***
Resource         ../resources/common_keywords.robot
Test Setup       Open Swag Labs And Log In
Test Teardown    Close Browser

*** Test Cases ***
Add Two Products To Cart
    [Documentation]    Verify that two selected products appear in the cart.
    [Tags]    cart    positive

    Click    css=[data-test="add-to-cart-sauce-labs-backpack"]
    Click    css=[data-test="add-to-cart-sauce-labs-bike-light"]

    Get Text    css=.shopping_cart_badge    ==    2

    Click    css=.shopping_cart_link

    Get Text    css=.title    ==    Your Cart
    Get Element Count    css=.cart_item    ==    2
    Get Text    css=.cart_list    *=    Sauce Labs Backpack
    Get Text    css=.cart_list    *=    Sauce Labs Bike Light

Remove Products From Cart
    [Documentation]    Verify that removing products updates and empties the cart.
    [Tags]    cart    positive

    Click    css=[data-test="add-to-cart-sauce-labs-backpack"]
    Click    css=[data-test="add-to-cart-sauce-labs-bike-light"]
    Click    css=.shopping_cart_link

    Click    css=[data-test="remove-sauce-labs-backpack"]

    Get Element Count    css=.cart_item    ==    1
    Get Text    css=.shopping_cart_badge    ==    1
    Get Text    css=.cart_list    *=    Sauce Labs Bike Light
    Get Element Count    css=[data-test="remove-sauce-labs-backpack"]    ==    0

    Click    css=[data-test="remove-sauce-labs-bike-light"]

    Get Element Count    css=.cart_item    ==    0
    Get Element Count    css=.shopping_cart_badge    ==    0

Cart Retains Products After Continue Shopping
    [Documentation]    Verify that products remain after returning to Products.
    [Tags]    cart    positive

    Click    css=[data-test="add-to-cart-sauce-labs-backpack"]
    Click    css=[data-test="add-to-cart-sauce-labs-bike-light"]
    Click    css=.shopping_cart_link

    Click    css=[data-test="continue-shopping"]

    Get Text    css=.title    ==    Products
    Get Text    css=.shopping_cart_badge    ==    2

    Click    css=.shopping_cart_link

    Get Text    css=.title    ==    Your Cart
    Get Element Count    css=.cart_item    ==    2
    Get Text    css=.cart_list    *=    Sauce Labs Backpack
    Get Text    css=.cart_list    *=    Sauce Labs Bike Light