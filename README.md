# BETHEL

BETHEL is a multilingual Christian lifestyle application built with Flutter.

## Foundation

The Stage 1 foundation includes:

- Feature-based `lib/` architecture
- Riverpod state management
- GoRouter navigation with five primary tabs
- Material 3 light, dark, and system themes
- Guest-first navigation
- SharedPreferences local settings
- Optional Supabase initialization
- English, Amharic, and Afaan Oromo locale declarations

## Run

```powershell
flutter pub get
flutter run
```

## Supabase configuration

Supabase is optional during development. Supply these dart-defines when
credentials are available:

```powershell
flutter run `
  --dart-define=SUPABASE_URL=https://your-project.supabase.co `
  --dart-define=SUPABASE_ANON_KEY=your-anon-key
```

Never put a Supabase service-role key in this Flutter application.

## Current external setup

The following still require licensed content or backend configuration:

- Bible translations and passage data
- Worship media
- Supabase database tables and Row Level Security policies
- Supabase authentication and profile synchronization
- Firebase notifications and crash reporting
