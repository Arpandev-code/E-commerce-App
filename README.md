# E-Commerce App - Flutter BLoC Architecture

A production-ready Flutter E-Commerce application built with **Clean Architecture** and **BLoC pattern**.

## 🏗️ Architecture

This project follows **Feature-First Clean Architecture** with three distinct layers:

```
📦 lib/
├── 🎨 app/                    # App configuration & routing
├── ⚙️ core/                   # Core infrastructure  
│   ├── config/                # API & app configuration
│   ├── constants/             # App-wide constants
│   ├── network/               # Dio client & interceptors
│   ├── errors/                # Error handling
│   ├── utils/                 # Utilities
│   └── di/                    # Dependency injection
│
├── 🧩 common/                 # Shared components
│   ├── themes/                # Colors, text styles, dimensions
│   ├── widgets/               # Reusable widgets (Buttons, Cards, Inputs, etc.)
│   └── extensions/            # Dart extensions
│
└── 🚀 features/               # Feature modules
    ├── main/                  # Main App Shell (Bottom Navigation)
    │   └── ui/                # MainScreen, Placeholder Screens
    │
    ├── products/              # Product listing & details
    │   ├── data/              # Models, datasources, repositories
    │   ├── domain/            # Entities, repository interfaces, usecases
    │   └── presentation/      # BLoC, pages, widgets
    │
    ├── cart/                  # Shopping cart
    │   ├── data/              # Cart Repository, Models
    │   ├── domain/            # Cart Entities
    │   └── presentation/      # CartScreen, CartBloc, Widgets
    │       ├── bloc/          # CartBloc (Events, States)
    │       ├── ui/            # CartScreen
    │       └── widgets/       # Cart-specific widgets (Headers, Items, Location)
    │
    └── home/                  # Home screen
        ├── data/
        ├── domain/
        └── presentation/
```

## ✨ Features

- ✅ **Product Listing** with pagination
- ✅ **Search** functionality with debouncing
- ✅ **Sort & Filter** products
- ✅ **Product Details** with image carousel
- ✅ **Shopping Cart** with quantity management
- ✅ **Shimmer Loading** effects
- ✅ **Cached Network Images**
- ✅ **Error Handling** with retry
- ✅ **Responsive Design**
- ✅ **Center-Docked Bottom Navigation** with Floating Action Button

## 🛠️ Tech Stack

| Category | Technology |
|----------|-----------|
| **State Management** | flutter_bloc, get (navigation) |
| **Networking** | dio, connectivity_plus |
| **Storage** | shared_preferences |
| **Caching** | cached_network_image |




### BLoC Pattern

**Products BLoC:**
- Events: `LoadProducts`, `LoadMoreProducts`, `SearchProducts`, `SortProducts`, `FilterProducts`
- States: `Initial`, `Loading`, `Loaded`, `LoadingMore`, `Error`, `Empty`

**Cart BLoC:**
- Events: `CartStarted`, `CartItemAdded`, `CartItemRemoved`, `CartItemQuantityChanged`, `CartToggleSelectItem`, `CartToggleSelectAll`, `CartClearEvent`
- States: `CartInitial`, `CartLoading`, `CartFetchingSuccessfulState`, `CartErrorState`

## 🚀 Getting Started

### Prerequisites

- Flutter SDK: `>=3.10.8`
- Dart SDK: Latest

### Installation

1. **Clone the repository**
```bash
git clone <your-repo-url>
cd ecommerce_app
```

2. **Install dependencies**
```bash
flutter pub get
```

3. **Run the app**
```bash
flutter run
```

## 📡 API Integration

- **Base URL**: `https://dummyjson.com`
- **Products**: `/products`
- **Search**: `/products/search?q={query}`


## 🧪 Testing

```bash
# Run all tests
flutter test

# Run with coverage
flutter test --coverage
```

## 📝 Key Files

| File | Purpose |
|------|---------|
| `lib/main.dart` | App entry point with DI setup |
| `lib/core/di/injection_container.dart` | Dependency injection configuration |
| `lib/features/main/ui/main_screen.dart` | Main application shell with Bottom Navigation |
| `lib/common/themes/app_theme.dart` | Theme configuration |

## 🎨 Design Patterns

- ✅ **Repository Pattern**: Abstract data sources
- ✅ **Dependency Injection**: Decoupled architecture
- ✅ **BLoC Pattern**: Predictable state management
- ✅ **Clean Architecture**: Separation of concerns

## 📚 Project Principles

- **DRY** (Don't Repeat Yourself)
- **SOLID** Principles
- **Clean Code**
- **Testability**
- **Scalability**

## 👨‍💻 Development Workflow

1. Create feature branch
2. Implement feature following clean architecture
3. Write BLoC tests
4. Create pull request
5. Code review
6. Merge to main

## 📄 License

This project is for assignment purposes.

---

**Built with ❤️ using Flutter & BLoC**
