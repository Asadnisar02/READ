# My Book App Project

Welcome to **My Book App Project**, a SwiftUI-powered exploration of beautiful book browsing. The goal of the app is simple: offer a calm, modern reading companion that lets you discover fresh titles, queue up audiobooks, and search the Open Library catalog without leaving your couch.

## ✨ Features

- **Home hub** – A card-based hero feed highlighting free picks and new releases, complete with friendly progress badges.
- **Library at a glance** – Placeholder tabs for Library, Book Store, and Audiobooks ready to be fleshed out as the product grows.
- **Powerful search** – Real-time suggestions, trending chips, and asynchronous Open Library results with cover art, authors, and metadata.
- **Reusable SwiftUI components** – Modular cards, headers, chips, and rows make it easy to iterate on the UI.

## 🏗 Architecture

Everything lives in a lightweight root-level structure to keep the project approachable:

```
My Book App Project/
├── HomeView.swift
├── HomeViewModel.swift
├── HomeSection.swift      # Featured books + preview data
├── NetworkManager.swift   # Async/await Open Library fetching
├── SearchView.swift
├── SearchViewModel.swift
├── SearchResult*.swift    # Models + UI for results
└── ...other tab views
```

The app leans on SwiftUI’s `NavigationStack`, `TabView`, and concurrency-friendly `@StateObject` / `@MainActor` patterns so state stays predictable and the UI remains buttery-smooth.

## 🚀 Getting Started

1. Open `My Book App Project.xcodeproj` in Xcode 15+.
2. Select an iOS 17 simulator (or your device) and run.
3. Explore the Home tab and try a search—keywords like “dystopian” or “self help” return real Open Library data.

> **Tip:** The Search tab requires network access. If you’re on a simulator without Wi-Fi, connect to a network or test on a device.

## 🤝 Contributing & Next Steps

- Hook the Library, Book Store, and Audiobooks tabs into real data.
- Add persistence for completed books and weekly goals.
- Introduce accessibility snapshots to ensure large-type and VoiceOver friendliness.

Feel free to fork, tweak, or reach out if you turn this into your own reading companion. Happy building—and even happier reading! 📚


