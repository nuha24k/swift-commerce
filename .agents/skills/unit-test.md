# Swift Unit Testing Guidelines

A standard guide for writing, organizing, reviewing, and maintaining unit tests across Swift iOS projects using both the modern **Swift Testing** framework (`import Testing`) and **XCTest**.

---

## 1. Testing Principles

Unit tests should focus on **behavior**, not implementation details.

Prioritize tests that verify:
* Expected behavior under normal conditions (happy path).
* Failure and error handling (`throws` or `Result`).
* Edge cases and boundary conditions.
* State transitions in `@Observable` ViewModels.
* Interactions with protocol-based dependencies.

A good unit test should be:
1. **Independent** — execution order does not affect outcome.
2. **Deterministic** — produces identical results across runs.
3. **Fast** — eliminates I/O, network latency, and real database writes.
4. **Readable** — clearly states expectations.
5. **Focused** — tests one single behavior per scenario.

---

## 2. Test Structure & Naming

Mirror the application structure inside your test target:

```text
AppTarget/
├── Domain/
│   ├── UserProfile.swift
│   └── UserRepositoryProtocol.swift
└── Presentation/
    └── ProfileViewModel.swift

AppTargetTests/
├── Domain/
│   └── UserProfileTests.swift
└── Presentation/
    └── ProfileViewModelTests.swift
```

---

## 3. Writing Tests with Swift Testing Framework (iOS 18+ / Swift 6)

The modern Swift Testing framework replaces boilerplate with expressive macros (`@Test`, `#expect`, `@Suite`).

### Example ViewModel Test (Swift Testing)

```swift
import Testing
@testable import AppTarget

@Suite("ProfileViewModel Tests")
@MainActor
struct ProfileViewModelTests {

    @Test("fetchProfile sets state to success when repository succeeds")
    func fetchProfileSuccess() async throws {
        // Arrange
        let expectedProfile = UserProfile(id: "1", name: "John Doe", email: "john@example.com")
        let mockRepository = MockUserRepository(result: .success(expectedProfile))
        let viewModel = ProfileViewModel(repository: mockRepository)
        
        // Act
        await viewModel.fetchProfile()
        
        // Assert
        #expect(viewModel.state == .success(expectedProfile))
    }

    @Test("fetchProfile sets state to failure when repository throws error")
    func fetchProfileFailure() async throws {
        // Arrange
        let mockRepository = MockUserRepository(result: .failure(NetworkError.notFound))
        let viewModel = ProfileViewModel(repository: mockRepository)
        
        // Act
        await viewModel.fetchProfile()
        
        // Assert
        if case .failure(let message) = viewModel.state {
            #expect(!message.isEmpty)
        } else {
            Issue.record("Expected failure state but got \(viewModel.state)")
        }
    }
}
```

---

## 4. Writing Tests with XCTest Framework

For projects supporting older iOS targets or existing XCTest suites:

```swift
import XCTest
@testable import AppTarget

@MainActor
final class ProfileViewModelXCTests: XCTestCase {
    
    func test_fetchProfile_shouldSetSuccessState_whenRepositorySucceeds() async {
        // Arrange
        let expectedProfile = UserProfile(id: "1", name: "John Doe", email: "john@example.com")
        let mockRepository = MockUserRepository(result: .success(expectedProfile))
        let viewModel = ProfileViewModel(repository: mockRepository)
        
        // Act
        await viewModel.fetchProfile()
        
        // Assert
        XCTAssertEqual(viewModel.state, .success(expectedProfile))
    }
}
```

---

## 5. Mocking Dependencies using Protocols

Create thread-safe, explicit mocks conforming to your domain protocols:

```swift
final class MockUserRepository: UserRepositoryProtocol, Sendable {
    private let result: Result<UserProfile, Error>
    
    init(result: Result<UserProfile, Error>) {
        self.result = result
    }
    
    func getUserProfile() async throws -> UserProfile {
        try result.get()
    }
}
```

---

## 6. Testing Async Code & MainActor ViewModels

- Always annotate test methods or suites testing ViewModels with `@MainActor`.
- Await async methods directly (`await viewModel.fetchProfile()`).
- Avoid arbitrary delays (`Task.sleep` or `XCTWaiter`) — rely on structured concurrency and protocol stubs.
