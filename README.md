# Swag Labs — Team 6

Fundamentals of Functional Testing, Laurea, autumn 2026.

| Member | Main responsibility | Project |
| --- | --- | --- |
| Michal Kowalczyk | Login and products: TC-LP01–TC-LP09 | [Playwright](playwright-project/README.md) |
| Suman Balampaki Magar | Cart and checkout: TC-01–TC-09 | [Robot Framework](robot-project/README.md) |

The projects automate selected cases from our approved **Swag Labs Test Plan — Team 6**. The application under test is the public [Swag Labs demo](https://www.saucedemo.com/).

See the [Playwright README](playwright-project/README.md) and [Robot Framework README](robot-project/README.md) for installation and execution instructions.

## Current results

The final automated runs on **30 November 2026** passed the implemented checks for all **18 planned cases**. Each suite passed **13 executions**: 12 executions covering its nine planned cases, plus the shared CMP-01 shopping journey. This gives **26 passed executions**, with no failures or skips. Final acceptance is pending, including agreement on the provisional tax expectation.

- [Combined project report](PROJECT-REPORT.md): case mapping, results, review changes, contributions, framework comparison and limitations.
- [Final Playwright evidence](playwright-project/evidence/2026-11-30-reviewed/REPORT.md).
- [Final Robot Framework evidence](robot-project/evidence/2026-11-30-reviewed/REPORT.md).
- [Original Robot suite rerun](robot-project/evidence/2026-11-30-peer-baseline/REPORT.md): 10 passed before the review updates.
- [Later manual walkthrough and exploratory review](EXPLORATORY-REVIEW.md): normal-flow checks and two potential validation issues awaiting requirements review.

Suman created the original Robot suite. Michal created the Playwright suite, completed the Robot review updates, implemented CMP-01 in both tools and recorded the combined results. Suman's review of the updated work remains pending.

## Review and submission status

- [x] Suman implements and runs the Robot Framework cart/checkout tests and commits his original work using his own GitHub account.
- [x] Michal reviews and reruns the Robot suite, resolves the identified coverage gaps, and records the changes.
- [x] Implement and run the same representative shopping journey in both tools.
- [x] Compare setup, readability, assertions, reports and maintenance.
- [x] Combine execution results for all 18 planned cases and record limitations.
- [x] Perform and record a later manual walkthrough and exploratory checks, including the timing difference from the plan.
- [ ] Suman reviews and runs the Playwright suite and reviews the updated Robot tests and comparison.
- [ ] Both members complete the final review, including the provisional checkout tax assumption, exploratory observations, walkthrough timing and recorded changes.
- [x] Michal submitted the Playwright project URL in Canvas on 30 November 2026. Canvas confirmed attempt 1; this submission counts for the group.
- [ ] Suman submits the Robot project file separately in Canvas when ready.
