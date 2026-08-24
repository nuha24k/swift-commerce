# Performance Optimization Guidelines

## Rules for Senior Swift iOS Developers

1. **Minimize SwiftUI Re-evaluations**:
   - Leverage fine-grained tracking offered by Swift 5.9+ `@Observable` macro (only views reading specific properties re-render when those properties change).
   - Use `LazyVStack` and `LazyHStack` for dynamic list layouts.
   - Assign stable identifiers (`id: \.id`) to items inside `ForEach`.
2. **Swift Concurrency Optimization**:
   - Ensure UI operations execute strictly on `@MainActor`.
   - Offload heavy data parsing, JSON decoding, or cryptography to background contexts (`Task.detached` or dedicated `actor` instances).
3. **Memory & Asset Efficiency**:
   - Cache remote images effectively (`AsyncImage` or third-party image caching frameworks like Kingfisher/Nuke).
   - Cancel active `Task` objects when views disappear (handled automatically by `.task` view modifier).
   - Avoid creating large temporary arrays or duplicate objects during collection processing.
