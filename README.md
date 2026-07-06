# Pocket Ledger — Flutter Practice App

A small practice project built in **Flutter and Dart** to learn the framework before starting the main BudgetWise project. It connects to a tiny Node/Express backend, following the same client-server pattern used in BudgetWise, just simplified since this was a learning exercise.

## What it does

- Add an expense with a description and amount
- See all expenses listed with a running total
- Delete an expense

## Stack

- **Frontend:** Flutter / Dart (`http` package for API calls, `StatefulWidget` for state)
- **Backend:** Node.js + Express (in-memory storage, no database)

## Project structure

```
pocket_ledger_flutter/
├── lib/
│   ├── main.dart            — UI and app entry point
│   ├── expense_model.dart   — Expense data model (fromJson/toJson)
│   └── expense_service.dart — HTTP service calling the backend
├── pubspec.yaml
└── backend/
    ├── server.js            — Express API (GET/POST/DELETE /expenses)
    └── package.json
```

## How to run it

1. Start the backend:
   ```
   cd backend
   npm install
   node server.js
   ```
   Runs on `http://localhost:3001`

2. Run the Flutter app:
   ```
   flutter pub get
   flutter run
   ```
   (On Android emulator, change `_baseUrl` in `expense_service.dart` from `localhost` to `10.0.2.2`.)

## What I learned from this

- `StatefulWidget` and `setState` for managing UI state
- Building a `TextEditingController`-based form
- Calling a REST API with the `http` package and `async`/`await`
- Parsing JSON into a Dart model with `fromJson`/`toJson`
- Basic error handling and loading states in Flutter

This was built before the main BudgetWise project to get comfortable with Flutter fundamentals in a smaller, lower-stakes context — the same pattern (service class → model → HTTP calls) was reused when building the real transaction feature later.
