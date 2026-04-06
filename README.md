# ToDoDemo ✅

A SwiftUI to-do list app with persistent local storage powered by **Realm Database**. Users can add, complete, and delete tasks — all saved on-device across app sessions.

---

## 📁 Project Structure

```
ToDoDemo/
├── Components/
│   ├── SmallAddButton.swift       # Reusable small "+" add button component
│   └── TaskRow.swift              # Individual task row with title & complete toggle
├── Views/
│   ├── AddTaskView.swift          # Sheet/modal for adding a new task
│   ├── ContentView.swift          # Main task list screen
│   └── TasksView.swift            # Task list rendering view
├── Preview Content/
│   └── Preview Assets            # Assets for Xcode previews
├── RealmManager.swift             # ObservableObject managing all Realm operations
├── Task.swift                     # Realm Object model for a task
├── Assets.xcassets                # App icons and colors
└── ToDooDemoApp.swift             # App entry point
│
Package Dependencies:
├── Realm 10.54.5                  # Core Realm framework
└── RealmDatabase 14.14.0          # Realm Swift database
```

---

## 🏗️ Architecture

| Layer | File | Responsibility |
|-------|------|----------------|
| **Model** | `Task.swift` | Realm Object with `title` and `completed` fields |
| **Manager** | `RealmManager.swift` | ObservableObject — CRUD operations & Realm lifecycle |
| **View** | `ContentView`, `TasksView`, `AddTaskView` | UI rendering & user interaction |
| **Components** | `TaskRow`, `SmallAddButton` | Reusable UI building blocks |

---

## 🗄️ RealmManager

The `RealmManager` class handles all database operations as an `ObservableObject`:

```swift
class RealmManager: ObservableObject {
    private(set) var localRealm: Realm?
    @Published private(set) var tasks: [Task] = []

    func openRealm()           // Opens local Realm with schema version
    func getTasks()            // Fetches all tasks from Realm
    func addTask(taskTitle: String)   // Adds new Task(title:, completed: false)
    func deleteTask(id: ...)   // Deletes task by ID
}
```

### CRUD Operations

| Operation | Method | Description |
|-----------|--------|-------------|
| ➕ Create | `addTask(taskTitle:)` | Writes a new task to Realm |
| 📖 Read | `getTasks()` | Fetches all tasks into `@Published tasks` |
| ✅ Update | *(toggle complete)* | Marks task as completed |
| 🗑️ Delete | `deleteTask(id:)` | Removes task from Realm by ID |

---

## 📦 Dependencies

| Package | Version | Purpose |
|---------|---------|---------|
| [Realm](https://github.com/realm/realm-swift) | 10.54.5 | Core Realm framework |
| RealmDatabase | 14.14.0 | Local on-device database |

---

## 📚 What I Learned

- 🗄️ **Realm Database** — setting up local persistent storage with schema versioning
- 🔄 **ObservableObject pattern** — wrapping Realm operations in a reactive manager class
- ✍️ **Realm CRUD** — writing, reading, updating, and deleting Realm objects
- 📦 **Swift Package Manager** — adding third-party dependencies via SPM
- ♻️ **Reusable components** — `TaskRow` and `SmallAddButton` for clean, DRY UI
- 🔗 **`@Published` + `@StateObject`** — keeping UI in sync with database state

---

## 🚀 Getting Started

### Requirements

- Xcode 15+
- iOS 15+
- Swift 5.9+

### Run

1. Clone the repository:
   ```bash
   git clone https://github.com/your-username/ToDoDemo.git
   ```
2. Open `ToDoDemo.xcodeproj` in Xcode.
3. Xcode will automatically resolve **Realm** via Swift Package Manager.
4. Select a simulator (e.g. **iPhone 15**) and press **Run** (`⌘R`).

> No API keys required. All data is stored locally on-device via Realm.

---
