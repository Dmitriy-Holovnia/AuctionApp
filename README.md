# 🧾 AuctionApp

A SwiftUI-based demo project simulating a real-time auction with concurrent bidding, a countdown timer, and user interaction.

---

## 🚀 Getting Started

### Prerequisites

- Xcode 15 or newer  
- iOS 17.0+ Simulator or Device  
- Swift 5.9+  

### Running the App

1. Clone the repository:
   ```bash
   git clone https://github.com/yourname/auction-app.git
   ```

2. Open the project in Xcode:
   ```bash
   open AuctionApp.xcodeproj
   ```

3. Select a simulator (e.g. iPhone 15 Pro)

4. Run:
   ```
   ⌘ + R
   ```

---

## 📦 Architecture

This project uses a clean and modular **MVVM + Coordinator** architecture with dependency injection. The core layers include:

- **Model** – simple data and state representations  
- **ViewModel** – business logic and UI state  
- **View** – SwiftUI interface  
- **Coordinator** – responsible for screen flows and navigation  
- **Services** – abstract logic like timers, bidding, etc.

### Why MVVM + Coordinator?

This combination is scalable and production-proven:

- ✅ **Separation of concerns** – UI and logic are decoupled  
- ✅ **Testability** – logic lives in the ViewModel and is easy to cover with unit tests  
- ✅ **Navigation logic** is centralized and reusable via `Coordinator`  
- ✅ **Maintainability** – new flows and features can be added with minimal refactoring  

---

## 🧪 Testing

Core business logic is fully covered with unit tests:

- `BiddingService` tests simulated concurrent bidding  
- `TimerService` ensures countdowns work and respect cancellation  
- All tests use Swift’s modern [`Testing`](https://developer.apple.com/documentation/swift/testing) framework 

To run tests:

```bash
⌘ + U
```

---

## 🧠 Dependency Injection

The project uses [**Swinject**](https://github.com/Swinject/Swinject) to manage dependencies:

- Improves **testability** by decoupling services  
- Enables **mocking** and **service replacement** for future extensions (e.g. socket-driven bidding)  
- Simplifies construction and ownership across Coordinators and ViewModels  

Example:
```swift
container.register(BiddingServiceProtocol.self) { _ in BiddingService() }
```

---

## 📱 Features

- Start a new auction  
- Input name and place a manual bid  
- Real-time countdown timer  
- Auto-bids from simulated users using `AsyncStream`  
- Automatic winner selection when timer ends  
- Alert presentation for success/errors  
- Smooth animations and UI updates  

---

## 📌 Assumptions

- A bid is only valid if it's **greater than** the current winning bid  
- Simulated users bid randomly every 1–2 seconds  
- Auction duration is fixed to 30 seconds  
- Real user can always override simulated bidders if their bid is valid  

---

## ✨ Technologies Used

- ✅ Swift 5.9  
- ✅ SwiftUI  
- ✅ Structured Concurrency (`Task`, `AsyncStream`, `TaskGroup`)  
- ✅ Combine (where applicable)  
- ✅ Swinject  
- ✅ Native `Testing` framework  

---

## 👤 Author

Dmitriy Holovnia  
iOS Engineer
