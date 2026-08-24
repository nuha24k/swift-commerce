# Feature Workflow (SwiftUI + MVVM + Clean Architecture)

## Standard Workflow Steps

1. **Requirements & Domain Modeling**:
   - Define domain entities (`struct`, `enum`) adhering to `Sendable` and `Equatable`.
   - Define custom `Error` enums for domain-specific failure cases.
   - Define Repository protocol interfaces in the Domain layer.

2. **Data Sources & Repository Layer**:
   - Implement low-level data sources (`URLSession` API calls, SwiftData / CoreData operations, Keychain access).
   - Implement concrete Repository types conforming to Domain protocols.
   - Handle error mapping from low-level system errors to domain `Error` types.

3. **ViewModel Layer**:
   - Create an `@Observable` class marked with `@MainActor`.
   - Define state representation (e.g., `enum ViewState<T>: Sendable { case idle, loading, success(T), failure(Error) }`).
   - Implement asynchronous methods using Swift Concurrency (`async/await`, `Task`).

4. **UI Layer (SwiftUI)**:
   - Build modular, declarative SwiftUI views.
   - Inject ViewModel using `@State`, `@Bindable`, or Environment.
   - Handle loading, content, and error states seamlessly.
   - Trigger async fetch operations using `.task { await viewModel.fetchData() }`.

5. **Testing & Verification**:
   - Write unit tests using **Swift Testing** (`@Test`, `#expect`) or **XCTest**.
   - Test happy paths, failure cases, and state transitions on ViewModels.
   - Verify UI layout and interaction behavior using Xcode Previews.
