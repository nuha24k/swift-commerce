# Refactoring Workflow (SwiftUI + MVVM)

## Refactoring Guidelines

1. **Isolate Changes**:
   - Refactor code layer by layer: Data Sources -> Repositories -> ViewModels -> SwiftUI Views.
   - Maintain unit test coverage before and after refactoring to prevent regressions.

2. **Decouple Legacy Code**:
   - Extract inline business logic and networking calls out of legacy SwiftUI views or UIKit ViewControllers into `@Observable` ViewModels.
   - Replace direct singleton usages with protocol-based dependency injection.
   - Convert completion-handler based async methods to modern Swift Concurrency (`async/await`).

3. **Concurrency & Memory Safety**:
   - Check strict concurrency warnings (Swift 6 mode) and annotate main-thread UI handlers with `@MainActor`.
   - Audit closure capture lists for potential retain cycles (e.g. `[weak self]` in closures, delegate references).

4. **Verification**:
   - Run Swift Testing / XCTest test suites (`cmd+U` in Xcode or `swift test` via CLI).
   - Inspect memory graphs in Xcode to verify zero memory leaks or abandoned ViewModel instances.
