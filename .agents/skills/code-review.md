# Code Review Guidelines (Senior Swift iOS Developer)

## Checklist

### 1. MVVM & SwiftUI Architecture Compliance
- [ ] SwiftUI `View` structs strictly refrain from making network requests, raw database operations, or complex data manipulation inline.
- [ ] ViewModel classes are annotated with `@Observable` (or conform to `ObservableObject`) and `@MainActor`.
- [ ] UI-related state properties are mutated exclusively on the `@MainActor`.
- [ ] Domain models use value types (`struct`, `enum`) and conform to `Sendable` where applicable.

### 2. Resource & Concurrency Management
- [ ] No retain cycles created: closures capture `[weak self]` when capturing class instances or escaping callbacks.
- [ ] Asynchronous calls use Swift Concurrency (`async/await`, `.task` modifier) instead of legacy completion handlers.
- [ ] `.task` modifier is preferred over `.onAppear { Task { ... } }` to ensure automatic task cancellation when views vanish.
- [ ] Actor boundaries are respected; mutable shared state is isolated using `actor`.

### 3. Error Handling
- [ ] Errors are typed and mapped to domain-specific `Error` enums.
- [ ] `try?` is used sparingly and only when failure details can safely be ignored.
- [ ] Errors are clearly reported to the UI state instead of being swallowed silently.

### 4. Code Style & Quality
- [ ] Follows Swift API Design Guidelines (naming, argument labels).
- [ ] Public API contracts are defined using Swift protocols for decoupling and unit testability.
- [ ] Zero dead code, commented-out code, or unhandled compiler warnings.
