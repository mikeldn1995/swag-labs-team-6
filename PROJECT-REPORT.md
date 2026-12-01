# Swag Labs — Team 6 project report

**Michal Kowalczyk and Suman Balampaki Magar**

Fundamentals of Functional Testing

Test runs: **30 November 2026** · Documentation updated: **1 December 2026**

## Result

The final automated runs passed the implemented checks for all **18 planned cases**. Playwright passed **13 executions** and Robot Framework passed **13 executions**, giving **26 passed executions in total**. Neither final suite had failed or skipped tests; Playwright also reported no flaky tests. Both projects have been submitted in Canvas.

Each suite contains 12 executions for its nine planned cases because some cases have several input variations. Each also includes **CMP-01**, the same additional shopping journey implemented in both tools. CMP-01 is a comparison case, not a nineteenth case from the original plan.

These results cover the public [Swag Labs demo](https://www.saucedemo.com/) in desktop Chromium. They do not mean that every feature or environment has been tested.

## Coverage against the plan

### Michal's Playwright cases

| Case | Checks covered | Execution result |
| --- | --- | --- |
| TC-LP01 | Valid standard login opens Products without a login error | Passed |
| TC-LP02 | Wrong password and unknown username are rejected | Passed — 2 variations |
| TC-LP03 | Both fields empty, username empty and password empty show the correct error | Passed — 3 variations |
| TC-LP04 | Locked account is rejected | Passed |
| TC-LP05 | Backpack and Bike Light names, prices, loaded images and matching detail links | Passed |
| TC-LP06 | Backpack details, add/remove on the detail page, and resulting cart state | Passed |
| TC-LP07 | All four sort orders and unchanged product/price membership | Passed |
| TC-LP08 | All Items, closing the menu without navigation, and retained Backpack | Passed |
| TC-LP09 | Logout and blocked direct inventory access in the same context | Passed |

### Suman's Robot Framework cases

| Case | Checks covered | Execution result |
| --- | --- | --- |
| TC-01 | Both products appear once with quantity 1, correct prices and badge 2 | Passed |
| TC-02 | Remove Bike Light, retain Backpack, and check Bike Light can be added again | Passed |
| TC-03 | Backpack quantity, price and badge remain correct after Continue Shopping | Passed |
| TC-04 | All fields empty, missing first name, missing last name and missing postal code | Passed — 4 variations |
| TC-05 | Valid information opens overview with both correct product rows and no error | Passed |
| TC-06 | Product prices, calculated subtotal, recorded tax baseline and calculated total | Passed against the recorded demo baseline |
| TC-07 | Two-product order confirmation, Back Home and an explicitly empty cart | Passed |
| TC-08 | Cancel from information returns to the cart with Backpack retained | Passed |
| TC-09 | Cancel from overview returns to Products with Backpack retained | Passed |

## Shared comparison journey

Both CMP-01 tests use `standard_user`, a fresh browser context and an initially empty cart. They add **Sauce Labs Backpack ($29.99)** and **Sauce Labs Bike Light ($9.99)**, then check each name, visible price, quantity 1 and cart count. Checkout uses the synthetic details **Test / Tester / 02600**.

The tests check the overview, **$39.98 subtotal**, **$3.20 tax** and **$43.18 total**, finish the order, check the confirmation, select Back Home and open the cart to prove it is empty. Both implementations passed this journey.

Expected subtotal and total are calculated from test data rather than copied from the application's displayed totals. The $3.20 tax is the provisional demo baseline recorded in the plan and observed again during the walkthrough. Matching it confirms this basket's observed behaviour, not a general tax rule. A different value would need investigation before being reported as a defect.

## Comparison of the tools

| Area | Playwright with TypeScript | Robot Framework with Browser |
| --- | --- | --- |
| Setup | Uses Node.js, npm, a locked package file and a Playwright browser installation | Uses Python, pinned requirements and Browser's browser dependencies; setup includes both Python and browser tooling |
| Readability | Test steps and page objects show the workflow, but understanding the implementation needs TypeScript knowledge | Named keywords make the main test cases read like a short task list; their detailed checks are in the resource file |
| Assertions | Uses `expect` for text, visibility, counts, URLs and image loading | Uses Browser assertions and shared keywords for text, visibility, counts and URLs, plus calculated amount checks |
| Reports | Produces an HTML report, JSON results, screenshots and traces for failures | Produces a summary report, a detailed keyword log, XML results and screenshots |
| Maintenance | Shared page objects and test-data objects keep repeated changes in one place | Shared resource keywords and variables serve the same purpose; several suites reuse the same checkout preparation and checks |

Both approaches use Playwright browser technology. This comparison concerns how tests are written, organised and reported. It is not a comparison of independent browser engines.

The shared journey makes the functional scope comparable, but the installed browser versions differ. The final runs also overlapped, and there was only one recorded final run of each suite. Their durations are recorded as evidence, **not used as a speed benchmark**.

## Manual walkthrough and exploration

A later interactive walkthrough checked error recovery, cart persistence after refresh and the normal purchase journey. It also found two potential validation issues: an empty basket can be completed as an order, and customer fields containing only spaces can reach checkout overview. The [exploratory review](EXPLORATORY-REVIEW.md) records the actual steps, environment, evidence, proposed expectations, severity and priority.

The plan does not explicitly define those inputs, so the observations remain open for requirements review. They are not additional failed executions of the planned cases. The walkthrough took place after automation, rather than before it as proposed in the plan; this is a recorded difference from the planned sequence.

## Review changes and contributions

Suman created the original Robot tests, reusable keywords, variables, installation instructions and execution reports. Michal created the Playwright login/product suite and its evidence.

Before changes, the original Robot suite was rerun and **all 10 executions passed**. Reviewing its assertions against the plan still found missing checks. Passing the original tests therefore did not establish full planned coverage.

The review updates added the all-empty checkout variation, explicit planned case IDs, product price/quantity checks, the planned removal data, re-add availability, and proof that the cart is empty after ordering. Cancellation checks, visibility assertions, the agreed viewport and consistent synthetic customer data were also completed. These changes strengthened checks without relaxing expected outcomes.

Michal's contribution includes the Robot review updates, the shared CMP-01 implementation in both tools, the final reruns, the later exploratory review and this combined report.

The repository records Michal's review and rerun of Robot. As of 1 December, a separate Playwright peer-review confirmation from Suman and joint acceptance of the pricing assumption and exploratory observations are not recorded. The submission record below does not replace that confirmation.

## Environment, evidence and limits

Both final suites ran headless on **macOS 27.0.1 ARM64**, at **1440 × 900**, using separate browser contexts for each execution.

| Suite | Recorded software |
| --- | --- |
| Playwright | Node.js 22.2.0, TypeScript 5.9.3, Playwright Test 1.65.1, Chromium 159.0.8154.6 |
| Robot Framework | Python 3.12.14, Robot Framework 7.5.1, Browser 21.0.0, bundled Playwright 1.64.1, Chromium 156.0.8078.4 |

Evidence:

- [Original Robot suite rerun — 10 passed](robot-project/evidence/2026-11-30-peer-baseline/REPORT.md) and [XML](robot-project/evidence/2026-11-30-peer-baseline/output.xml).
- [Final Playwright run — 13 passed](playwright-project/evidence/2026-11-30-reviewed/REPORT.md) and [execution record](playwright-project/evidence/2026-11-30-reviewed/execution-record.json), with screenshots linked from the report.
- [Final Robot run — 13 passed](robot-project/evidence/2026-11-30-reviewed/REPORT.md), [HTML report](robot-project/evidence/2026-11-30-reviewed/report.html), [keyword log](robot-project/evidence/2026-11-30-reviewed/log.html), [XML](robot-project/evidence/2026-11-30-reviewed/output.xml) and [source hashes](robot-project/evidence/2026-11-30-reviewed/source-sha256.json).

No application defects were observed within the final automated runs. The later exploration raised OBS-01 and OBS-02 for requirements review. The missing assertions found during code review were test coverage gaps. All automated executions completed and passed their implemented assertions.

Automated coverage is limited to the selected demo accounts, planned functions and recorded desktop Chromium environments. It excludes other browsers, mobile devices, performance, security testing, a full accessibility assessment and real payments. The later exploratory session used the separate environment described in its record. The live demo can change after the run.

## Submissions

Both group assignments were submitted on **30 November 2026** and checked in Canvas on **1 December 2026**.

| Assignment | Submitted material | Canvas record |
| --- | --- | --- |
| [Playwright](https://canvas.laurea.fi/courses/14637/assignments/292719) | [Playwright project on GitHub](https://github.com/mikeldn1995/swag-labs-team-6/tree/main/playwright-project) | Submitted, attempt 1 |
| [Robot Framework](https://canvas.laurea.fi/courses/14637/assignments/292718) | `swag-labs-team-6-main.zip`, with the Robot project link in Suman's submission comment | Submitted, attempt 1 |

The Robot upload was checked against GitHub commit `8894b34`: all **108 files matched**, including the updated source, reports and execution evidence. This documentation update does not change the tested code or the archived results. Each assignment submission counts for the whole group.

## Sources

Test sources accessed 30 November 2026; Canvas submission records checked 1 December 2026:

- Team 6, **Swag Labs Test Plan**, version 1.0, 8 November 2026: scenarios, TC-LP01–TC-LP09, TC-01–TC-09, data, environment and comparison scope.
- [Swag Labs](https://www.saucedemo.com/): application under test and published demo accounts.
- [Playwright assignment](https://canvas.laurea.fi/courses/14637/assignments/292719) and [Robot Framework assignment](https://canvas.laurea.fi/courses/14637/assignments/292718): project and submission requirements.
- The source code and dated execution records linked above: implementation details and actual results.
