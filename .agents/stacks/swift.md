# Swift iOS Tech Stack Guidelines

## Core Tech Stack & Dependencies

- **Language**: Swift (Swift 5.9+ / Swift 6 mode with strict concurrency checking).
- **UI Framework**: SwiftUI (declarative layout, navigation, and state bindings; UIKit integration via `UIViewRepresentable` when required).
- **State Management & Concurrency**:
  - `@Observable` macro (iOS 17+) or `ObservableObject` / `@Published` (iOS 13-16 support).
  - Swift Concurrency (`async/await`, `Task`, `@MainActor`, `Actor`, `AsyncSequence`).
- **Immutability & Data Modeling**: Swift `struct` and `enum` types with value semantics, conforming to `Codable`, `Equatable`, `Sendable`, and `Hashable`.
- **Dependency Injection**: Protocol-Oriented Architecture with Initializer Injection, Swift Environment, or DI libraries (Factory / Dependencies).
- **Networking & API**: `URLSession` with `async/await` abstractions, custom `URLProtocol` / interceptors, or Alamofire / Moya.
- **Local Persistence & Storage**:
  - `SwiftData` or `Core Data` for relational persistence.
  - `Keychain` (via `Security` framework or `KeychainAccess`) for sensitive credentials/tokens.
  - `UserDefaults` / `@AppStorage` for lightweight user preferences.
- **Hardware & Platform Services**: CoreLocation, AVFoundation, UserNotifications, LocalAuthentication encapsulated inside specialized protocol-backed Service adapters.
- **Testing**: Swift Testing framework (`import Testing`, `@Test`, `#expect`) & `XCTest`.

## Layer Responsibilities (MVVM + Clean Architecture)

```
       [ View Layer (SwiftUI) ]
      (Declarative Views, @State, @Bindable)
                 │
                 ▼ (User Interactions / Intent Calls)
      [ ViewModel Layer (@MainActor @Observable) ] ◄── Triggers Reactive UI Updates
     (Presentation Logic, Async Tasks)
                 │
                 ▼ (Calls Domain Protocols / Repositories)
        [ Domain / Data Layer ]
  (Entities, Use Cases, Repository Protocols, API/Storage Data Sources)
```

### 1. View (UI Layer)
- Declarative SwiftUI `View` structs.
- Strictly presentation-focused. No direct database, HTTP requests, or complex data transformations inside views.
- Bind to `@Observable` ViewModels using `@State`, `@Bindable`, or `Environment`.
- Trigger asynchronous actions safely inside `.task { ... }` modifier (which handles automatic Task cancellation on view disappear).

### 2. ViewModel Layer
- Class marked with `@MainActor` and annotated with `@Observable`.
- Exposes observable properties representing current UI state (e.g. `state: ViewState<Data>`).
- Encapsulates UI business logic, processes user input, and manages `Task` lifecycles.
- Decoupled from SwiftUI components — never import UI layout code into ViewModels.

### 3. Domain & Data Layer
- **Entities**: Structs and Enums representing fundamental business models (`Sendable`, `Equatable`).
- **Repository Protocols**: Abstract contracts defined in the Domain layer (`protocol UserRepository: Sendable`).
- **Repository Implementations**: Concrete implementations mapping remote Data Sources and local persistence to domain entities.
- **Data Sources**: `URLSession` API clients, database context wrappers, or platform service adaptors.
