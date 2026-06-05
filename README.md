Week 2 - Data Management and Persistent Storage
A Flutter app built for Week 2 learning objectives covering state management and local data storage.

Features
1. Counter App

Increase and decrease a counter value using buttons
Counter value is saved using SharedPreferences
Value is restored automatically when the app is restarted

2. To-Do List App

Add tasks using a text field
Tasks are displayed in a ListView
Tasks are saved using SharedPreferences
Tasks remain saved even after closing the app
Delete any task by tapping the delete icon


Screens
ScreenDescriptionCounter ScreenSimple counter with increase, decrease and reset buttonsTo-Do ScreenAdd, view and delete tasks with local storage

Project Structure
lib/
├── main.dart                  # App entry point and bottom navigation
└── screens/
    ├── counter_screen.dart    # Counter app with setState and SharedPreferences
    └── todo_screen.dart       # To-Do list with ListView and SharedPreferences

Packages Used
PackageVersionPurposeshared_preferences^2.2.2Save and retrieve data locally

How to Run
Step 1 — Clone or download the project
Step 2 — Install dependencies
bashflutter pub get
Step 3 — Run the app
bashflutter run

Concepts Covered

setState for managing widget state
SharedPreferences for persistent local storage
ListView.builder for displaying a list of items
BottomNavigationBar for switching between screens
TextEditingController for handling text input


Learning Objectives

Understand basic state management using setState
Save and retrieve data locally using SharedPreferences
Build a simple list app with add and delete functionality