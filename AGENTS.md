# Agent & Developer Guide

## Local Verification Commands

Install dependencies before running checks:

```bash
dart pub get
```

Run the same checks executed by `.github/workflows/test-sdk.yml` on pull requests:

```bash
# Check code formatting (fails if any file needs formatting)
dart format --set-exit-if-changed .

# Run static analysis
dart analyze

# Run offline unit tests (excludes live network tests)
dart test --exclude-tags live test/
```

To collect LCOV coverage locally (matching CI):

```bash
dart test --exclude-tags live test/ --coverage=./.cov
dart pub run coverage:format_coverage --lcov --in ./.cov --out coverage.lcov
```

## Pub.dev Package Score (`pana`)

Activate the pinned `pana` version used in `.github/workflows/pubdev-score.yml` and verify a 160/160 score with zero tolerated point deductions:

```bash
dart pub global activate pana 0.23.20
dart pub global run pana --exit-code-threshold 0 .
```

## Live API Integration Tests

Tests that make live network requests are tagged with `'live'` plus one of the 6 API-specific tags defined in `dart_test.yaml`:

- `events` — `EventsAPIClient`
- `folksonomy` — `FolksonomyAPIClient`
- `food` — `OpenFoodAPIClient`
- `prices` — `OpenPricesAPIClient`
- `robotoff` — `RobotoffAPIClient`
- `search` — `OpenFoodSearchAPIClient`

They run as 6 independent matrix jobs (`test-live-<api>`) in `.github/workflows/test-live-api.yml` on pull requests, pushes to `master`, a twice-daily schedule, and manual dispatch.

To run live API tests or the full test suite locally:

```bash
# Run a single live API bucket (events, folksonomy, food, prices, robotoff, or search)
dart test --tags prices test/

# Run all live API tests
dart test --tags live test/

# Run all tests (offline unit tests + live API tests)
dart test test/
```

## Test Tagging Convention

- Offline unit tests (no external network access) should remain untagged so they run in the fast `.github/workflows/test-sdk.yml` workflow.
- Any new test file that makes live HTTP requests to external servers must include `@Tags(['live', '<api>'])` (where `<api>` is one of `events`, `folksonomy`, `food`, `prices`, `robotoff`, or `search`) at the top of the file so it runs in the matching `.github/workflows/test-live-api.yml` job. If a single file exercises multiple APIs, keep `@Tags(['live'])` at the file level and tag each individual `test(...)` or `group(...)` with its API tag.

## GitHub Actions Lockfile

When adding, removing, or updating GitHub Actions in `.github/workflows/*.yml`, keep `.github/workflows/actions.lock` in sync (using `gh actions-lock`).
