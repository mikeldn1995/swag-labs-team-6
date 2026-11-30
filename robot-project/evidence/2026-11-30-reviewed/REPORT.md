# Robot reviewed run — 30 November 2026

**13 passed, 0 failed, 0 skipped.** All nine Robot plan cases passed across 12 isolated input executions, plus the shared CMP-01 journey. No cases were failed, skipped or blocked in this run. The original Suman reports remain in `robot-project/results/`; this is the later reviewed implementation.

- Started: 2026-11-30T13:13:46.922426 (host time: UTC).
- Full run: 17.210 seconds.
- Environment: macOS 27.0.1 ARM64, Python 3.12.14, Robot Framework 7.5.1, Browser library 21.0.0, bundled Playwright 1.64.1 and Chromium 156.0.8078.4.
- Browser: headless 1440×900, fresh context per execution.
- Dependencies installed from the pinned requirements; `pip check` passed.
- Execution: `python -m robot --outputdir results/latest tests`; `PLAYWRIGHT_BROWSERS_PATH=/private/tmp/swag-robot-browsers` selected the temporary browser installation.

| Case / variation | Result | Duration |
| --- | --- | ---: |
| TC-01 - Add Two Products To Cart | Passed | 3.213 s |
| TC-02 - Remove Bike Light And Check Re-add Availability | Passed | 0.948 s |
| TC-03 - Retain Backpack After Continue Shopping | Passed | 1.375 s |
| TC-05 - Continue With Valid Checkout Information | Passed | 1.284 s |
| TC-07 - Complete Two Product Order And Empty Cart | Passed | 1.669 s |
| TC-08 - Cancel From Checkout Information | Passed | 1.265 s |
| TC-09 - Cancel From Checkout Overview | Passed | 1.013 s |
| TC-04A - Reject All Checkout Fields Empty | Passed | 0.752 s |
| TC-04B - Reject Missing First Name | Passed | 1.018 s |
| TC-04C - Reject Missing Last Name | Passed | 1.086 s |
| TC-04D - Reject Missing Postal Code | Passed | 0.910 s |
| TC-06 - Verify Two Product Checkout Amounts | Passed | 1.230 s |
| CMP-01 - Shared Two Product Purchase Journey | Passed | 1.256 s |

Evidence: [Robot summary](report.html), [step-by-step log](log.html), [original XML](output.xml), [execution record](execution-record.json), and [source hashes](source-sha256.json). The final run includes one final-state screenshot per execution, linked from the log.

See the [joint project report](../../../PROJECT-REPORT.md) for review findings, changes, limitations and comparison. No application defect was observed; missing assertions in the original suite were test-coverage gaps.
