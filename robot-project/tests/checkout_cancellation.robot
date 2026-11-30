*** Settings ***
Resource         ../resources/common_keywords.robot
Test Setup       Open Swag Labs And Log In
Test Teardown    Capture Evidence And Close Browser
Test Timeout     45 seconds

*** Test Cases ***
TC-08 - Cancel From Checkout Information
    [Documentation]    Return to the cart with Backpack retained and no order confirmation.
    [Tags]    TC-08    checkout    cancellation    positive    medium
    Prepare Backpack Checkout
    Click    css=[data-test="cancel"]
    Get Text    css=[data-test="title"]    ==    Your Cart
    Cart Should Contain Only Backpack
    Order Confirmation Should Be Absent

TC-09 - Cancel From Checkout Overview
    [Documentation]    Return to Products, then verify retained Backpack and no order confirmation.
    [Tags]    TC-09    checkout    cancellation    positive    medium
    Prepare Backpack Checkout
    Continue With Valid Information
    Product Row Should Match    ${BACKPACK_NAME}    ${BACKPACK_PRICE}
    Click    css=[data-test="cancel"]
    Products Page Should Be Open
    Get Text    css=[data-test="shopping-cart-badge"]    ==    1
    Order Confirmation Should Be Absent
    Open Cart
    Cart Should Contain Only Backpack
    Order Confirmation Should Be Absent
