# Playwright execution report — 30 November 2026

**Result: all nine planned cases passed, across 12 isolated executions.** There were no failed, skipped, blocked or flaky executions in the final run, and no application defects were observed within this scope. This does not establish that the whole application is defect-free.

## Run details

- Scope: Michal Kowalczyk's Team 6 cases **TC-LP01–TC-LP09**.
- Target: https://www.saucedemo.com/ (live public demo, no mocks).
- Started: **2026-11-30 11:45:02 UTC / Europe-London**.
- Full suite duration: **14.623 seconds**, including setup and reporting overhead.
- Host: macOS **27.0.1**, build **26A434**, ARM64; Darwin **27.0.0**.
- Runtime: Node.js **22.2.0**, npm **10.7.0**, TypeScript **5.9.3**.
- Runner: Playwright Test **1.65.1**; Chromium **159.0.8154.6**, headless, **1440 × 900**.
- One worker, no retries, new browser context for every execution.
- Commands: `npm run typecheck`, then `PLAYWRIGHT_BROWSERS_PATH=0 npm test`.
- The browser was installed inside `node_modules` using `PLAYWRIGHT_BROWSERS_PATH=0 npx playwright install chromium`. For a normal installation, follow the README's default browser-cache commands instead.

This is the original 12-execution record. At the time of this run, Suman's cross-review and the joint framework comparison were pending. See the [later reviewed run](../2026-11-30-reviewed/REPORT.md) and [current team checklist](../../../README.md#review-and-submission-status) for the updated results and status.

## Actual results

TC-LP02 has two data variations and TC-LP03 has three. The four TC-LP07 sort selections are named steps within one test.

| Case / variation | Status | Test duration | Observed result | Final screenshot |
| --- | --- | ---: | --- | --- |
| TC-LP01 — valid standard login opens Products | Passed | 0.405 s | Products and product cards visible; no login error. | [PNG](screenshots/01-TC-LP01.png) |
| TC-LP02 — rejects wrong password | Passed | 1.220 s | Credentials-mismatch error shown; login retained and inventory unavailable. | [PNG](screenshots/02-TC-LP02.png) |
| TC-LP02 — rejects unknown username | Passed | 0.684 s | Credentials-mismatch error shown; login retained and inventory unavailable. | [PNG](screenshots/03-TC-LP02.png) |
| TC-LP03 — validates both fields empty | Passed | 0.909 s | Correct missing-field error shown; login retained. | [PNG](screenshots/04-TC-LP03.png) |
| TC-LP03 — validates username empty | Passed | 0.864 s | Correct missing-field error shown; login retained. | [PNG](screenshots/05-TC-LP03.png) |
| TC-LP03 — validates password empty | Passed | 0.404 s | Correct missing-field error shown; login retained. | [PNG](screenshots/06-TC-LP03.png) |
| TC-LP04 — locked account cannot log in | Passed | 0.813 s | Locked-account error shown; inventory unavailable. | [PNG](screenshots/07-TC-LP04.png) |
| TC-LP09 — logout prevents direct inventory access | Passed | 2.391 s | Logout returned to login; direct inventory navigation in the same context was denied. | [PNG](screenshots/08-TC-LP09.png) |
| TC-LP05 — inventory information matches both product detail pages | Passed | 1.145 s | Both product cards and name-linked detail pages matched; images loaded. | [PNG](screenshots/09-TC-LP05.png) |
| TC-LP06 — add and remove Backpack on its detail page | Passed | 1.052 s | Details matched; add produced one Backpack; remove on details left cart empty. | [PNG](screenshots/10-TC-LP06.png) |
| TC-LP07 — all four sort options preserve the complete inventory | Passed | 0.466 s | All four complete sort orders matched; every name/price pair retained. | [PNG](screenshots/11-TC-LP07.png) |
| TC-LP08 — All Items and closing the menu retain cart state | Passed | 3.736 s | All Items returned to inventory; close did not navigate; one Backpack retained. | [PNG](screenshots/12-TC-LP08.png) |

The screenshots show each execution's final state. Earlier actions and assertions are represented by the source, named steps and machine-readable execution record; a final screenshot alone does not prove every intermediate check.

## Evidence

- [Execution record](execution-record.json): per-execution date, status, duration, environment, named steps and screenshot link.
- [Playwright JSON report](playwright-results.json): original runner results with local absolute paths made relative and screenshot paths redirected to this archive. Test statuses, timings and errors are unchanged.
- [Source hashes](source-sha256.json): SHA-256 values of the exact test/config/dependency files used for this run.
- The full interactive report is generated locally in `playwright-report/` and opens with `npm run report`.

## Investigation and evaluation

The first development run passed 9 executions and failed 3 product executions (TC-LP05, TC-LP06 and TC-LP08). The failure logs showed Playwright strict-locator errors: the URL had already changed to the detail page while the previous six-card inventory DOM was still present. The page object was corrected to wait for the Back to products control and exactly one item before continuing. Product name, price and description visibility assertions were also added during code review. No product expectations were relaxed. TypeScript checking and the complete suite then passed.

Those initial failures were test synchronization defects, not confirmed Swag Labs application bugs. **No application defect report was opened from the final run.**

The selected login and product features met their planned assertions in this environment. Results do not cover other accounts, browsers, mobile devices, performance, security, accessibility compliance or real payments. Cart checks here support product/menu scenarios; they do not replace Suman's nine checkout/cart cases. Acceptance of the whole purchase process remains pending the Robot results and joint review.

## Remaining work at the time of this run

- Suman runs and reviews this Playwright suite; Michal runs and reviews the Robot suite.
- Record any agreed changes to data or expectations and combine statuses for all 18 cases.
- Run the shared representative shopping journey in both frameworks and write the promised comparison.
- Complete the two Canvas submissions. GitHub publication alone is not submission.

The assignment briefs do not request a separate Word report. This execution report supplies the results/evaluation evidence, alongside the README and source code. Sources are listed in the [project README](../../README.md#sources).
