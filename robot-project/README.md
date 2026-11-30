# Swag Labs Robot Framework tests

**Team 6:** Suman Balampaki Magar and Michal Kowalczyk.

Suman implemented the original cart and checkout suite. Michal reviewed it, completed the missing checks against the approved plan, and added the shared comparison journey. Suman's review of the Playwright work is still pending; this README does not record joint approval.

The tests run against the public [Swag Labs demo](https://www.saucedemo.com/). See the [joint project report](../PROJECT-REPORT.md) for the combined results, review record and framework comparison.

## Test strategy

The suite uses Robot Framework, Browser library and Chromium. Each execution starts a new browser and context, signs in as `standard_user`, checks that the cart is empty, and returns to Products. The viewport is **1440 × 900**. Tests run headless by default, with a 45-second test timeout and no automatic retry.

Reusable keywords cover login, cart preparation, product checks, checkout information, amounts and order completion. The tests use `data-test` selectors, separate test data, and assertions that wait for the expected state. Positive tests cover shopping actions; negative tests check all four planned missing-field variations. Each variation runs independently.

Customer data is **Test / Tester / 02600**. The public demo credentials are in `variables/test_data.robot`; no personal account is needed. Backpack costs **$29.99** and Bike Light **$9.99**. The expected subtotal and total are calculated independently in cents and checked to two decimal places. Tax **$3.20** is an observed demo baseline, not a published tax specification; the resulting total is **$43.18**. A future mismatch needs investigation before it is classified as an application defect.

## Coverage

There are **13 executions**: **12 for the nine planned cases**, because TC-04 has four variations, plus **CMP-01**, the shared comparison journey. The final recorded run passed **13/13**.

| Plan case | File | Main checks | Executions |
| --- | --- | --- | ---: |
| TC-01 | `tests/cart.robot` | Two products, badge 2, each product once at quantity 1 and the correct price | 1 |
| TC-02 | `tests/cart.robot` | Remove Bike Light, retain Backpack at quantity 1/$29.99, badge 1, Bike Light available to add again | 1 |
| TC-03 | `tests/cart.robot` | Backpack quantity, price and badge retained after Continue Shopping and return to cart | 1 |
| TC-04A–D | `tests/checkout_required_fields.robot` | All fields empty; first name empty; last name empty; postal code empty; correct error and no progression | 4 |
| TC-05 | `tests/checkout.robot` | Valid information opens overview without an error; both products have correct quantity and price | 1 |
| TC-06 | `tests/checkout_totals.robot` | Product prices, independently calculated subtotal and total, and observed tax baseline | 1 |
| TC-07 | `tests/checkout.robot` | Two-product order confirmation, Back Home, then opening the cart proves it is empty with no badge | 1 |
| TC-08 | `tests/checkout_cancellation.robot` | Cancel information returns to cart; Backpack quantity/price/badge retained; no confirmation | 1 |
| TC-09 | `tests/checkout_cancellation.robot` | Cancel overview returns to Products; cart contents and badge retained; no confirmation | 1 |
| CMP-01 | `tests/comparison.robot` | Full two-product purchase with the same data and assertions as Playwright CMP-01 | 1 |

CMP-01 checks login and an empty cart, adding both products, badge and cart contents, valid customer details, overview contents and amounts, confirmation, Back Home and an empty cart. It is additional comparison evidence, not a tenth planned Robot case.

## Install

Use **Python 3.11 or newer**. Suman's original run used Python **3.13.5 on Windows**; the independent review run used Python **3.12.14 on macOS**.

`requirements.txt` pins the packages, including Robot Framework **7.5.1**, Browser **21.0.0** and BrowserBatteries **21.0.0**. BrowserBatteries includes Node.js, so this setup does not require a separate Node installation.

Run these commands from `robot-project/`.

### Windows PowerShell

```powershell
py --version
py -m venv .venv
.\.venv\Scripts\python.exe -m pip install -r requirements.txt
.\.venv\Scripts\python.exe -m Browser.entry install chromium
```

### macOS / Linux

```sh
python3 --version
python3 -m venv .venv
.venv/bin/python -m pip install -r requirements.txt
.venv/bin/python -m Browser.entry install chromium
```

The reported Python version must be at least 3.11. On Linux, if browser system libraries are missing, use `.venv/bin/python -m Browser.entry install --with-deps chromium`.

## Run

The output folder `results/latest/` keeps new runs separate from Suman's original committed results.

Windows:

```powershell
.\.venv\Scripts\python.exe -m robot --outputdir results/latest tests
```

macOS / Linux:

```sh
.venv/bin/python -m robot --outputdir results/latest tests
```

To show the browser, add `--variable HEADLESS:False` before `tests`. To run only the shared comparison, add `--include comparison`. To run all four missing-field variations, add `--include TC-04`.

For example, on macOS / Linux:

```sh
.venv/bin/python -m robot --outputdir results/latest --include comparison tests
```

An individual test run overwrites `results/latest/`, just as a complete suite run does. Use a different output folder if you need to keep several runs, and use the archived complete-suite evidence for the submitted results.

## Results and evidence

- [Reviewed run report](evidence/2026-11-30-reviewed/REPORT.md): results and evaluation for the completed suite.
- [Reviewed HTML summary](evidence/2026-11-30-reviewed/report.html), [detailed log](evidence/2026-11-30-reviewed/log.html) and [XML results](evidence/2026-11-30-reviewed/output.xml): archived final execution evidence.
- [Independent baseline run](evidence/2026-11-30-peer-baseline/): the unchanged original suite rerun during Michal's review.
- `results/report.html`, `results/log.html` and `results/output.xml`: Suman's original saved run.
- `results/latest/`: replaceable local output from the commands above; ignored by Git.

Every test logs its browser user agent and viewport check. Teardown captures a final screenshot before closing the browser, including for failures when a page is available. Screenshots and intermediate keyword results are linked in `log.html`; open the report with its companion files intact. A failed screenshot capture is recorded as a warning and does not hide the original test result.

Open a new local summary in Windows with:

```powershell
Start-Process .\results\latest\report.html
```

On macOS, use `open results/latest/report.html`; on Linux, open that file in a browser.

## Project files

- `tests/`: cases and the shared comparison journey.
- `resources/common_keywords.robot`: reusable actions and assertions.
- `variables/test_data.robot`: demo accounts, customer data, prices, viewport and headless setting.
- `requirements.txt`: pinned Python dependencies.
- `evidence/`: archived baseline and reviewed runs.

## Limits

The results cover the standard demo account in desktop Chromium. They do not establish results for other browsers/accounts, mobile devices, performance, security, accessibility compliance or real payments. The tests also depend on the public demo being available. Changes to the application or baseline data should be reviewed before expected values are updated.
