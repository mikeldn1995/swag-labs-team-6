# Manual walkthrough and exploratory review

**Team 6 — Michal Kowalczyk**  
**Session EXP-01: 30 November 2026, 13:26–13:30 UTC**

## Purpose and environment

The approved plan includes a short walkthrough and exploration of unclear messages and unexpected behaviour. This session checked login error recovery, cart persistence and checkout validation through the visible [Swag Labs](https://www.saucedemo.com/) interface.

This was a **later walkthrough, after the automated runs**. It does not establish that the planned pre-automation walkthrough took place. This records a difference from the planned sequence.

- Environment: macOS 27.0.1, desktop in-app browser, measured page viewport **1280 × 720**. The exact browser engine/version was not exposed by the browser controls, so it is not claimed here.
- Account: the published `standard_user` demo account and password shown on the login page.
- Data: Backpack $29.99; Bike Light $9.99; synthetic customer Test / Tester / 02600. One exploration used exactly three ordinary spaces in each customer field.
- State: this was one interactive session in an existing browser profile. A retained Backpack was removed through the interface after login, and the empty cart was checked before the checkout exploration. Subsequent states are recorded below. It was not a set of fresh-context automated cases.
- Evidence: the visible page addresses, messages, amounts and DOM field values recorded below. No screenshots were saved for this session. The separate automated evidence remains unchanged.

## Walkthrough observations

| Check | Actions and actual result | Evaluation |
| --- | --- | --- |
| Login error recovery | Submitted both login fields empty. The page showed `Epic sadface: Username is required`. Dismiss error removed the message. Entering the published valid credentials then opened Products. | The message identified the missing field and recovery worked. Supports TC-LP01/TC-LP03; not another isolated execution of those cases. |
| Empty-cart checkout | Verified an empty cart, selected Checkout, entered Test / Tester / 02600 and continued. Overview contained no products, item total $0, tax $0.00 and total $0.00. Finish opened the confirmation page. | Unexpected validation behaviour; recorded as OBS-01 below. |
| Cart persistence | After Back Home, added Backpack and Bike Light. Cart showed each once at quantity 1, prices $29.99/$9.99 and badge 2. Reloading the cart page retained these values. | No lost or duplicated product was observed. Refresh extends the scripted navigation checks. |
| Whitespace-only details | With both products in the cart, entered three spaces into First Name, Last Name and Zip/Postal Code. Reading the rendered inputs confirmed length 3 in each. Continue opened Overview without a validation error. Cancel returned to Products and retained both products in the cart. | Unexpected validation behaviour; recorded as OBS-02 below. The whitespace order was not finished. |
| Checkout error recovery | Reopened checkout, submitted empty fields and saw `Error: First Name is required`. Entered Test / Tester / 02600 without dismissing the error and selected Continue. Overview opened without an error. | The missing-field message was understandable and correction allowed progress. |
| Valid purchase and cleanup | Overview showed both products at quantity 1, subtotal $39.98, tax $3.20 and total $43.18. Finish showed `Thank you for your order!`. Back Home returned to Products; opening the cart showed no product rows and a cart control labelled `Cart, empty`. Logged out and verified the login page. | The normal purchase journey worked and the amounts matched the recorded demo baseline. This observation does not establish a general tax rule. |

## OBS-01 — An empty basket can be completed as an order

**Status:** Needs requirements review; potential validation issue, not a confirmed failure of an existing planned case.  
**Related scope:** cart and checkout, especially TC-07; outside its specified two-product data.  
**Provisional severity:** Medium — an order can contain no products.  
**Suggested priority:** Normal — review the intended rule; the valid purchase journey still works.

Reproduction:

1. Sign in as `standard_user` and remove all cart items.
2. Open `/cart.html` and check that no product rows or badge count remain.
3. Select Checkout, enter Test / Tester / 02600, and Continue.
4. Observe `/checkout-step-two.html` with no products and a $0.00 total.
5. Select Finish.

**Actual:** `/checkout-complete.html` displays `Thank you for your order!` and the dispatch message even though no products were ordered.

**Expected rule to confirm:** checkout should require at least one product, or explain why it cannot proceed. The approved plan does not specify empty-basket checkout, so this is a proposed rule for review, not an invented acceptance criterion. If this behaviour is intentional in the training demo, record it as an accepted limitation.

## OBS-02 — Spaces pass the required customer fields

**Status:** Needs requirements review; potential validation issue, not a confirmed failure of TC-04.  
**Related scope:** TC-04 checks truly empty strings; this is a separate whitespace variation.  
**Provisional severity:** Medium — checkout can progress with no meaningful customer details.  
**Suggested priority:** Normal — confirm whitespace handling before requesting a change.

Reproduction:

1. Sign in as `standard_user`, add Backpack and Bike Light, and open checkout.
2. Enter exactly three spaces (`"   "`) in each of First Name, Last Name and Zip/Postal Code.
3. Select Continue.

**Actual:** all three rendered input values had length 3, and `/checkout-step-two.html` opened without an error. It showed both products and totals $39.98 / $3.20 / $43.18. The order was cancelled at this point.

**Expected rule to confirm:** trim whitespace and reject a required field if nothing remains. The plan defines missing values but does not explicitly define whitespace handling. If this is deliberately simplified demo behaviour, record the limitation instead of changing the existing tests to manufacture a failure.

## Outcome and limitations

Both observations remain open because the expected behaviour for those inputs is not defined in the plan. No application fix or retest is claimed. If a fix becomes available, the affected exploration and related cart/checkout regression cases should be repeated. The [project report](PROJECT-REPORT.md#review-changes-and-contributions) records the review status and the pricing assumption.

The automated runs still contain **26 passed executions**. These observations do not change their actual results or prove that the rest of the application is defect-free. See the [project report](PROJECT-REPORT.md) for the complete scope and evidence.
