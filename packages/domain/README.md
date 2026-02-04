# Domain

[![style: very good analysis][very_good_analysis_badge]][very_good_analysis_link]
[![Powered by Mason](https://img.shields.io/endpoint?url=https%3A%2F%2Ftinyurl.com%2Fmason-badge)](https://github.com/felangel/mason)
[![License: MIT][license_badge]][license_link]
![Coverage](coverage_badge.svg)

**[English](#english)** | **[Español](#español)**

---

## English

### 📦 Overview

Domain Layer for Pokemon App - A clean architecture implementation following Domain-Driven Design principles. This package contains the core business logic, entities, use cases, and repository interfaces for the Pokemon application.

### Author

**Miguel Angel A. Navarro**  
GitHub: [@danxorzum](https://github.com/danxorzum)

### 🏗️ Project Structure

```
lib/
├── domain.dart                    # Main export file
└── src/
    ├── core/
    │   └── result/
    │       └── result.dart        # Result type for error handling
    ├── entities/
    │   └── pokemon.dart           # Pokemon entity
    ├── repositories/
    │   └── pokemons_repository.dart  # Repository interfaces & errors
    ├── use_cases/
    │   ├── get_pokemon.dart       # Get single Pokemon use case
    │   └── get_pokemons.dart      # Get Pokemon list use case
    └── value_objects/
        └── paginator.dart         # Pagination value object

test/
└── src/
    ├── core/
    │   └── result/
    │       └── result_test.dart
    ├── entities/
    │   └── pokemon_test.dart
    ├── use_cases/
    │   ├── get_pokemon_test.dart
    │   └── get_pokemons_test.dart
    └── value_objects/
        └── paginator_test.dart
```

### 🎯 Key Components

#### Entities

- **Pokemon**: Core domain entity representing a Pokemon with name, id, and image URLs.

#### Value Objects

- **Paginator**: Handles pagination logic with page, limit, and total items.

#### Use Cases

- **GetPokemon**: Retrieves a single Pokemon by ID.
- **GetPokemons**: Retrieves a paginated list of Pokemons.

#### Repository Interfaces

- **PokemonsRepository**: Abstract repository interface for Pokemon data access.

#### Core

- **Result<T, E>**: Generic type for handling success/failure without exceptions.
  - `Success<T, E>`: Represents a successful operation
  - `Failure<T, E>`: Represents a failed operation

### 🧪 Running Tests with Very Good Test

This project achieves **100% code coverage** using Table-Driven Tests (TDT) pattern.

#### Prerequisites

Install Very Good CLI:

```sh
dart pub global activate very_good_cli
```

#### Running Tests

**Run all tests with coverage:**

```sh
very_good test --coverage --min-coverage 100
```

**Run tests without coverage:**

```sh
very_good test
```

**Run specific test file:**

```sh
very_good test test/src/entities/pokemon_test.dart
```

#### Generate Coverage Report

**Generate HTML coverage report:**

```sh
# Generate the HTML report
genhtml coverage/lcov.info -o coverage/html

# Open in browser
open coverage/html/index.html
```

#### Coverage Badge

The project maintains 100% test coverage. The coverage badge can be generated automatically using the CI/CD pipeline.

### 📋 Testing Strategy

All tests follow the **Table-Driven Testing (TDT)** pattern:

```dart
typedef _Case = ({
  String testName,
  void Function() setup,
  void Function() verify,
  InputType input,
  ExpectedResult? expectedResult,
  ExpectedFailure? expectedFailure,
});

void main() {
  group('UseCase', () {
    final cases = <_Case>[
      (
        testName: 'should return success',
        setup: () => /* mock setup */,
        verify: () => /* verify calls */,
        input: /* test input */,
        expectedResult: /* expected value */,
        expectedFailure: null,
      ),
      // More cases...
    ];

    for (final tc in cases) {
      test(tc.testName, () async {
        // Arrange
        tc.setup();

        // Act
        final result = await useCase(tc.input);

        // Assert
        result.fold(
          onSuccess: (value) => expect(value, equals(tc.expectedResult)),
          onError: (error) => expect(error, equals(tc.expectedFailure)),
        );

        tc.verify();
      });
    }
  });
}
```

### 📝 Development Guidelines

- Follow [Very Good Analysis][very_good_analysis_link] linting rules
- Maintain 100% test coverage
- Use Table-Driven Tests for all test suites
- Document all public APIs with dart doc comments
- Use immutable data structures (`@immutable` annotation)
- Handle errors with `Result<T, E>` type instead of exceptions

---

## Español

### 📦 Descripción General

Capa de Dominio para la Aplicación Pokemon - Una implementación de arquitectura limpia siguiendo los principios de Diseño Orientado al Dominio (DDD). Este paquete contiene la lógica de negocio principal, entidades, casos de uso e interfaces de repositorio para la aplicación Pokemon.

### Autor

**Miguel Angel A. Navarro**  
GitHub: [@danxorzum](https://github.com/danxorzum)

### 🏗️ Estructura del Proyecto

```
lib/
├── domain.dart                    # Archivo principal de exportación
└── src/
    ├── core/
    │   └── result/
    │       └── result.dart        # Tipo Result para manejo de errores
    ├── entities/
    │   └── pokemon.dart           # Entidad Pokemon
    ├── repositories/
    │   └── pokemons_repository.dart  # Interfaces de repositorio y errores
    ├── use_cases/
    │   ├── get_pokemon.dart       # Caso de uso: obtener un Pokemon
    │   └── get_pokemons.dart      # Caso de uso: obtener lista de Pokemons
    └── value_objects/
        └── paginator.dart         # Objeto de valor para paginación

test/
└── src/
    ├── core/
    │   └── result/
    │       └── result_test.dart
    ├── entities/
    │   └── pokemon_test.dart
    ├── use_cases/
    │   ├── get_pokemon_test.dart
    │   └── get_pokemons_test.dart
    └── value_objects/
        └── paginator_test.dart
```

### 🎯 Componentes Principales

#### Entidades

- **Pokemon**: Entidad de dominio principal que representa un Pokemon con nombre, id y URLs de imágenes.

#### Objetos de Valor

- **Paginator**: Maneja la lógica de paginación con página, límite y total de elementos.

#### Casos de Uso

- **GetPokemon**: Obtiene un Pokemon específico por ID.
- **GetPokemons**: Obtiene una lista paginada de Pokemons.

#### Interfaces de Repositorio

- **PokemonsRepository**: Interfaz abstracta del repositorio para acceso a datos de Pokemon.

#### Core

- **Result<T, E>**: Tipo genérico para manejar éxito/fallo sin excepciones.
  - `Success<T, E>`: Representa una operación exitosa
  - `Failure<T, E>`: Representa una operación fallida

### 🧪 Ejecutar Tests con Very Good Test

Este proyecto alcanza **100% de cobertura de código** usando el patrón Table-Driven Tests (TDT).

#### Prerequisitos

Instalar Very Good CLI:

```sh
dart pub global activate very_good_cli
```

#### Ejecutar Tests

**Ejecutar todos los tests con cobertura:**

```sh
very_good test --coverage --min-coverage 100
```

**Ejecutar tests sin cobertura:**

```sh
very_good test
```

**Ejecutar un archivo de test específico:**

```sh
very_good test test/src/entities/pokemon_test.dart
```

#### Generar Reporte de Cobertura

**Generar reporte HTML de cobertura:**

```sh
# Generar el reporte HTML
genhtml coverage/lcov.info -o coverage/html

# Abrir en el navegador
open coverage/html/index.html
```

#### Badge de Cobertura

El proyecto mantiene 100% de cobertura de tests. El badge de cobertura puede generarse automáticamente usando el pipeline de CI/CD.

### 📋 Estrategia de Testing

Todos los tests siguen el patrón **Table-Driven Testing (TDT)**:

```dart
typedef _Case = ({
  String testName,
  void Function() setup,
  void Function() verify,
  InputType input,
  ExpectedResult? expectedResult,
  ExpectedFailure? expectedFailure,
});

void main() {
  group('UseCase', () {
    final cases = <_Case>[
      (
        testName: 'debería retornar éxito',
        setup: () => /* configurar mocks */,
        verify: () => /* verificar llamadas */,
        input: /* entrada de prueba */,
        expectedResult: /* valor esperado */,
        expectedFailure: null,
      ),
      // Más casos...
    ];

    for (final tc in cases) {
      test(tc.testName, () async {
        // Arrange (Preparar)
        tc.setup();

        // Act (Actuar)
        final result = await useCase(tc.input);

        // Assert (Verificar)
        result.fold(
          onSuccess: (value) => expect(value, equals(tc.expectedResult)),
          onError: (error) => expect(error, equals(tc.expectedFailure)),
        );

        tc.verify();
      });
    }
  });
}
```

### 📝 Guías de Desarrollo

- Seguir las reglas de linting de [Very Good Analysis][very_good_analysis_link]
- Mantener 100% de cobertura de tests
- Usar Table-Driven Tests para todas las suites de tests
- Documentar todas las APIs públicas con comentarios dart doc
- Usar estructuras de datos inmutables (anotación `@immutable`)
- Manejar errores con el tipo `Result<T, E>` en lugar de excepciones

---

[dart_install_link]: https://dart.dev/get-dart
[github_actions_link]: https://docs.github.com/en/actions/learn-github-actions
[license_badge]: https://img.shields.io/badge/license-MIT-blue.svg
[license_link]: https://opensource.org/licenses/MIT
[very_good_analysis_badge]: https://img.shields.io/badge/style-very_good_analysis-B22C89.svg
[very_good_analysis_link]: https://pub.dev/packages/very_good_analysis
[very_good_coverage_link]: https://github.com/marketplace/actions/very-good-coverage
[very_good_workflows_link]: https://github.com/VeryGoodOpenSource/very_good_workflows
