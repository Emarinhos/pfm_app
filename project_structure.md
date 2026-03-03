# Personal Finance Management (PFM) App

## Project Structure (Clean Architecture + Riverpod)

```text
lib/
├── core/
│   ├── theme/                  # Theme constants, Dark Mode colors, text styles
│   ├── utils/                  # Formatters, Extensions, Constants
│   ├── security/               # Biometric Auth wrappers (local_auth)
│   └── errors/                 # Failure classes, Exceptions
├── data/
│   ├── models/                 # Data Transfer Objects (DTOs) for Supabase/Hive
│   ├── data_sources/           # Remote (Supabase), Local (Hive), File Parsing
│   │   ├── regex_categorization_engine.dart  # Auto-categorization logic
│   │   └── statement_parser.dart             # PDF & CSV parsers
│   └── repositories/           # Repository implementations
├── domain/
│   ├── entities/               # Core business objects (Transaction, Category)
│   ├── repositories/           # Repository interfaces
│   └── usecases/               # Core business logic
│       └── achilles_heel_analysis_usecase.dart # High spending analyzer
├── presentation/
│   ├── dashboard/              # Main view (Income, Expenses, Achilles' Heel)
│   │   └── dashboard_page.dart
│   ├── onboarding/             # Setup wizard (closing dates, payday)
│   ├── settings/               # Privacy toggle, theme switcher
│   ├── widgets/                # Reusable UI components (Smart Cards)
│   └── providers/              # Riverpod State Notifiers and Providers
└── main.dart                   # App entry, Hive & Supabase initialization
```

## Stack Details
- **Frontend:** Flutter (Mobile, Desktop)
- **Backend:** Supabase (Auth, Postgres DB, Storage)
- **Local Storage:** Hive (NoSQL for offline-first capabilities)
- **State Management:** Riverpod 
- **Security:** `local_auth` for FaceID/TouchID integrations
