# Debugging Guidelines (Senior Swift iOS Developer)

## Steps & Techniques

### 1. Unified Logging with OSLog / Logger
- Use Apple's `os.Logger` for high-performance, structured logging categorizing subsystem and category.
```swift
import os

extension Logger {
    private static var subsystem = Bundle.main.bundleIdentifier ?? "com.app"
    static let network = Logger(subsystem: subsystem, category: "network")
    static let viewModel = Logger(subsystem: subsystem, category: "viewModel")
}

// Usage
Logger.viewModel.debug("Fetching profile for user ID: \(userID)")
Logger.network.error("HTTP request failed with status code: \(statusCode)")
```

### 2. Diagnostics & Tools
- **Xcode Instruments**:
  - **Time Profiler**: Diagnose CPU bottlenecks and main thread hitches.
  - **Leaks & Allocations**: Detect memory leaks and retain cycles.
  - **Swift Concurrency**: Inspect Task creation, actor contention, and thread suspension.
- **Xcode Memory Graph Debugger**: Inspect active instances and reference graphs to uncover non-weak reference cycles.
- **Network Tracing**: Utilize `URLSessionDataDelegate` metrics or external proxy tools (Charles / Proxyman / Wireshark) for HTTP payload inspection.
- **SwiftUI Previews**: Use `#Preview` macro with mock repository implementations to debug view states instantly in Xcode.
