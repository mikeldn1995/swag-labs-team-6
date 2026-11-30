*** Settings ***
Resource         ../resources/common_keywords.robot
Test Setup       Open Swag Labs And Log In
Test Teardown    Capture Evidence And Close Browser
Test Timeout     45 seconds

*** Test Cases ***
TC-01 - Add Two Products To Cart
    [Documentation]    Check each planned product, price and quantity, and badge 2.
    [Tags]    TC-01    cart    positive    high
    Add Both Products
    Open Cart
    Both Product Rows Should Match
    Get Text    css=[data-test="shopping-cart-badge"]    ==    2

TC-02 - Remove Bike Light And Check Re-add Availability
    [Documentation]    Remove Bike Light, retain Backpack, and check Bike Light can be added again.
    [Tags]    TC-02    cart    positive    high
    Add Both Products
    Open Cart
    Both Product Rows Should Match
    Click    css=[data-test="remove-sauce-labs-bike-light"]
    Get Element Count    css=[data-test="inventory-item"]:has-text("${BIKE_LIGHT_NAME}")    ==    0
    Cart Should Contain Only Backpack
    Continue Shopping
    Wait For Elements State    css=[data-test="add-to-cart-sauce-labs-bike-light"]    visible
    Wait For Elements State    css=[data-test="add-to-cart-sauce-labs-bike-light"]    enabled
    Get Text    css=[data-test="add-to-cart-sauce-labs-bike-light"]    ==    Add to cart
    Get Text    css=[data-test="shopping-cart-badge"]    ==    1

TC-03 - Retain Backpack After Continue Shopping
    [Documentation]    Verify Backpack quantity 1, price and badge after navigating back and forth.
    [Tags]    TC-03    cart    positive    medium
    Add Backpack
    Open Cart
    Cart Should Contain Only Backpack
    Continue Shopping
    Get Text    css=[data-test="shopping-cart-badge"]    ==    1
    Open Cart
    Cart Should Contain Only Backpack
