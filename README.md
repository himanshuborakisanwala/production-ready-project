# ShopEase - Production-Ready E-Commerce Flutter App

A scalable, production-ready e-commerce application built with Flutter, following Clean Architecture principles with Riverpod state management and code generation.

---

## Project Overview

ShopEase is a full-featured e-commerce mobile application demonstrating best practices in Flutter development. It includes authentication, product browsing with search and filtering, cart management, wishlists, order placement, user profiles, and address management — all built on a clean, testable, and maintainable architecture.

The app uses a **mock API interceptor** that simulates real network responses, making it fully runnable without a backend. Swap the mock interceptor for a real API by simply removing `MockInterceptor` from the Dio client configuration.

---

## Features

### Core Features
- **Authentication** — Login, signup, token handling with auth state management
- **Product Listing** — Grid view with pagination (infinite scroll), category filtering, and search
- **Product Details** — Full product page with images, ratings, stock status, and add-to-cart
- **Cart Management** — Add, remove, update quantities, real-time total calculation
- **Wishlist** — Save favorite products, move to cart
- **Order Placement** — Checkout flow with address selection and order confirmation
- **Order History** — View past orders with status tracking and details
- **User Profile** — View and edit profile information
- **Address Management** — CRUD operations for delivery addresses

### Architecture & Technical Features
- **Clean Architecture** — Feature-first + layered (data/domain/presentation)
- **Riverpod Code Generation** — Type-safe providers with `@riverpod` annotations
- **Immutable Models** — Freezed data classes with JSON serialization
- **API Abstraction** — Reusable Dio client with interceptors (auth, logging, mock)
- **Error Handling** — Typed exception hierarchy with Freezed unions
- **Loading/Error/Empty States** — Reusable `AsyncValueWidget` pattern
- **Offline-Safe Architecture** — Graceful error handling for network failures
- **Dependency Injection** — Pure Riverpod-based DI (no external DI container)

---

## Screenshots

> Screenshots will be added once the app is built and running.

| Login | Products | Product Detail | Cart |
|-------|----------|---------------|------|
| ![Login](screenshots/login.png) | ![Products](screenshots/products.png) | ![Detail](screenshots/detail.png) | ![Cart](screenshots/cart.png) |

| Wishlist | Orders | Profile | Checkout |
|----------|--------|---------|----------|
| ![Wishlist](screenshots/wishlist.png) | ![Orders](screenshots/orders.png) | ![Profile](screenshots/profile.png) | ![Checkout](screenshots/checkout.png) |

---

## Tech Stack

| Category | Technology | Version |
|----------|-----------|---------|
| **Framework** | Flutter | SDK ^3.11.4 |
| **State Management** | flutter_riverpod + riverpod_annotation | ^3.3.1 / ^4.0.2 |
| **Code Generation** | riverpod_generator, freezed, json_serializable | Latest |
| **Networking** | Dio | ^5.9.2 |
| **Routing** | go_router | ^15.1.0 |
| **Models** | freezed_annotation + json_annotation | ^3.0.0 / ^4.9.0 |
| **Build** | build_runner | ^2.13.1 |
| **Linting** | flutter_lints + riverpod_lint | ^6.0.0 / ^3.1.3 |
| **Testing** | flutter_test, integration_test, mockito | SDK |

---

## Architecture

The project follows **Clean Architecture** with a **feature-first** organization:

```
┌─────────────────────────────────────────────┐
│                Presentation                  │
│  (Screens, Widgets, Riverpod Providers)      │
├─────────────────────────────────────────────┤
│                  Domain                      │
│  (Repository Interfaces, Use Cases)          │
├─────────────────────────────────────────────┤
│                   Data                       │
│  (Models, Data Sources, Repository Impls)    │
└─────────────────────────────────────────────┘
```

### Layer Responsibilities

- **Presentation** — UI widgets, screens, and Riverpod providers that manage state. Depends on Domain.
- **Domain** — Abstract repository contracts and business logic. Has zero dependencies on Flutter or external packages.
- **Data** — Concrete implementations of repositories, remote data sources (Dio), and Freezed models with JSON serialization.

