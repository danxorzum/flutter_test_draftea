# Data Layer 📦

[![style: very good analysis][very_good_analysis_badge]][very_good_analysis_link]
[![Powered by Mason](https://img.shields.io/endpoint?url=https%3A%2F%2Ftinyurl.com%2Fmason-badge)](https://github.com/felangel/mason)
[![License: MIT][license_badge]][license_link]

The **Data Layer** of the Pokemon Test application. This package implements the repository pattern and provides data sources for both remote API calls and local caching.

## Overview 🔍

This package is part of a Clean Architecture implementation and depends on the `domain` package for entities and repository interfaces.

### Architecture

```
data/
├── lib/
│   └── src/
│       ├── data/                    # Data Sources
│       │   ├── dio_pokemon_data_source.dart
│       │   └── shared_preference_pokemon_data_source.dart
│       ├── mappers/                 # DTO to Entity converters
│       │   ├── pokemon_mapper.dart
│       │   └── pokemons_mapper.dart
│       ├── models/                  # DTOs (Data Transfer Objects)
│       │   ├── pokemon_response.dart
│       │   ├── pokemon_response.g.dart
│       │   ├── pokemons_response.dart
│       │   └── pokemons_response.g.dart
│       └── repositories/            # Repository implementations
│           └── dio_pokemons_repository.dart
└── test/
    └── src/
        ├── mappers/
        └── models/
```

### Components

#### 📡 Data Sources

- **`DioPokemonDataSource`**: Fetches Pokemon data from the PokeAPI
  - `getPokemons()`: Get paginated list
  - `getPokemon(id)`: Get detailed Pokemon info

- **`SharedPreferencePokemonDataSource`**: Local cache using SharedPreferences
  - `getPokemons(page)` / `setPokemons()`: Cache paginated lists
  - `getPokemon(id)` / `setPokemon()`: Cache individual Pokemon
  - `clearCache()`: Clear all cached data

#### 🗺️ Mappers

- **`PokemonMapper`**: Converts `PokemonResponse` → `Pokemon` entity
- **`PokemonsMapper`**: Converts `PokemonsResponse` → List of `Pokemon` + `Paginator`

#### 📋 Models (DTOs)

- **`PokemonResponse`**: Full API response for a single Pokemon
- **`PokemonsResponse`**: Paginated list response from API

All models use [`json_serializable`](https://pub.dev/packages/json_serializable) for automatic JSON serialization.

#### 🏪 Repositories

- **`DioPokemonsRepository`**: Implementation of `PokemonsRepository` interface
  - Combines remote and local data sources
  - Implements caching strategy
  - Maps DTOs to domain entities

## Installation 💻

This is an internal package. Add it to your `pubspec.yaml`:

```yaml
dependencies:
  data:
    path: ../data
```

### Dependencies

- `dio`: HTTP client for API calls
- `shared_preferences`: Local key-value storage
- `json_annotation`: Serialization annotations
- `domain`: Domain layer with entities and interfaces

## Development 🛠️

### Code Generation

This package uses `json_serializable` for model serialization. After modifying models, run:

```sh
# One-time generation
dart run build_runner build --delete-conflicting-outputs

# Watch mode (auto-regenerates on file changes)
dart run build_runner watch --delete-conflicting-outputs
```

### Configuration

**`build.yaml`**: Configures `json_serializable` with:
- Snake case field mapping
- Explicit `toJson()` methods
- Better null handling

**`analysis_options.yaml`**: Excludes generated files (`*.g.dart`) from linting

## Running Tests 🧪

To run all unit tests:

```sh
flutter test --coverage
```

To view the generated coverage report:

```sh
# Generate Coverage Report
genhtml coverage/lcov.info -o coverage/

# Open Coverage Report
open coverage/index.html
```

### Test Structure

```
test/
└── src/
    ├── mappers/
    │   ├── pokemon_mapper_test.dart
    │   └── pokemons_mapper_test.dart
    └── models/
        ├── pokemon_response_test.dart
        └── pokemons_response_test.dart
```

## Usage Example 📝

```dart
import 'package:data/data.dart';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Create data sources
final dio = Dio();
final prefs = await SharedPreferencesWithCache.create(
  cacheOptions: const SharedPreferencesWithCacheOptions(),
);

final remoteDataSource = DioPokemonDataSource(dio: dio);
final cacheDataSource = SharedPreferencePokemonDataSource(
  sharedPreferences: prefs,
);

// Use in repository
final repository = DioPokemonsRepository(
  remoteDataSource: remoteDataSource,
  cacheDataSource: cacheDataSource,
);

// Fetch pokemons
final result = await repository.getPokemons();
result.when(
  success: (data) {
    print('Pokemons: ${data.pokemons}');
    print('Paginator: ${data.paginator}');
  },
  failure: (error) => print('Error: $error'),
);
```

## Continuous Integration 🤖

This package uses [GitHub Actions][github_actions_link] with [Very Good Workflows][very_good_workflows_link].

On each PR and push:
- ✅ Code formatting check
- ✅ Linting with [Very Good Analysis][very_good_analysis_link]
- ✅ Unit tests with coverage enforcement

---

[dart_install_link]: https://dart.dev/get-dart
[github_actions_link]: https://docs.github.com/en/actions/learn-github-actions
[license_badge]: https://img.shields.io/badge/license-MIT-blue.svg
[license_link]: https://opensource.org/licenses/MIT
[very_good_analysis_badge]: https://img.shields.io/badge/style-very_good_analysis-B22C89.svg
[very_good_analysis_link]: https://pub.dev/packages/very_good_analysis
[very_good_coverage_link]: https://github.com/marketplace/actions/very-good-coverage
[very_good_workflows_link]: https://github.com/VeryGoodOpenSource/very_good_workflows
