*** Settings ***
Library     Browser    timeout=10s
Resource    ../variables/test_data.robot

*** Keywords ***
Open Swag Labs And Log In
    New Browser    chromium    headless=${HEADLESS}
    New Context    viewport=${VIEWPORT}
    New Page    ${BASE_URL}
    ${user_agent}=    Evaluate JavaScript    ${None}    () => navigator.userAgent
    Log    Browser user agent: ${user_agent}
    Get Viewport Size    ALL    ==    ${VIEWPORT}
    Fill Text    css=[data-test="username"]    ${USERNAME}
    Fill Text    css=[data-test="password"]    ${PASSWORD}
    Click    css=[data-test="login-button"]
    Products Page Should Be Open
    Get Element Count    css=[data-test="shopping-cart-badge"]    ==    0
    Open Cart
    Cart Should Be Empty
    Continue Shopping

Capture Evidence And Close Browser
    # Preserve the original test failure if setup or screenshot capture failed.
    TRY
        ${status}    ${detail}=    Run Keyword And Ignore Error
        ...    Take Screenshot    filename=${TEST NAME}-{index}
        IF    $status == 'FAIL'
            Log    Screenshot unavailable: ${detail}    WARN
        END
    FINALLY
        Run Keyword And Ignore Error    Close Browser
    END

Products Page Should Be Open
    Get Url    ==    ${BASE_URL}inventory.html
    Get Text    css=[data-test="title"]    ==    Products
    Wait For Elements State    css=[data-test="inventory-list"]    visible

Add Backpack
    Click    css=[data-test="add-to-cart-sauce-labs-backpack"]
    Get Text    css=[data-test="shopping-cart-badge"]    ==    1

Add Both Products
    Add Backpack
    Click    css=[data-test="add-to-cart-sauce-labs-bike-light"]
    Get Text    css=[data-test="shopping-cart-badge"]    ==    2

Open Cart
    Click    css=[data-test="shopping-cart-link"]
    Get Url    ==    ${BASE_URL}cart.html
    Get Text    css=[data-test="title"]    ==    Your Cart

Continue Shopping
    Click    css=[data-test="continue-shopping"]
    Products Page Should Be Open

Product Row Should Match
    [Arguments]    ${product_name}    ${price}
    ${row}=    Set Variable    css=[data-test="inventory-item"]:has-text("${product_name}")
    Get Element Count    ${row}    ==    1
    Wait For Elements State    ${row} [data-test="inventory-item-name"]    visible
    Get Text    ${row} [data-test="inventory-item-name"]    ==    ${product_name}
    Wait For Elements State    ${row} [data-test="inventory-item-price"]    visible
    Get Text    ${row} [data-test="inventory-item-price"]    ==    ${price}
    Wait For Elements State    ${row} [data-test="item-quantity"]    visible
    Get Text    ${row} [data-test="item-quantity"]    ==    1

Both Product Rows Should Match
    Get Element Count    css=[data-test="inventory-item"]    ==    2
    Product Row Should Match    ${BACKPACK_NAME}    ${BACKPACK_PRICE}
    Product Row Should Match    ${BIKE_LIGHT_NAME}    ${BIKE_LIGHT_PRICE}

Cart Should Contain Only Backpack
    Get Url    ==    ${BASE_URL}cart.html
    Get Element Count    css=[data-test="inventory-item"]    ==    1
    Product Row Should Match    ${BACKPACK_NAME}    ${BACKPACK_PRICE}
    Get Text    css=[data-test="shopping-cart-badge"]    ==    1

Cart Should Be Empty
    Get Url    ==    ${BASE_URL}cart.html
    Get Text    css=[data-test="title"]    ==    Your Cart
    Get Element Count    css=[data-test="inventory-item"]    ==    0
    Get Element Count    css=[data-test="shopping-cart-badge"]    ==    0

Open Checkout Information
    Click    css=[data-test="checkout"]
    Checkout Information Should Be Open

Checkout Information Should Be Open
    Get Url    ==    ${BASE_URL}checkout-step-one.html
    Get Text    css=[data-test="title"]    ==    Checkout: Your Information

Prepare Backpack Checkout
    Add Backpack
    Open Cart
    Cart Should Contain Only Backpack
    Open Checkout Information

Prepare Two Product Checkout
    Add Both Products
    Open Cart
    Both Product Rows Should Match
    Get Text    css=[data-test="shopping-cart-badge"]    ==    2
    Open Checkout Information

Enter Checkout Information
    [Arguments]    ${first_name}    ${last_name}    ${postal_code}
    Fill Text    css=[data-test="firstName"]    ${first_name}
    Fill Text    css=[data-test="lastName"]    ${last_name}
    Fill Text    css=[data-test="postalCode"]    ${postal_code}

Continue With Valid Information
    Enter Checkout Information    ${CUSTOMER_FIRST_NAME}    ${CUSTOMER_LAST_NAME}    ${CUSTOMER_POSTAL_CODE}
    Click    css=[data-test="continue"]
    Checkout Overview Should Be Open
    Get Element Count    css=[data-test="error"]    ==    0

Checkout Overview Should Be Open
    Get Url    ==    ${BASE_URL}checkout-step-two.html
    Get Text    css=[data-test="title"]    ==    Checkout: Overview

Required Field Error Should Be Shown
    [Arguments]    ${message}
    Get Text    css=[data-test="error"]    ==    ${message}
    Checkout Information Should Be Open
    Get Element Count    css=[data-test="finish"]    ==    0

Amount Label Should Equal Cents
    [Arguments]    ${selector}    ${label}    ${expected_cents}
    ${text}=    Get Text    ${selector}
    ${amount}=    Evaluate    $text.rsplit('$', 1)[-1]
    ${actual_cents}=    Evaluate    decimal.Decimal($amount) * 100    modules=decimal
    Should Be Equal As Numbers    ${actual_cents}    ${expected_cents}
    ${formatted}=    Evaluate    format(decimal.Decimal($expected_cents) / 100, '.2f')    modules=decimal
    Should Be Equal    ${text}    ${label} $${formatted}

Two Product Amounts Should Match
    Both Product Rows Should Match
    # Calculate expected amounts independently from test-data prices, in cents.
    ${expected_subtotal}=    Evaluate    $BACKPACK_PRICE_CENTS + $BIKE_LIGHT_PRICE_CENTS
    ${expected_total}=    Evaluate    $expected_subtotal + $TAX_BASELINE_CENTS
    Amount Label Should Equal Cents    css=[data-test="subtotal-label"]    Item total:    ${expected_subtotal}
    Amount Label Should Equal Cents    css=[data-test="tax-label"]    Tax:    ${TAX_BASELINE_CENTS}
    Amount Label Should Equal Cents    css=[data-test="total-label"]    Total:    ${expected_total}

Finish Order And Verify Empty Cart
    Click    css=[data-test="finish"]
    Get Url    ==    ${BASE_URL}checkout-complete.html
    Get Text    css=[data-test="title"]    ==    Checkout: Complete!
    Get Text    css=[data-test="complete-header"]    ==    Thank you for your order!
    Get Element Count    css=[data-test="shopping-cart-badge"]    ==    0
    Click    css=[data-test="back-to-products"]
    Products Page Should Be Open
    Open Cart
    Cart Should Be Empty

Order Confirmation Should Be Absent
    Get Element Count    css=[data-test="complete-header"]    ==    0