### Dependency Flow

```
Presentation → Domain ← Data
```

Presentation knows about Domain (repository interfaces). Data implements Domain. Neither Presentation nor Data depend on each other directly — they're connected through Riverpod providers.

---

## Folder Structure

```
lib/
├── main.dart                          # App entry point
├── core/                              # Shared infrastructure
│   ├── constants/
│   │   ├── api_constants.dart         # API endpoints
│   │   └── app_constants.dart         # App-wide constants
│   ├── errors/
│   │   └── app_exception.dart         # Typed error hierarchy (Freezed)
│   ├── network/
│   │   ├── api_response.dart          # Generic API response models
│   │   ├── auth_interceptor.dart      # Adds auth token to requests
│   │   ├── dio_client.dart            # Reusable HTTP client wrapper
│   │   ├── logging_interceptor.dart   # Request/response logging
│   │   └── mock_interceptor.dart      # Mock API for development
│   ├── router/
│   │   └── app_router.dart            # GoRouter configuration
│   ├── theme/
│   │   └── app_theme.dart             # Material 3 theme
│   └── utils/
│       └── extensions.dart            # Context, String, double extensions
├── features/                          # Feature modules
│   ├── auth/
│   │   ├── data/
│   │   │   ├── datasources/           # AuthRemoteDataSource
│   │   │   ├── models/                # UserModel, AuthResponseModel
│   │   │   └── repositories/          # AuthRepositoryImpl
│   │   ├── domain/
│   │   │   └── repositories/          # AuthRepository (abstract)
│   │   └── presentation/
│   │       ├── providers/             # AuthNotifier (Riverpod)
│   │       └── screens/               # LoginScreen, SignupScreen
│   ├── product/
│   │   ├── data/
│   │   │   ├── datasources/           # ProductRemoteDataSource
│   │   │   ├── models/                # ProductModel, CategoryModel
│   │   │   └── repositories/          # ProductRepositoryImpl
│   │   ├── domain/
│   │   │   └── repositories/          # ProductRepository (abstract)
│   │   └── presentation/
│   │       ├── providers/             # ProductListNotifier, etc.
│   │       ├── screens/               # ProductListScreen, ProductDetailScreen
│   │       └── widgets/               # ProductCard
│   ├── cart/
│   │   ├── data/                      # CartItemModel, datasource, repo
│   │   ├── domain/                    # CartRepository (abstract)
│   │   └── presentation/              # CartNotifier, CartScreen
│   ├── wishlist/
│   │   ├── data/                      # WishlistItemModel, datasource, repo
│   │   ├── domain/                    # WishlistRepository (abstract)
│   │   └── presentation/              # WishlistNotifier, WishlistScreen
│   ├── order/
│   │   ├── data/                      # OrderModel, datasource, repo
│   │   ├── domain/                    # OrderRepository (abstract)
│   │   └── presentation/              # OrderProvider, screens (list/detail/checkout)
│   ├── profile/
│   │   ├── data/                      # ProfileRemoteDataSource, repo
│   │   ├── domain/                    # ProfileRepository (abstract)
│   │   └── presentation/              # ProfileProvider, screens
│   └── address/
│       ├── data/                      # AddressModel, datasource, repo
│       ├── domain/                    # AddressRepository (abstract)
│       └── presentation/              # AddressProvider, screens (list/add)
└── shared/                            # Cross-feature shared code
    ├── providers/
    │   └── dio_provider.dart          # Dio + DioClient providers
    └── widgets/
        ├── app_scaffold.dart          # Bottom navigation shell
        └── async_value_widget.dart    # Loading/error/empty state handler

test/
├── widget_test.dart                   # App smoke test
├── core/
│   ├── errors/                        # AppException unit tests
│   └── network/                       # DioClient unit tests
└── features/
    ├── auth/
    │   ├── data/repositories/         # AuthRepository unit tests
    │   └── presentation/screens/      # LoginScreen widget tests
    ├── product/
    │   └── data/repositories/         # ProductRepository unit tests
    └── cart/
        └── data/repositories/         # CartRepository unit tests

integration_test/
└── app_test.dart                      # Full user flow E2E test
```

