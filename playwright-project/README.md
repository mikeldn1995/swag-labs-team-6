# Swag Labs Playwright tests

**Team 6: Michal Kowalczyk and Suman**

**Playwright scope owner: Michal Kowalczyk**

This project implements **TC-LP01–TC-LP09** from the approved Swag Labs test plan. It tests login, product information, sorting, menu navigation and logout against `https://www.saucedemo.com/`.

## Install and run

Use Node.js 22 or newer and npm. From the repository root:

```sh
cd playwright-project
npm ci
npx playwright install chromium
npm run typecheck
npm test
```

On Linux, use `npx playwright install --with-deps chromium` if browser system dependencies are missing.

Useful commands:

```sh
npm run test:list
npm run test:headed
npm run test:ui
npm run report
npm test -- --grep TC-LP07
```

`npm run report` opens the latest HTML report. No real account, API token or environment file is needed. The usernames and password in `test-data/swag-labs.ts` are public demo credentials shown on the Swag Labs login page. Do not put personal credentials in this public repository.

Dependencies are pinned in `package.json` and `package-lock.json`: Playwright Test 1.65.1, TypeScript 5.9.3 and Node type definitions 22.20.7. `npm ci` uses these exact locked dependencies.

## Test strategy

These are functional browser tests against the live public demo, with no mocked responses. They use Chromium at **1440 × 900**, one worker and no automatic retries. Each Playwright test starts in a new browser context, so cookies, local storage and cart state cannot leak from another test. Logout is checked by revisiting the protected inventory URL in the **same** context after logging out.

The suite includes positive and negative cases. It uses reusable page objects, separate test data, stable `data-test` identifiers and accessible role/placeholder locators. Playwright assertions wait for the required state; there are no fixed sleeps. Product transitions wait for the detail page to render as well as for its URL.

The tests compare product prices to the plan's independent constants. Sorting is checked against an independently sorted copy of the initial inventory, including every product name/price pair. Equal-price products may appear in either order. Image checks verify visibility and successful loading. Expected results are not changed just to make a test pass.

## Coverage

There are **nine logical plan cases and 12 independently isolated executions**. TC-LP02 has two credential variations and TC-LP03 has three missing-field variations. TC-LP07 checks all four sort modes as named steps within one execution.

| Plan ID | Automated checks | Executions |
| --- | --- | ---: |
| TC-LP01 | Standard login opens Products and visible cards, with no login error | 1 |
| TC-LP02 | Wrong password and unknown username are rejected; inventory stays unavailable | 2 |
| TC-LP03 | Both fields empty, username empty and password empty show the correct required-field error | 3 |
| TC-LP04 | Locked account is rejected with the locked-account error | 1 |
| TC-LP05 | Backpack ($29.99) and Bike Light ($9.99): names, prices, loaded images and each name link's matching details | 1 |
| TC-LP06 | Backpack details, add there, verify quantity/badge1 in cart, return to details and remove, verify empty cart | 1 |
| TC-LP07 | A–Z, Z–A, low–high and high–low sorting; full order and unchanged product/price membership | 1 |
| TC-LP08 | All Items from Backpack details; menu close without navigation; exactly one Backpack retained in cart | 1 |
| TC-LP09 | Logout and direct navigation to inventory in the same context require login again | 1 |

## Files

```text
pages/                Reusable login and shop interactions/assertions
test-data/            Public demo accounts, products, errors and sort options
tests/login.spec.ts   TC-LP01–TC-LP04 and TC-LP09
tests/products.spec.ts TC-LP05–TC-LP08
tests/fixtures.ts     Page objects and recorded environment for each execution
playwright.config.ts  Browser, viewport, timeouts, isolation and reporting
evidence/             Archived execution record and screenshots
```

## Results and defect handling

See [the recorded run](evidence/2026-11-30/REPORT.md) for actual results, environment, timings and evidence. New runs produce:

- `playwright-report/`: interactive HTML report with checks, named steps and attachments.
- `results/results.json`: machine-readable Playwright results.
- `test-results/`: one final screenshot per execution, plus traces for failures.

These generated working folders are ignored by Git. The dated `evidence/` folder preserves the submitted run separately, so a local rerun does not overwrite that record. Screenshots show the final state; the execution record and source assertions provide evidence of intermediate checks.

A failed test needs investigation before calling it an application defect. If the website or browser cannot be reached, record the case as **Blocked** in the evaluation and keep the original error. An assertion mismatch with a reproducible application problem is **Failed**. A fix to test code is recorded separately from an application bug.

For an application bug, record: defect ID, linked case, environment, preconditions/data, reproduction steps, expected and actual behaviour, screenshot or trace, severity (impact), priority (urgency) and current status. A Markdown defect record in this repository is sufficient for this project; the assignment does not mandate Bugzilla.

## Limits and review

This suite covers the standard and locked demo accounts in desktop Chromium. It does not establish results for Suman's nine cart/checkout cases, other browsers, mobile devices, performance, security, accessibility compliance or real payments. Passing these tests is not approval of the whole purchase flow.

The implementation and execution were prepared with AI assistance at Michal's request. Suman's cross-review and the joint framework comparison are **pending**; see the [team checklist](../README.md#before-final-submission).

## Sources

Accessed 30 November 2026:

- Team 6 approved **Swag Labs Test Plan**, sections on strategy, TC-LP01–TC-LP09, environment and reporting.
- [Canvas Playwright assignment](https://canvas.laurea.fi/courses/14637/assignments/292719): TypeScript tests, GitHub contributions, README/test strategy, variables/data, assertions, positive/negative tests and execution.
- [Swag Labs](https://www.saucedemo.com/): public test accounts and application controls.
- Playwright official documentation: [configuration](https://playwright.dev/docs/test-configuration), [reporters](https://playwright.dev/docs/test-reporters), [test options](https://playwright.dev/docs/test-use-options).
