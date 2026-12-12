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
- Generated English, Amharic, and Afaan Oromo resources (`lib/l10n`)
- Persisted language selection and localized primary navigation
- Guest Spiritual Growth journal with on-device goals, reading plans, activity notes, reflections, and a 30-day activity summary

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

The Bible catalog is currently read from an external API; chapter reading,
offline storage, and licensing verification are not complete. The following
also require licensed content or backend configuration:

- Bible translations and passage data
- Cloud synchronization and notifications for guest growth data
- Worship media
- Supabase database tables and Row Level Security policies
- Supabase authentication and profile synchronization
- Firebase notifications and crash reporting
