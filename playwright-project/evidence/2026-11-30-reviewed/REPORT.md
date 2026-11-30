# Playwright reviewed run — 30 November 2026

**13 passed; 0 failed, skipped or flaky.** This covers all nine TC-LP plan cases (12 input executions) and the additional shared CMP-01 journey.

- Started: 2026-11-30T13:13:48.861Z (UTC).
- Full run: 15.095 seconds; one worker, no retries.
- Environment: macOS 27.0.1 ARM64, Node v22.2.0, Playwright 1.65.1, Chromium 159.0.8154.6, headless 1440×900.
- Validation: `npm run typecheck` passed; command used `PLAYWRIGHT_BROWSERS_PATH=0 npm test` with a project-local browser install.
- Target: https://www.saucedemo.com/; public demo accounts and no mocked responses.

| Case / variation | Result | Duration | Final state |
| --- | --- | ---: | --- |
| TC-LP01 — valid standard login opens Products | Passed | 1.021 s | [PNG](screenshots/01-TC-LP01-screenshot.png) |
| TC-LP02 — rejects wrong password | Passed | 1.283 s | [PNG](screenshots/02-TC-LP02-screenshot.png) |
| TC-LP02 — rejects unknown username | Passed | 0.533 s | [PNG](screenshots/03-TC-LP02-screenshot.png) |
| TC-LP03 — validates both fields empty | Passed | 0.438 s | [PNG](screenshots/04-TC-LP03-screenshot.png) |
| TC-LP03 — validates username empty | Passed | 0.438 s | [PNG](screenshots/05-TC-LP03-screenshot.png) |
| TC-LP03 — validates password empty | Passed | 0.394 s | [PNG](screenshots/06-TC-LP03-screenshot.png) |
| TC-LP04 — locked account cannot log in | Passed | 0.431 s | [PNG](screenshots/07-TC-LP04-screenshot.png) |
| TC-LP09 — logout prevents direct inventory access | Passed | 1.963 s | [PNG](screenshots/08-TC-LP09-screenshot.png) |
| TC-LP05 — inventory information matches both product detail pages | Passed | 1.252 s | [PNG](screenshots/09-TC-LP05-screenshot.png) |
| TC-LP06 — add and remove Backpack on its detail page | Passed | 0.960 s | [PNG](screenshots/10-TC-LP06-screenshot.png) |
| TC-LP07 — all four sort options preserve the complete inventory | Passed | 0.835 s | [PNG](screenshots/11-TC-LP07-screenshot.png) |
| TC-LP08 — All Items and closing the menu retain cart state | Passed | 3.470 s | [PNG](screenshots/12-TC-LP08-screenshot.png) |
| CMP-01 — shared two-product checkout journey | Passed | 1.364 s | [PNG](screenshots/13-CMP-01-screenshot.png) |

CMP-01 checks the same two-product journey as Robot: empty cart; Backpack and Bike Light, one each; Test/Tester/02600; subtotal $39.98, observed tax $3.20, total $43.18; confirmation; Back Home; empty cart. Its overview and confirmation screenshots are also listed in the execution record.

Evidence: [execution record](execution-record.json), [Playwright JSON](playwright-results.json), [source hashes](source-sha256.json), and [interactive report](html-report/index.html). From the project folder, use `npx playwright show-report evidence/2026-11-30-reviewed/html-report` to view the archived interactive report. Paths in the JSON are made portable; statuses and timings are unchanged.

No application defect was observed in this run. This is a functional check of the selected desktop Chromium scenarios, not proof that the entire application has no defects. See the [joint project report](../../../PROJECT-REPORT.md) for review changes, complete coverage, the framework comparison and remaining peer-review status.
