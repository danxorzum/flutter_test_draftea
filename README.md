# Pokemon Test

![coverage][coverage_badge]
[![style: very good analysis][very_good_analysis_badge]][very_good_analysis_link]
[![License: MIT][license_badge]][license_link]

**[English](#english)** | **[Español](#español)**

---

## English

### 📦 Overview

This project is a technical test for **Draftea**, demonstrating a Flutter application with clean architecture, flavors, and automated testing. It showcases best practices in code organization, state management, and continuous integration.

### Author

**Miguel Angel A. Navarro**
GitHub: [@danxorzum](https://github.com/danxorzum)

### ⚠️ Disclaimer

> [!IMPORTANT]
> This repository is a technical test code for the **Draftea** company. Therefore, there is no license, and it will eventually be deleted.

### 🛠 Prerequisites

Before you begin, ensure you have met the following requirements:

#### 1. Flutter SDK

You need to have the latest version of Flutter installed.

*   [Install Flutter on macOS](https://docs.flutter.dev/get-started/install/macos)

To verify your installation, run:

```sh
flutter doctor
```

#### 2. Very Good CLI

This project uses [Very Good CLI](https://pub.dev/packages/very_good_cli) for project structure and testing utilities.

To install it globally:

```sh
dart pub global activate very_good_cli
```

### 🚀 Installation

1.  **Clone the repository:**

    ```sh
    git clone https://github.com/danxorzum/pokemon_test.git
    cd pokemon_test
    ```

2.  **Install dependencies:**

    Run this command in the root directory:

    ```sh
    flutter pub get
    ```

### 📱 Running the App

This project works on iOS, Android, Web, and Windows. It contains 3 flavors:

*   **development**
*   **staging**
*   **production**

To run the desired flavor, use the following commands:

#### Development

```sh
flutter run --flavor development --target lib/main_development.dart
```

#### Staging

```sh
flutter run --flavor staging --target lib/main_staging.dart
```

#### Production

```sh
flutter run --flavor production --target lib/main_production.dart
```

### 🧪 Testing & CI/CD

#### Running Tests

This project enforces **100% code coverage**.

**Run all unit and widget tests with coverage enforcement:**

```sh
very_good test --coverage --min-coverage 100
```

#### Viewing Coverage

To view the generated coverage report (requires `lcov`):

```sh
# Generate Coverage Report
genhtml coverage/lcov.info -o coverage/

# Open Coverage Report
open coverage/index.html
```

#### Continuous Integration

This project leverages **Very Good Pipelines** via GitHub Actions to ensure code quality:

*   **Build**: Ensures the app builds successfully on different platforms.
*   **Semantic Pull Request**: Enforces semantic commit messages.
*   **Spell Check**: Checks for spelling errors in the code and documentation.

You can verify the configuration in `.github/workflows/main.yaml`.

---

## Español

### 📦 Descripción General

Este proyecto es una prueba técnica para **Draftea**, demostrando una aplicación Flutter con arquitectura limpia, sabores (flavors) y pruebas automatizadas. Muestra las mejores prácticas en organización de código, gestión de estado e integración continua.

### Autor

**Miguel Angel A. Navarro**
GitHub: [@danxorzum](https://github.com/danxorzum)

### ⚠️ Aviso

> [!IMPORTANT]
> Este repositorio es un código de prueba técnica para la empresa **Draftea**. Por lo tanto, no hay licencia y eventualmente será eliminado.

### 🛠 Requisitos Previos

Antes de comenzar, asegúrese de cumplir con los siguientes requisitos:

#### 1. Flutter SDK

Necesita tener instalada la última versión de Flutter.

*   [Instalar Flutter en macOS](https://docs.flutter.dev/get-started/install/macos)

Para verificar su instalación, ejecute:

```sh
flutter doctor
```

#### 2. Very Good CLI

Este proyecto utiliza [Very Good CLI](https://pub.dev/packages/very_good_cli) para la estructura del proyecto y utilidades de prueba.

Para instalarlo globalmente:

```sh
dart pub global activate very_good_cli
```

### 🚀 Instalación

1.  **Clonar el repositorio:**

    ```sh
    git clone https://github.com/danxorzum/pokemon_test.git
    cd pokemon_test
    ```

2.  **Instalar dependencias:**

    Ejecute este comando en el directorio raíz:

    ```sh
    flutter pub get
    ```

### 📱 Ejecutar la App

Este proyecto funciona en iOS, Android, Web y Windows. Contiene 3 "sabores" (flavors):

*   **development** (desarrollo)
*   **staging** (pruebas)
*   **production** (producción)

Para ejecutar el sabor deseado, use los siguientes comandos:

#### Desarrollo

```sh
flutter run --flavor development --target lib/main_development.dart
```

#### Pruebas (Staging)

```sh
flutter run --flavor staging --target lib/main_staging.dart
```

#### Producción

```sh
flutter run --flavor production --target lib/main_production.dart
```

### 🧪 Pruebas e Integración Continua

#### Ejecutar Pruebas

Este proyecto fuerza un **100% de cobertura de código**.

**Ejecutar todas las pruebas unitarias y de widgets con validación de cobertura:**

```sh
very_good test --coverage --min-coverage 100
```

#### Ver Cobertura

Para ver el reporte de cobertura generado (requiere `lcov`):

```sh
# Generar Reporte de Cobertura
genhtml coverage/lcov.info -o coverage/

# Abrir Reporte de Cobertura
open coverage/index.html
```

#### Integración Continua

Este proyecto aprovecha **Very Good Pipelines** a través de GitHub Actions para asegurar la calidad del código:

*   **Build**: Asegura que la app compile exitosamente en diferentes plataformas.
*   **Semantic Pull Request**: Habilita mensajes de commit semánticos.
*   **Spell Check**: Verifica errores ortográficos en el código y documentación.

Puede verificar la configuración en `.github/workflows/main.yaml`.

## Arquitectura y Escalabilidad (preguntas)

¿Qué arquitectura/patrón usaste y por qué es adecuado para escalar a un producto real (incluyendo Web)?

Utilicé Clean Architecture estructurada en módulos, complementada con el patrón Proxy para el manejo de caché y GetIt para la inyección de dependencias. Además, implementé Flavors y Localización (Intl) para asegurar escalabilidad y soporte regional. Esta combinación es adecuada porque:

1. Separación de Responsabilidades: Al igual que la arquitectura hexagonal, Clean Architecture abstrae la lógica de negocio de la infraestructura (UI, API, BD), lo cual es crucial para escalar.
2. Patrón Proxy: Facilita la sustitución de implementaciones (como agregar o quitar caché) sin afectar a quien consume los datos, simplificando el testing y el mantenimiento.
3. Inyección de Dependencias (GetIt): Provee un control centralizado y eficiente de las dependencias, permitiendo inyectar mocks fácilmente durante los tests.
4. Gestión de Estado (BLoC/Cubit): Implementé el patrón BLoC, que separa la lógica de presentación de la UI. Esto asegura que el manejo de estado sea consistente y reutilizable independientemente de la plataforma (Móvil o Web).
5. Diseño Atómico (Atomic Design): Para la UI, seguí principios de diseño atómico para crear componentes pequeños, aislados y reutilizables, lo que agiliza el desarrollo de nuevas vistas y simplifica el testing visual.

¿Qué trade-offs tomaste por el timebox de 1 día?

Prioricé la robustez de la lógica de negocio sobre el refinamiento visual extremo.

* Funcionalidad vs. Estética: Es más crítico entregar una funcionalidad core sólida y libre de errores lógicos que una UI perfecta pero vacía. Los errores de dominio son más costosos.
* Testing Estratégico: Me enfoqué en testear las capas de Dominio e Infraestructura (usando TDD), ya que son la base del sistema. Para la UI, confié en pruebas manuales por agilidad, postergando la automatización de tests de widgets para una siguiente iteración.
* Infraestructura: Dejé fuera la configuración de un pipeline completo de CI/CD y reglas de linter excesivamente estrictas para maximizar la velocidad de desarrollo inicial.
* Estrategia de Datos: Opté por una estrategia simple de "Consultar remoto y luego actualizar caché" para asegurar datos frescos, asumiendo el costo de una petición extra en lugar de implementar mecanismos complejos de sincronización o TTL en esta fase.
* Ambientes: A pesar de los atajos, fui estricto con el uso de Flavors (development, staging, production) para garantizar una correcta separación de configuraciones desde el inicio.

Gestión de estado y side-effects: Describe tu flujo "UI → estado → datos" y cómo evitas acoplamiento entre capas.

Utilizo un enfoque declarativo y funcional:

* Manejo de Errores: Uso sealed classes y tipos Result (estilo funcional) para manejar errores de forma explícita, evitando bloques try-catch genéricos que pueden ocultar problemas. Esto facilita mapear errores a mensajes de UI (localización) de forma segura.
* Desacoplamiento UI-Lógica: La UI interactúa exclusivamente con los Cubits/BLoC. Los widgets no contienen lógica de negocio compleja; solo renderizan estados y despachan eventos.
* Inyección de Dependencias: Los Cubits se inicializan con sus Casos de Uso a través de GetIt, desconociendo totalmente la implementación de los repositorios o fuentes de datos.
* Flujo de Datos:
    1. UI: El Widget llama al Cubit.
    2. Cubit: Ejecuta el Caso de Uso (Domain).
    3. Repositorio: El Caso de Uso llama al Repositorio (interfaz).
    4. Infraestructura: El patrón Proxy envuelve al repositorio; intercepta la llamada y gestiona si se retorna data del caché o se delega la petición al repositorio remoto.
    5. Entidades: Los datos regresan como entidades inmutables (usando Freezed) a través de las capas hasta la UI.

Offline y caché: Explica tu estrategia de persistencia: qué guardas, cómo versionas/invalidas, cómo resuelves conflictos entre "dato cacheado" y "dato remoto".

Para el detalle de los Pokémon, priorizo la consistencia de los datos remotos ("Network First").

* Estrategia: Primero intento obtener la data más actualizada del backend. Si la petición es exitosa, muestro la data y actualizo el caché silenciosamente. Si falla (offline), recurro al caché local.
* Invalidación: Dado que la información de una Pokédex cambia muy poco, omití una implementación compleja de TTL (Time-To-Live). La actualización se da naturalmente en cada consulta exitosa ("Stale-While-Revalidate" manual).
* Conflictos: Si hay un error al escribir en caché (e.g., disco lleno), el fallo se captura silenciosamente para no interrumpir la experiencia del usuario, y se reintentará en la siguiente operación.

Flutter Web: ¿Qué decisiones tomaste para que la experiencia en Web sea buena (responsive, navegación, performance, interacción tipo desktop)? ¿Qué limitaciones tuviste/anticipas y cómo las mitigarías?

* UI Responsiva: Utilicé Material 3 y LayoutBuilder para adaptar el diseño al tamaño de la ventana disponible, no solo al tipo de dispositivo. Esto asegura que la app se vea bien en navegador de escritorio o móvil.
* Adaptaciones Específicas: Manejé casos puntuales como la visibilidad de ciertos controles (botones de navegación en carrusel) usando banderas como kIsWeb o constraints de ancho máximo para evitar que el contenido se estire demasiado en pantallas anchas.
* Limitaciones/Seguridad: Una limitación crítica en Web es la exposición de secretos. No se deben inyectar variables de entorno (API Keys) directamente en el build client-side. La mitigación correcta para un producto real sería usar un backend intermedio (BFF) o inyectar la configuración desde un endpoint seguro en tiempo de ejecución, nunca empaquetarla en el JS.

Calidad: Menciona 3 decisiones de "código limpio" aplicadas (con ejemplo puntual del repo).

1. Clean Architecture Modular: Uso de Clean Architecture organizada en módulos (packages/domain, packages/data, lib/presentation). Esto permite desarrollar y testear la lógica sin depender del framework o la UI.
2. Patrón Proxy para Caché: El uso de CachePokemonsProxyRepository permite añadir persistencia sin tocar una sola línea del DioPokemonsRepository original ni de la lógica de dominio, cumpliendo el Principio de Abierto/Cerrado (OCP).
3. Inyección de Dependencias (GetIt): Facilita enormemente el testing. Por ejemplo, puedo inyectar un repositorio mock en los tests de integración de la UI o cambiar de SharedPreferences a otra solución de almacenamiento solo cambiando la configuración en el contenedor de dependencias, sin refactorizar el código cliente.

Testing: ¿Qué testeaste y por qué? Si no alcanzaste, ¿qué tests agregarías primero (prioridad) y qué asegurarían?

* Lo realizado: Testeé exhaustivamente las capas de Dominio y Data (Infraestructura). Usé un enfoque cercano a TDD para asegurar que las reglas de negocio y el parseo de datos fueran correctos desde la base. Utilicé fixtures para simular respuestas de API.
* Prioridades siguientes:
    1. Fixtures: Completar la implementación de fixtures pendientes antes de avanzar a otras capas.
    2. Widget Tests: Agregar pruebas de UI para validar renderizado de estados.
    3. Integration Tests: Evaluar su incorporación solo si es estrictamente necesario, sin comprometerse de inmediato.

Git: ¿Cómo estructuraste tus commits (granularidad, mensajes, convención) para facilitar review y mantenimiento?

Prefiero trabajar con Trunk-Based Development para mantener un ritmo de integración continua y evitar "merge hells".
* Granularidad: Busco commits atómicos y pequeños que cumplan una tarea específica y aseguren que el código compile y pase los tests.
* Convención: Aunque en este timebox no fui estricto con un pipeline, idealmente uso Conventional Commits (e.g., feat:, fix:, refactor:) para que el historial sea legible. Esto facilita la revisión de código y el rastreo de cambios.

Pendientes: ¿Qué dejaste fuera? Lista priorizada (top 3-5) con cómo lo implementarías

1. Completar Testing: Finalizar fixtures y agregar Widget tests; evaluar tests de integración si aporta valor.
2. Documentación y Pulido UI: Mejorar la documentación del código (Dartdoc), añadir iconos personalizados, Splash Screen y refinar transiciones.
3. CI/CD: Respetar y ajustar los flujos de Very Good Workflows ya existentes, que actualmente no se siguen con rigurosidad.
4. Logging y Monitoreo: Integrar Sentry o una herramienta similar para rastreo de errores en producción.
5. Feature Flags: Implementar un servicio de configuración remota para activar/desactivar funcionalidades sin redesplegar.


[coverage_badge]: coverage_badge.svg
[flutter_localizations_link]: https://api.flutter.dev/flutter/flutter_localizations/flutter_localizations-library.html
[internationalization_link]: https://flutter.dev/docs/development/accessibility-and-localization/internationalization
[license_badge]: https://img.shields.io/badge/license-MIT-blue.svg
[license_link]: https://opensource.org/licenses/MIT
[very_good_analysis_badge]: https://img.shields.io/badge/style-very_good_analysis-B22C89.svg
[very_good_analysis_link]: https://pub.dev/packages/very_good_analysis
[very_good_cli_link]: https://github.com/VeryGoodOpenSource/very_good_cli
