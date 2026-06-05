# Data Management and Persistent Storage

A Flutter app covering state management and local data storage. The app has two screens — a Counter App and a To-Do List App.

---

## Features

### Counter App
- Increase the counter value by tapping the **+** button
- Decrease the counter value by tapping the **-** button
- Reset the counter back to 0
- Counter value is automatically saved using SharedPreferences
- Counter value is restored when the app is reopened

### To-Do List App
- Add new tasks using a text field
- Display all tasks in a ListView
- Delete any task by tapping the delete icon
- Tasks are saved using SharedPreferences
- Tasks are restored automatically when the app is reopened

---

## What I Learned

- How to use `setState` to update the UI when data changes
- How to use `SharedPreferences` to save and load data locally
- How to display a list of items using `ListView.builder`
- How to use `TextEditingController` to get text input from the user
- How to dynamically add and remove items from a list using `setState`

---

## How It Works

### Counter
| Action | What Happens |
|--------|-------------|
| Tap + | Counter increases by 1 and saves to SharedPreferences |
| Tap - | Counter decreases by 1 and saves to SharedPreferences |
| Tap Reset | Counter goes back to 0 and saves to SharedPreferences |
| App Restart | Counter loads the last saved value automatically |

### To-Do List
| Action | What Happens |
|--------|-------------|
| Type in text field and tap Add | New task is added to the list |
| Tap delete icon | Task is removed from the list |
| App Restart | All tasks are loaded back from SharedPreferences |

---

## Project Structure

```
lib/
├── main.dart
└── screens/
    ├── counter_screen.dart
    └── todo_screen.dart
```

---

## Packages Used

| Package | Version | Purpose |
|---------|---------|---------|
| shared_preferences | ^2.2.2 | Save and load data locally |

---

## Concepts Used

- `StatefulWidget` and `setState` for state management
- `SharedPreferences` for persistent local storage
- `ListView.builder` for displaying dynamic list
- `TextEditingController` for handling text input
- `ListTile` for displaying each task
- `BottomNavigationBar` for switching between screens
- Icons from the `Icons` library

---

## How to Run

```bash
flutter pub get
flutter run
```
