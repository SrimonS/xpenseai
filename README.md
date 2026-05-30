# XpenseAI – AI Expense Tracker

A Flutter-based Android expense tracker app with an AI financial assistant powered by Groq LLM API.

**Published on Amazon Appstore — Live May 2026**

---

## Screenshots

| Dashboard | Expenses | AI Assistant |
|-----------|----------|--------------|
| Monthly total, category breakdown | Full list, search, swipe to delete | Ask AI about your spending |

---

## Features

- Track daily expenses with title, amount, category and date
- Dashboard with monthly spending summary
- Spending breakdown by category (Food, Transport, Shopping, Health, Bills and more)
- Search and filter expenses
- Swipe to delete
- AI Assistant powered by Groq LLM — ask questions about your spending in real time
- Works completely offline — data stored locally on device
- Clean Material Design UI with Indian Rupee (₹) support

---

## Tech Stack

| Layer | Technology |
|-------|-----------|
| Framework | Flutter 3.44.0 |
| Language | Dart |
| Database | SQLite via sqflite |
| State Management | Provider |
| AI | Groq API (llama-3.3-70b-versatile) |
| HTTP | http package |

---

## Project Structure

```
lib/
├── main.dart                          # App entry point
├── models/
│   ├── expense.dart                   # Expense data model
│   └── chat_message.dart              # Chat message model
├── database/
│   └── database_helper.dart           # SQLite CRUD operations
├── providers/
│   └── expense_provider.dart          # State management
├── services/
│   └── ai_service.dart                # Groq AI API integration
├── screens/
│   ├── home_screen.dart               # Bottom navigation
│   ├── dashboard_screen.dart          # Home dashboard
│   ├── expenses_screen.dart           # Full expense list
│   ├── add_edit_expense_screen.dart   # Add/edit form
│   └── chat_screen.dart              # AI chat screen
├── widgets/
│   └── expense_list_item.dart         # Reusable expense card
└── utils/
    ├── constants.dart                 # Colors, categories, icons
    └── formatters.dart                # Date & currency helpers
```

---

## Setup

1. Install Flutter: https://flutter.dev/docs/get-started/install
2. Clone this repo
3. Get a free Groq API key: https://console.groq.com
4. Create a `.env` file in the root:
   ```
   GROQ_API_KEY=your_key_here
   ```
5. Run:
   ```bash
   flutter pub get
   flutter run
   ```

---

## Download

Available on **Amazon Appstore** — search for **XpenseAI**

---

## Developer

**Srimon S**
- GitHub: [SrimonS](https://github.com/SrimonS)
- LinkedIn: [srimon-s](https://linkedin.com/in/srimon-s)
