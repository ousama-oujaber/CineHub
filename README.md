# 🎬 CinéHub

> **CinéHub** is a Java-based film catalog management system designed to centralize and digitalize the management of movies, directors, and categories.
> Built using **Spring Core** with a layered MVC architecture, it demonstrates best practices in **Object-Oriented Programming (OOP)**, **dependency injection**, and **maintainable design** — forming the foundation of a scalable cinematic management solution.

---

## 🚀 Table of Contents

* [🎯 Project Overview](#-project-overview)
* [🧱 Architecture](#-architecture)
* [🧰 Technologies](#-technologies)
* [📁 Project Structure](#-project-structure)
* [🧩 Entities](#-entities)
* [⚙️ Configuration](#️-configuration)
* [🧠 Business Rules](#-business-rules)
* [✅ Features](#-features)
* [🧪 Tests](#-tests)
* [📦 Installation & Setup](#-installation--setup)
* [🧭 API Overview](#-api-overview)
* [👥 Contributors](#-contributors)
* [📄 License](#-license)

---

## 🎯 Project Overview

CinéHub is developed for **CinéHub Enterprise**, a company specializing in film catalog management.
The goal is to provide a **centralized, reliable, and extensible application** for managing films, directors, and categories.

This initial version focuses on:

* Managing **Films**, **Directors**, and **Categories**
* Applying **Spring Core** features (IoC, DI)
* Implementing **MVC** and **Service/Repository** layers
* Following **OOP design principles**

Future versions will extend to:

* Actor management
* Studio management
* Film rentals and user interactions

---

## 🧱 Architecture

The project follows a **multi-layered MVC architecture**:

```
┌────────────────────────────┐
│        Controller          │  → Handles HTTP requests (Spring MVC)
└────────────┬───────────────┘
             │
┌────────────▼───────────────┐
│          Service           │  → Contains business logic
└────────────┬───────────────┘
             │
┌────────────▼───────────────┐
│         Repository         │  → Handles persistence (Spring Data JPA)
└────────────┬───────────────┘
             │
┌────────────▼───────────────┐
│         Database           │  → MySQL or PostgreSQL
└────────────────────────────┘
```

**Configuration styles:**

* XML-based (`applicationContext.xml`)
* Annotation-based (`@Component`, `@Service`, `@Repository`, `@Controller`)
* Java-based (`@Configuration`, `@Bean`)

---

## 🧰 Technologies

| Category        | Stack                                    |
| --------------- | ---------------------------------------- |
| Language        | Java                                     |
| Framework       | Spring Core, Spring MVC, Spring Data JPA |
| Database        | MySQL / PostgreSQL                       |
| ORM             | Hibernate (JPA)                          |
| Data Format     | JSON                                     |
| Build Tool      | Maven                                    |
| Testing         | JUnit 5, Mockito                         |
| Version Control | Git                                      |
| Methodology     | Agile (Scrum / Kanban)                   |

---

## 📁 Project Structure

```
src/
 ├── main/
 │    ├── java/com/cinehub/
 │    │     ├── controller/
 │    │     ├── service/
 │    │     ├── repository/
 │    │     ├── model/
 │    │     ├── dto/
 │    │     └── config/
 │    └── resources/
 │          └── applicationContext.xml
 └── test/
       └── java/com/cinehub/
             └── service/
```

---

## 🧩 Entities

### 🎞️ Film

| Field       | Type      | Description        |
| ----------- | --------- | ------------------ |
| idFilm      | Long      | Film ID            |
| title       | String    | Film title         |
| releaseYear | Integer   | Release year       |
| duration    | Integer   | Duration (minutes) |
| synopsis    | String    | Film summary       |
| rating      | Double    | Rating (0–10)      |
| director    | ManyToOne | Linked Director    |
| category    | ManyToOne | Linked Category    |

---

### 🎬 Director

| Field       | Type      | Description            |
| ----------- | --------- | ---------------------- |
| idDirector  | Long      | Director ID            |
| firstName   | String    | First name             |
| lastName    | String    | Last name              |
| nationality | String    | Nationality            |
| birthDate   | LocalDate | Birth date             |
| biography   | String    | Biography              |
| films       | OneToMany | List of directed films |

---

### 🗂️ Category

| Field       | Type      | Description               |
| ----------- | --------- | ------------------------- |
| idCategory  | Long      | Category ID               |
| name        | String    | Category name             |
| description | String    | Description               |
| films       | OneToMany | List of films in category |

---

## ⚙️ Configuration

* **IoC Container:** `ApplicationContext` or `BeanFactory`
* **Component Scanning:** Enabled via XML or annotations
* **Bean Scopes:** Singleton, Prototype
* **Exception Handling:** Custom exceptions for:

    * Film not found
    * Director/category deletion constraints
    * Invalid rating or year

---

## 🧠 Business Rules

* A **film** belongs to **one director** and **one category**
* A **director** can have multiple films
* A **category** can contain multiple films
* A **director/category** cannot be deleted if linked to films
* **Rating** ∈ [0, 10]
* **Release year** ≤ current year
* **Duration** > 0 minutes

---

## ✅ Features

### 🎞️ Film Management

* Add, edit, delete films
* List all films
* Search by title, year, or category
* View detailed info (with director & category)

### 🎬 Director Management

* Add, edit, delete directors
* View all directors
* Display full filmography
* Search by name

### 🗂️ Category Management

* Add, edit, delete categories
* View all categories
* List all films in a category

---

## 🧪 Tests

* **JUnit 5 + Mockito**
* Test coverage:

    * Entity creation
    * Retrieval (success/failure)
    * Update (success/failure)
    * Deletion (with constraints)
    * Custom search methods
* Example:

  ```
  FilmServiceTest.java
  ├── testCreateFilm()
  ├── testGetFilmById()
  ├── testUpdateFilm()
  ├── testDeleteFilm()
  ```

---

## 📦 Installation & Setup

### 🧰 Prerequisites

* Java 17+
* Maven 3+
* MySQL / PostgreSQL
* IDE (IntelliJ, Eclipse, VS Code)

### ⚙️ Steps

```bash
# 1. Clone the repository
git clone https://github.com/your-username/cinehub.git

# 2. Navigate to the project directory
cd cinehub

# 3. Configure your database in src/main/resources/application.properties

# 4. Build the project
mvn clean install

# 5. Run the application
mvn spring:run
```

---

## 🧭 API Overview (REST)

| Method   | Endpoint      | Description        |
| -------- | ------------- | ------------------ |
| `GET`    | `/films`      | Get all films      |
| `GET`    | `/films/{id}` | Get film by ID     |
| `POST`   | `/films`      | Add new film       |
| `PUT`    | `/films/{id}` | Update film        |
| `DELETE` | `/films/{id}` | Delete film        |
| `GET`    | `/directors`  | Get all directors  |
| `GET`    | `/categories` | Get all categories |

---

## 👥 Contributors

* **Developer:** Ousama
* **Frameworks:** Spring Core, Spring MVC
* **Database:** MySQL
* **Version Control:** GitHub

---

## 📄 License

This project is licensed under the **MIT License** — feel free to use, modify, and distribute it.
