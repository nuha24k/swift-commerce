# Coding Guidelines (Senior Swift iOS Developer)

## Rules & Standards

### 1. Naming Conventions
- Types (Classes, Structs, Enums, Protocols): `UpperCamelCase` (e.g., `UserProfileViewModel`, `FetchUserUseCaseProtocol`).
- Functions and Properties: `lowerCamelCase` (e.g., `fetchUserProfile()`, `isLoading`).
- Enum Cases: `lowerCamelCase` (e.g., `.loading`, `.success(let data)`).
- Protocols: Use descriptive nouns (`UserRepository`) or adjectives (`Fetchable`, `Sendable`).

### 2. ViewModel & State Implementation Structure

```swift
import Foundation
import Observation

// Domain Entity
struct UserProfile: Identifiable, Equatable, Sendable {
    let id: String
    let name: String
    let email: String
}

// View State
enum ProfileViewState: Equatable, Sendable {
    case idle
    case loading
    case success(UserProfile)
    case failure(String)
}

// ViewModel
@Observable
@MainActor
final class ProfileViewModel {
    private(set) var state: ProfileViewState = .idle
    private let repository: UserRepositoryProtocol
    
    init(repository: UserRepositoryProtocol) {
        self.repository = repository
    }
    
    func fetchProfile() async {
        state = .loading
        do {
            let profile = try await repository.getUserProfile()
            state = .success(profile)
        } catch {
            state = .failure(error.localizedDescription)
        }
    }
}
```

### 3. SwiftUI View Guidelines
- Prefer small, extracted child views or `@ViewBuilder` helper properties over massive monolithic view bodies.
- Use `@Bindable` when creating bindings from `@Observable` ViewModels.
- Use `.task` modifier for lifecycle-managed async operations.

```swift
import SwiftUI

struct ProfileView: View {
    @State var viewModel: ProfileViewModel
    
    var body: some View {
        Group {
            switch viewModel.state {
            case .idle, .loading:
                ProgressView("Loading Profile...")
            case .success(let profile):
                VStack(alignment: .leading, spacing: 8) {
                    Text(profile.name)
                        .font(.title)
                    Text(profile.email)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
            case .failure(let message):
                ContentUnavailableView("Error", systemImage: "exclamationmark.triangle", description: Text(message))
            }
        }
        .task {
            await viewModel.fetchProfile()
        }
    }
}
```
