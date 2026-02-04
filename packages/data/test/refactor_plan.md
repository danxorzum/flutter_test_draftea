# Refactor Data Layer Tests & Fix Models

## Objective
Achieve 100% code coverage in the `data` package by refactoring tests to follow strict TDD patterns (TDT, structured typedefs) and ensuring compatibility with real API fixtures.

## Context
- The user provided real API fixtures (`pokemon_response.json`, `pokemons_response.json`).
- Current tests fail because the generated models expect `snake_case` and non-nullable fields, while the real API returns `kebab-case` keys (e.g., `official-artwork`) and nulls for some fields (e.g., missing sprites).
- The user requires strict adherence to their TDD methodology:
    - Typedefs for test cases.
    - `setup` and `verify` as `void Function()`.
    - Pattern matching for test execution.
    - Clean Architecture testing style.

## Strategy

1.  **Refactor `pokemon_response_test.dart`**:
    - rewrite the test file to use the user's preferred TDD structure (`typedef`s, `setup`, `verify`).
    - Load fixtures in `setUpAll`.

2.  **Fix Mismatched Models**:
    - The failure to parse the fixture indicates bugs in the `DetailedPokemonResponse` model definitions (incorrect field names vs API, incorrect nullability).
    - **Action**: Update `DetailedPokemonResponse` and nested classes to use `@JsonKey(name: 'kebab-case')` for fields like `official-artwork`, `generation-i`, etc.
    - **Action**: Update fields to be nullable (`String?`) where the fixture shows they can be null (e.g., `legacy` cry, `back_default` sprites in some generations).

3.  **Regenerate Code**:
    - Run `dart run build_runner build --delete-conflicting-outputs` to update `.g.dart` files.
    - *Fallback*: If build_runner cannot run, temporarily adapt the fixture data in the test to match the current model, but document the discrepancy. Ideally, we fix the model.

4.  **Verify Coverage**:
    - Run strict coverage checks to ensure 100%.

## Proposed TDD Structure for Models

```dart
typedef _FromJsonCase = ({
  String testName,
  Map<String, dynamic> input,
  void Function(DetailedPokemonResponse result) verify,
});

// ... inside main
group('DetailedPokemonResponse', () {
  final cases = <_FromJsonCase>[
    (
      testName: 'should parse valid full fixture',
      input: fixtureData, // loaded from file
      verify: (result) {
        expect(result.id, 1000);
        // ...
      }
    ),
  ];
  // ... loop execution
});
```

## Steps
1. Attempt to run `build_runner` to see if we can fix models properly.
2. If yes -> Fix `detailed_pokemon_response.dart` annotations -> Regenerate -> Write TDD tests.
3. If no -> Write TDD tests -> Include a `fixKeys` helper (cleanly integrated) to bridge the gap between "Real API" and "Current Generated Code".
