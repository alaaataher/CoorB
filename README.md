Here is a **clean, professional, and complete README.md** tailored exactly for your assessment project.
You can copy-paste it directly into your repository.

---

# 🇺🇳 Countries Explorer – iOS Coding Assessment

A SwiftUI-based iOS application that allows users to search, view, and manage a list of countries using the **REST Countries API**, with GPS auto-detection and offline caching support.

---

## ✨ Overview

This project was developed as part of an **iOS Coding Assessment** to demonstrate:

* Code quality and architecture
* SwiftUI UI/UX skills
* Async networking and data handling
* Location services integration
* Unit testing and clean state management

The app is fully written in **Swift 5.9+** using:

* **SwiftUI**
* **Observation Framework (`@Observable`)**
* **Async/Await**
* **CoreLocation**
* **XCTest**

---

## 🚀 Features

### 🔹 Core Requirements

| Feature                                 | Status |
| --------------------------------------- | ------ |
| Fetch countries from REST Countries API | ✔      |
| Search by country name                  | ✔      |
| Add up to 5 countries to main list      | ✔      |
| Remove a country from the list          | ✔      |
| View capital & currency in detail view  | ✔      |
| Auto-detect user location & add country | ✔      |
| Fallback to default country if denied   | ✔      |
| Unit tests for main logic               | ✔      |


---

## 🧠 Architecture

The project uses a clean, scalable architecture:

```
Domain/
    Entities/
    UseCases/

Presentation/
    ViewModels/
    Views/
    Services/
    Components/
```

### Key Concepts

* **Dependency Injection** for all use cases
* **MVVM** with isolated business logic
* **@Observable** to avoid boilerplate `@Published`
* **MockCountryUseCase** for unit tests
* **LocationManager actor** for safe async location handling

---

## 🧭 Location Handling

* If permission is granted → Detect user's country via reverse-geocoding
* If denied → Default to **"Egypt"**
* Lookup is performed automatically when the app launches

---

## 🧪 Unit Testing

The project includes tests for:

* Fetching country successfully
* Handling duplicate countries
* Enforcing max limit (5 countries)
* Error responses from API
* Removing countries
* State transitions (`loading`, `loaded`, `failure`)

Technologies used:

* `XCTest`
* `async/await` test functions
* `@MainActor` test isolation
* Predicate expectations for async Tasks
* Mock use case (`MockCountryUseCase`)

---

Screens include:

* **Main Countries List**
* **Search & Add Country Screen**
* **Country Details View**

---

## 🌐 API Used

REST Countries API (v2):

```
https://restcountries.com/v2/all
```

Data extracted:

* Name
* Capital
* Currencies
* Region
* Country codes
