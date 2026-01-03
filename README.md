# NewsExplorerApp-Test

A scalable and maintainable **News Explorer iOS application** built using **UIKit** and **MVVM architecture**, consuming the **NewsAPI** to fetch and display news articles.
This project is developed as part of an **iOS technical assessment** with a focus on clean architecture, separation of concerns, and best practices.

---

## 📱 App Overview

The News Explorer app allows users to:

* Fetch news articles related to **Apple**
* View articles in a **table view**
* Search articles by **author**
* Display article details such as title, description, image, publish date, and content
* Handle API errors gracefully
* Table view cell action open url

The app is designed to be **scalable**, **testable**, and **easy to extend**.

---

## 🧩 Architecture & Design

* **UIKit (Programmatic UI)**
* **MVVM Architecture**
* **Repository Pattern**
* **Network Layer Abstraction**
* **No third-party libraries**
* **Image downloading & caching implemented manually**
* **SOLID & OOP principles followed**

### Architecture Flow

```
ViewController → ViewModel → Repository → Network → API
```
---


## 🔌 API Used

**NewsAPI – Everything Endpoint**

```
https://newsapi.org/v2/everything
?q=apple
&from=2025-12-30
&to=2025-12-31
&sortBy=popularity
&apiKey=d48fffb4ba90462eb4b4e8f101d5440a
```

---

## 🎨 UI Layout
* **Search Bar**

  * Filters articles by author name
* **Table View**

  * Displays article title
  * Description
  * Image
  * Publish date
  * Content preview

---

## Screenshots

### iPhone – News List Screen

<img width="1179" height="2556" alt="image" src="https://github.com/user-attachments/assets/afd1fd81-714f-432a-b4bf-79d1cf7c16a6" />

---

##  Environment Configuration
 
The app supports multiple environments via `AppConfiguration`:

* **Development**
* **QA**
* **Production**


## How to Run the Project

1. Clone the repository:

   ```bash
   git clone https://github.com/BrainStation23HR/iOS_Hosne-Mobarak.git
   ```

2. Open:

   ```bash
      NewsExplorerApp.xcodeproj
   ```

3. Add your **NewsAPI key** in:

   ```
   AppConfiguration.swift
   ```

4. Run on:

   * iPhone Simulator
   * Real device (recommended)

---

## Time Estimation

**Estimated Time to Complete:**
**2.5 – 3 hours**

Breakdown:
* Project setup & architecture: 45 min
* Networking & repository: 30 min
* UI implementation: 45 min
* Search & filtering: 20 min
* Image caching & polish: 20 min
* Testing & cleanup: 20 min
 
---

## Git & Commit Strategy
* Conventional commits followed:
 first commit
 
 initial project setup with folder structure
 add: app configuration and environment
 setup coordinator by navigation
 add news response models
 add: network manger and api request funconality
 add newslist vc, newslistviewmodel, fetchNews and image cache
 add NewRepository NewsRepositoryProtocol and fix: urlString issue.
 add: Unit test funconality
