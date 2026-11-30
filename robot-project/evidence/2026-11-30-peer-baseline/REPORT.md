# Independent rerun of Suman’s original suite — 30 November 2026

**10 passed, 0 failed, 0 skipped.** The unchanged source from commit `ba03dc6` was copied to a temporary folder and independently rerun on macOS. All 10 original tests passed. This reproduced Suman's recorded pass count, but the code review identified missing plan checks; it did not establish full coverage of the nine agreed cases. The fixes and final run are recorded in the joint report.

- Started: 2026-11-30T13:08:33.223824 (host time: UTC).
- Full run: 20.516 seconds.
- Environment: macOS 27.0.1 ARM64, Python 3.12.14, Robot Framework 7.5.1, Browser library 21.0.0, bundled Playwright 1.64.1 and Chromium 156.0.8078.4.
- Browser: headed 1280×720, as in the original code.
- Dependencies installed from the pinned requirements; `pip check` passed.
- Execution: `python -m robot --outputdir /private/tmp/swag-robot-baseline-run tests` in the unchanged source snapshot; `PLAYWRIGHT_BROWSERS_PATH=/private/tmp/swag-robot-browsers` selected the temporary browser installation.

| Case / variation | Result | Duration |
| --- | --- | ---: |
| Add Two Products To Cart | Passed | 6.151 s |
| Remove Products From Cart | Passed | 1.201 s |
| Cart Retains Products After Continue Shopping | Passed | 1.486 s |
| Checkout Rejects Missing First Name | Passed | 1.748 s |
| Complete Checkout With Valid Information | Passed | 1.480 s |
| Cancel From Checkout Information | Passed | 2.127 s |
| Cancel From Checkout Overview | Passed | 1.374 s |
| Checkout Rejects Missing Last Name | Passed | 1.720 s |
| Checkout Rejects Missing Postal Code | Passed | 1.901 s |
| Verify Two Product Checkout Totals | Passed | 1.174 s |

Evidence: [Robot summary](report.html), [step-by-step log](log.html), [original XML](output.xml), [execution record](execution-record.json), and [source hashes](source-sha256.json). The original source did not capture screenshots for passing tests.

See the [joint project report](../../../PROJECT-REPORT.md) for review findings, changes, limitations and comparison. No application defect was observed; missing assertions in the original suite were test-coverage gaps.
