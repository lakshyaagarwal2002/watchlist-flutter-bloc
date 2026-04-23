# 021 Trade Watchlist Assignment

A high-performance, maintainable Flutter application demonstrating a stock watchlist with drag-and-drop reordering capabilities. This project was developed as a technical assessment for the Flutter Developer role at **021 Trade**.

## 🚀 Features
- **BLoC Architecture**: Ensures a strict separation of concerns between business logic and UI.
- **Interactive Reordering**: Smooth drag-and-drop functionality using `ReorderableListView`.
- **Type Safety**: Fully typed models and states for robust error handling.
- **Immutable State**: Leverages the `equatable` package for optimized widget rebuilds and performance.
- **Clean UI**: Minimalist and responsive design inspired by modern trading platforms.

## 🏗️ Project Structure
The project follows a modular directory structure to ensure scalability:

```text
lib/
 ┣ bloc/          # Business Logic Components (Events, States, Bloc)
 ┣ models/        # Data models and entities
 ┣ screens/       # UI layer / Presentation widgets
 ┗ main.dart      # Application entry point & dependency injection