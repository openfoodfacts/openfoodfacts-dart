# AGENTS.md

Instructions for contributors and automated coding agents working on `openfoodfacts-dart`.

## Local CI Checks

Run these commands from the repository root to reproduce the pull request checks defined in `.github/workflows/test-sdk.yml` and `.github/workflows/pubdev-score.yml`:

### 1. Install dependencies
```bash
dart pub get
```

### 2. Format check
```bash
dart format --set-exit-if-changed .
```

### 3. Static analysis
```bash
dart analyze
```

### 4. Tests
Run the full test suite (matching `.github/workflows/test-sdk.yml`):
```bash
dart test test/
```
Note: Many `test/api_*` integration tests (as well as `test/ordered_nutrient_test.dart` and `test/prices_price_tags_receipt_items_test.dart`) make live network requests against `world.openfoodfacts.net`. For fast offline verification, run targeted unit tests directly, for example:
```bash
dart test \
  test/barcode_validator_test.dart \
  test/configuration_test.dart \
  test/http_status_exception_test.dart \
  test/json_conversion_test.dart \
  test/knowledge_panels_from_json_test.dart \
  test/product_from_json_test.dart \
  test/recommended_daily_intake_test.dart
```

### 5. Pub.dev package score (`pana`)
Activate the pinned `pana` version used in `.github/workflows/pubdev-score.yml` and verify a 160/160 score with zero tolerated point deductions:
```bash
dart pub global activate pana 0.23.20
dart pub global run pana --exit-code-threshold 0 .
```

## GitHub Actions Lockfile

When adding, removing, or updating GitHub Actions in `.github/workflows/*.yml`, keep `.github/workflows/actions.lock` in sync (using `gh actions-lock`).