---

## Setup Instructions

### Prerequisites

- Flutter SDK (^3.11.4) — [Install Flutter](https://docs.flutter.dev/get-started/install)
- Dart SDK (^3.11.4) — Included with Flutter
- An IDE: VS Code, Android Studio, or IntelliJ IDEA

### Step-by-Step Setup

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd production_ready_project
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run code generation**
   ```bash
   dart run build_runner build --delete-conflicting-outputs
   ```
   This generates all `.freezed.dart` and `.g.dart` files required by Freezed, JSON Serializable, and Riverpod Generator.

4. **Run the app**
   ```bash
   flutter run
   ```

### Code Generation (Watch Mode)

During development, use watch mode to auto-regenerate files:
```bash
dart run build_runner watch --delete-conflicting-outputs
```

---

## Running the App

```bash
# Debug mode
flutter run

# Release mode
flutter run --release

# Specific device
flutter run -d chrome    # Web
flutter run -d emulator  # Android emulator
flutter run -d simulator # iOS simulator
```

---

## Running Tests

```bash
# All unit & widget tests
flutter test

# Specific test file
flutter test test/core/errors/app_exception_test.dart

# With coverage
flutter test --coverage

# Integration tests (requires a device/emulator)
flutter test integration_test/app_test.dart
```

---

## API Setup

The app ships with a **MockInterceptor** (`lib/core/network/mock_interceptor.dart`) that simulates all API endpoints with realistic mock data and network delays.

### Switching to a Real API

1. Update `ApiConstants.baseUrl` in `lib/core/constants/api_constants.dart`
2. Remove `MockInterceptor()` from the interceptors list in `lib/shared/providers/dio_provider.dart`
3. That's it — the Dio client, auth interceptor, and logging interceptor will work with any REST API that follows the same response structure

### Expected API Response Format

```json
{
  "success": true,
  "data": { ... },
  "message": "Optional message"
}
```

### Paginated Responses

```json
{
  "success": true,
  "data": {
    "items": [...],
    "page": 1,
    "totalPages": 5,
    "totalItems": 50
  }
}
```

---

## Environment Configuration

The app uses compile-time configuration through constants. For production, update:

| File | What to Change |
|------|---------------|
| `lib/core/constants/api_constants.dart` | `baseUrl` — Point to your real API |
| `lib/shared/providers/dio_provider.dart` | Remove `MockInterceptor()` |
| `lib/core/network/auth_interceptor.dart` | Add token refresh logic if needed |

For more advanced environment handling, consider using `--dart-define` flags:
```bash
flutter run --dart-define=API_URL=https://your-api.com/v1
```

---

## Dependency Explanation

| Package | Purpose |
|---------|---------|
| `flutter_riverpod` | State management — reactive, compile-safe, testable |
| `riverpod_annotation` | Annotations for code-generated providers (`@riverpod`) |
| `riverpod_generator` | Generates provider boilerplate from annotations |
| `riverpod_lint` | Lint rules specific to Riverpod best practices |
| `dio` | HTTP client with interceptor support, timeouts, error handling |
| `go_router` | Declarative routing with redirect guards and deep linking |
| `freezed_annotation` | Annotations for immutable data classes and union types |
| `freezed` | Code generator for Freezed data classes |
| `json_annotation` | Annotations for JSON serialization |
| `json_serializable` | Code generator for `toJson`/`fromJson` |
| `build_runner` | Build system that runs all code generators |
| `flutter_lints` | Official Flutter lint rules |
| `mockito` | Mocking framework for unit tests |

---

## Design Decisions

### Why Riverpod over Provider/BLoC?
- **Compile-safe** — No runtime errors from missing providers
- **Code generation** — Reduces boilerplate with `@riverpod`
- **No BuildContext** — Providers are accessible anywhere
- **Auto-dispose** — Memory management built in
- **Testable** — Providers can be overridden in tests without widgets

### Why Freezed?
- **Immutability** — All models are immutable by default
- **Union types** — Perfect for representing states (loading/error/data)
- **`copyWith`** — Generated deep copy methods
- **JSON support** — Integrated with `json_serializable`
- **Equality** — Value equality out of the box

### Why go_router?
- **Declarative** — Routes defined as data, not imperative navigation
- **Redirect guards** — Auth redirects handled centrally
- **ShellRoute** — Bottom navigation without rebuilding the shell
- **Deep linking** — Built-in support for URL-based navigation

### Why Mock Interceptor instead of a Mock Server?
- **Zero external dependencies** — No mock server to run
- **Dio stays in the loop** — All interceptors, headers, and error handling are exercised
- **One-line swap** — Remove the interceptor to connect to a real API

---

## Scalability Approach

1. **Feature-first structure** — Each feature is self-contained. Adding a new feature means adding a new folder under `features/` without touching existing code.

2. **Abstract repositories** — Domain layer defines contracts. Data layer implements them. Swap implementations (local DB, different API) without changing presentation.

3. **Riverpod DI graph** — Dependencies are wired through providers. Override any provider for testing or different environments.

4. **Pagination built-in** — `ProductListNotifier` demonstrates infinite scroll with `loadMore()`. Apply the same pattern to any list.

5. **Typed error handling** — `AppException` is a sealed class. Add new exception types without breaking existing `switch` expressions (exhaustiveness checking).

---

## Best Practices Used

- **SOLID Principles** — Single responsibility per class, dependency inversion through abstract repositories
- **DRY** — Reusable `AsyncValueWidget`, `DioClient`, extension methods
- **Separation of Concerns** — UI knows nothing about HTTP; data layer knows nothing about widgets
- **Null Safety** — Strict null safety throughout; no `!` operators except after explicit validation
- **Const Constructors** — Used wherever possible for performance
- **Material 3** — Modern Material Design with `ColorScheme.fromSeed`
- **Responsive** — Grid layouts adapt to screen size

---

## Common Pitfalls

| Pitfall | Solution |
|---------|----------|
| Forgetting to run `build_runner` | Always run `dart run build_runner build` after modifying Freezed/Riverpod files |
| Circular provider dependencies | Keep DI graph acyclic; use `ref.read` in callbacks, `ref.watch` in build |
| Stale state after mutations | Call `ref.invalidateSelf()` or `ref.invalidate()` after write operations |
| Memory leaks in notifiers | Use `@riverpod` (auto-dispose by default) instead of `@Riverpod(keepAlive: true)` unless needed |
| Navigation context issues | Use `context.mounted` check after async operations |

---

## Future Improvements

- [ ] Add real backend integration (Firebase, Supabase, or custom REST API)
- [ ] Implement local caching with Hive or Drift
- [ ] Add push notifications (FCM)
- [ ] Implement real-time order tracking with WebSockets
- [ ] Add product reviews and ratings
- [ ] Add payment gateway integration (Stripe, Razorpay)
- [ ] Add dark mode toggle in settings
- [ ] Implement localization (l10n)
- [ ] Add CI/CD pipeline (GitHub Actions)
- [ ] Add Sentry or Crashlytics for error monitoring

---

## Contribution Guide

1. **Fork** the repository
2. **Create** a feature branch: `git checkout -b feature/my-feature`
3. **Follow** the existing architecture pattern (feature-first, clean architecture)
4. **Run** code generation: `dart run build_runner build --delete-conflicting-outputs`
5. **Write tests** for new features (unit + widget minimum)
6. **Run** all tests: `flutter test`
7. **Commit** with conventional commits: `feat:`, `fix:`, `refactor:`, `test:`, `docs:`
8. **Push** and create a Pull Request

### Code Style
- Follow `flutter_lints` and `riverpod_lint` rules
- Use `@riverpod` annotations (not manual provider creation)
- Use Freezed for all data models
- Keep providers in `presentation/providers/`
- Keep screens in `presentation/screens/`

---

## License

This project is licensed under the MIT License.

```
MIT License

Copyright (c) 2026

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
```
