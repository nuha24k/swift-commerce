# Architecture Guidelines (SwiftUI + MVVM + Clean Architecture)

## Design Pattern Guidelines

### 1. Model-View-ViewModel (MVVM) with Swift Concurrency
- **View**: Declarative SwiftUI components rendering UI based on state exposed by the ViewModel. Sends user intents/actions to the ViewModel.
- **ViewModel**: Class annotated with `@Observable` and `@MainActor`. Encapsulates presentation state, executes business logic, invokes use cases/repositories via `async/await`, and updates reactive properties.
- **Model / Domain**: Pure Swift `struct` entities, value types, and business rules.

### 2. Layered Project Structure
- **App & DI**: `App/` (App entry point, Dependency Container / Factory setup).
- **Presentation**: `Presentation/` (SwiftUI Views, ViewModels, UI Components, ViewStates).
- **Domain**: `Domain/` (Entities, UseCases/Interactors, Repository Protocols, Error Types).
- **Data**: `Data/` (Repository Implementations, DTO Models, API Data Sources, Database Contexts).

### 3. State Management Best Practices
- Represent complex view states using explicit `enum` types:
  ```swift
  enum ViewState<Value: Sendable>: Sendable {
      case idle
      case loading
      case success(Value)
      case failure(String)
  }
  ```
- Keep state properties immutable where possible. Mutate state properties only on the `@MainActor`.
- Use `@Bindable` when exposing bindings from `@Observable` ViewModels to SwiftUI controls (`TextField`, `Toggle`, `Picker`).

### 4. Protocol-Oriented Integration
- Abstract all external services (APIs, Databases, Device Sensors, Keychain) behind protocol definitions in the Domain layer.
- Inject concrete data sources into Repository implementations.
- ViewModels consume Repository protocols, enabling seamless mocking during unit testing.
