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
- Offline Amharic (`am2000`, `am1954`) and Afaan Oromo (`oromiffa`) Bible reading, search, verse tools, and local-first user preferences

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

Bible reading loads optional local JSON assets from `assets/bible`. The
translation JSON files are intentionally excluded from source control because
redistribution rights have not been verified. To enable offline reading,
provide licensed files in the matching `am2000`, `am1954`, and `oromiffa`
directories and rebuild. Without them, the Bible screens show setup guidance;
they do not substitute or fabricate verse text. English KJV is not included.
Bible preferences, reading history, bookmarks, highlights, and notes are stored
locally and sync to the owner-scoped `bible_user_data` table when Supabase is
available. Apply `20261212190000_bible_user_data.sql` for that optional cloud
sync.

A structural validation of the locally supplied archive found all three
datasets contain 66 books, with no malformed JSON, duplicate JSON keys,
duplicate books, book identity mismatches, or chapter/verse ordering errors.
UTF-8 decoding also passed. Content anomalies, left unchanged:

- `am2000` is missing the standard Proverbs chapters 25–31 and includes Daniel
  13–14 and Esther 11. It has 188 gaps in verse numbering, across 19 books
  (including Matthew, Mark, Psalms, and Revelation).
- `am1954` contains 507 verse entries with empty text.
- `oromiffa` contains 306 verse entries with empty text.

The reader omits empty text entries; it does not invent or alter Scripture
text. These checks cover structure, not translation accuracy. Verify all
translation distribution rights and attribution with the rights holders before
publishing or distributing an app containing these assets.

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

- Cloud synchronization and notifications for guest growth data
- An ongoing editorial workflow for daily devotional content
- Worship media
- Supabase database tables and Row Level Security policies
- Supabase authentication and profile synchronization
- Firebase notifications and crash reporting
