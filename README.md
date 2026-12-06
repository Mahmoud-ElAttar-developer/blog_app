# ✍️ Blog App - Clean Architecture & Offline-First Full-Stack App

**Blog App** is an enterprise-grade, offline-first mobile blogging platform built with **Flutter**. Designed around **Clean Architecture** and **SOLID principles**, it seamlessly integrates **Supabase** for cloud authentication and database storage, **Hive** for local caching, **BLoC** for state management, and **GetIt** for dependency injection.

---

## 🏗️ Architecture & Project Structure

The project follows strict **Clean Architecture** separated into `core` utilities and feature-based modules (`auth` & `blog`), each divided into three distinct layers:

- **Domain Layer:** Entities, UseCases (`core/usecase`), and Abstract Repository contracts.
- **Data Layer:** Models, Remote Data Sources (Supabase), Local Data Sources (Hive), and Repository implementations.
- **Presentation Layer:** BLoCs, States, Events, Pages, and reusable Widgets.

```text
lib/
├── core/
│   ├── common/
│   ├── error/
│   ├── network/        # Internet connection checker
│   ├── routes/         # GoRouter configuration
│   ├── secrets/
│   ├── theme/
│   ├── usecase/
│   └── utils/
├── features/
│   ├── auth/           # data, domain, presentation
│   └── blog/           # data, domain, presentation
├── init_dependencies.dart
└── main.dart
```

---

## ✨ Key Features

- **🔐 Authentication Flow:** Complete user registration, login, and session persistence powered by **Supabase Auth**.
- **📝 Create & Read Blogs:** Publish rich blog posts with cover images (`image_picker` + `dotted_border`) and unique identifiers (`uuid`).
- **📶 Offline-First Support:** Automatically detects network availability via `internet_connection_checker_plus` and caches blog posts locally using **Hive** (`hive` & `path_provider`).
- **🛡️ Functional Error Handling:** Uses `fpdart` (`Either<Failure, Type>`) for clean, predictable error propagation across layers.
- **💉 Dependency Injection:** Decoupled service locator setup powered by `get_it`.
- **🧭 Declarative Routing & Sharing:** Type-safe navigation with `go_router` and native article sharing via `share_plus`.

---

## 🛠️ Tech Stack & Packages

- **Framework:** Flutter & Dart
- **Architecture & DI:** Clean Architecture, `get_it`, `fpdart`
- **State Management:** `flutter_bloc`, `bloc`
- **Backend & Cloud:** `supabase_flutter`
- **Local Storage & Network:** `hive`, `path_provider`, `internet_connection_checker_plus`
- **Navigation & UI:** `go_router`, `image_picker`, `dotted_border`, `share_plus`, `intl`, `gap`

---

## 🚀 Getting Started

1. **Clone the repository:**
   ```bash
   git clone https://github.com
   ```
2. **Install dependencies:**
   ```bash
   flutter pub get
   ```
3. **Configure Secrets:**
   Add your Supabase URL and Anon Key inside `lib/core/secrets/`.
4. **Run the app:**
   ```bash
   flutter run
   ```
