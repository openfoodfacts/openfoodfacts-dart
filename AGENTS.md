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

## Live API Integration Tests

Tests that make live network requests to Open Food Facts, Open Prices, Robotoff, or Folksonomy servers are tagged with `@Tags(['live'])` (defined in `dart_test.yaml`) and run on a twice-daily schedule in `.github/workflows/test-live-api.yml`.

To run live API tests locally:

```bash
dart test --tags live test/
```

## Test Tagging Convention

- Offline unit tests (no external network access) should remain untagged so they run on every pull request.
- Any new test file that makes live HTTP requests to external servers must include `@Tags(['live'])` at the top of the file.
