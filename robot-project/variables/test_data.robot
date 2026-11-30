*** Variables ***
${BASE_URL}                https://www.saucedemo.com/
${USERNAME}                standard_user
${PASSWORD}                secret_sauce
${HEADLESS}                ${True}
&{VIEWPORT}                width=${1440}    height=${900}
${CUSTOMER_FIRST_NAME}     Test
${CUSTOMER_LAST_NAME}      Tester
${CUSTOMER_POSTAL_CODE}    02600
${BACKPACK_NAME}           Sauce Labs Backpack
${BACKPACK_PRICE}          $29.99
${BACKPACK_PRICE_CENTS}    ${2999}
${BIKE_LIGHT_NAME}         Sauce Labs Bike Light
${BIKE_LIGHT_PRICE}        $9.99
${BIKE_LIGHT_PRICE_CENTS}  ${999}
# Observed demo baseline from the plan; not a specification of a real tax rule.
${TAX_BASELINE_CENTS}      ${320}
