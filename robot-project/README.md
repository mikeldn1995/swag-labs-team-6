# Swag Labs Robot Framework Testing Project

## Group information

Group: Team 6

Members:
- Suman Balampaki Magar
- Michal Kowalczyk

This README describes the cart and checkout automation implemented by Suman. The group should combine this information with the other member's contribution in the shared repository.

## Objective

Convert selected cases from our Swag Labs test plan into working Robot Framework tests. The tests perform shopping actions and check whether the application produces the expected results.

Application: https://www.saucedemo.com/

## Test strategy

The tests use Robot Framework with Browser library and Chromium.

Each test starts with a new browser context and logs in as standard_user. This keeps the tests independent and prevents cart contents from carrying over between tests. The browser closes after each test.

Positive tests check valid shopping actions. Negative tests check that missing customer information produces an error and prevents checkout from continuing.

Assertions check page titles, URLs, product names, item counts, prices, error messages and order confirmation.

## Test coverage

The cart and checkout cases cover:

- Adding two products and checking the cart badge and contents.
- Removing products and checking the remaining or empty cart.
- Keeping products after using Continue Shopping.
- Required checkout fields.
- Completing an order with valid customer information.
- Cancelling from the information and overview pages.
- Checking product prices and checkout totals.

The totals test uses the expected amounts recorded during manual testing: item total $39.98, displayed tax $3.20 and final total $43.18.

## Project organisation

- tests/: automated test cases.
- resources/common_keywords.robot: reusable login and customer-information keywords.
- variables/test_data.robot: application URL, demo credentials and customer test data.
- results/: generated execution reports and logs.
- requirements.txt: Python packages and their versions.

## Installation

These instructions use Windows PowerShell. Python 3.13.5 was used during development.

Open PowerShell in the project folder and run:

```powershell
py -m venv .venv
.\.venv\Scripts\python.exe -m pip install --upgrade pip
.\.venv\Scripts\python.exe -m pip install -r requirements.txt
.\.venv\Scripts\python.exe -m Browser.entry install
```

## Running the tests

Run the complete suite:

```powershell
.\.venv\Scripts\python.exe -m robot --outputdir results tests
```

Run only the cart tests:

```powershell
.\.venv\Scripts\python.exe -m robot --outputdir results tests\cart.robot
```

## Reviewing results

Robot Framework generates:

- results/report.html: execution summary and pass/fail results.
- results/log.html: detailed test steps and failure information.
- results/output.xml: machine-readable execution results.

Open the summary report with:

```powershell
Start-Process .\results\report.html
```

Each execution updates these files. Use the latest complete suite run when reporting the final results.

## Evaluation and limitations

Reusable keywords reduce repeated code, and the separate data file makes customer details easier to change.

The tests depend on the availability of Swag Labs and an internet connection. Changes to page elements or product prices may require updates to the tests.

The current execution uses Chromium and the standard_user demo account. Other browsers and user accounts need separate testing.