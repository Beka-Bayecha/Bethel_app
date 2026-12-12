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
- Guest Spiritual Growth journal with local caching, Supabase sync, goals, reading plans, activity notes, reflections, and a 30-day activity summary
- Supabase-backed Daily Devotion, Bible Study, and Christian Living content with private reflection notes and lesson progress
- Bookmarks & Notes for saved devotionals, a searchable Church & Events directory, and BETHEL AI chat through a secured Supabase Edge Function

## Run

```powershell
flutter pub get
flutter run
```

## Supabase configuration

The app is configured with the project's publishable client key by default.
Override these dart-defines for another project:

```powershell
flutter run `
  --dart-define=SUPABASE_URL=https://your-project.supabase.co `
  --dart-define=SUPABASE_PUBLISHABLE_KEY=your-publishable-key
```

The `SUPABASE_URL` may be the project root or a REST URL ending in `/rest/v1/`.
Never put a Supabase secret/service-role key in this Flutter application.

Enable anonymous sign-in in Supabase Authentication and apply the SQL migrations
in `supabase/migrations` before using cloud-synced guest data. Growth records
and devotional reflections/bookmarks are restricted to their authenticated
owner via Row Level Security. Published devotionals are readable by app users;
learning progress and study notes are owner-restricted. The migrations include
initial sample devotion and learning content; new content must be published
through a trusted administrative workflow.

The Bible Study and Christian Living lesson catalog is managed through
`learning_lessons`; private lesson notes and completion state use
`learning_progress`. Bookmarks & Notes currently manages saved devotionals and
devotional reflections. The Church & Events directory only displays published
records from `churches` and `church_events`, so verified directory data must be
added through a trusted administrative workflow.

BETHEL AI runs as the `bethel-ai` Supabase Edge Function with JWT verification
enabled. Configure an OpenAI-compatible provider using Supabase Function
secrets (`BETHEL_AI_API_KEY`, `BETHEL_AI_BASE_URL`, and `BETHEL_AI_MODEL`), then
deploy the function. The function limits each authenticated guest session to
30 requests per UTC day. Never add the provider key to the Flutter app or
commit it to the repository.

## Current external setup

The Bible catalog is currently read from an external API; chapter reading,
offline storage, and licensing verification are not complete. The following
also require licensed content or backend configuration:

- Bible translations and passage data
- Cloud synchronization and notifications for guest growth data
- An ongoing editorial workflow for daily devotional content
- Worship media
- Supabase database tables and Row Level Security policies
- Supabase authentication and profile synchronization
- Firebase notifications and crash reporting
