create table if not exists public.devotionals (
  id uuid primary key default gen_random_uuid(),
  published_on date not null,
  locale text not null check (locale in ('en', 'am', 'om')),
  title text not null,
  scripture_reference text not null,
  reflection text not null,
  application text not null,
  questions jsonb not null default '[]'::jsonb
    check (jsonb_typeof(questions) = 'array'),
  is_published boolean not null default false,
  created_at timestamptz not null default now(),
  unique (published_on, locale)
);

alter table public.devotionals enable row level security;

drop policy if exists "Anyone can read published devotionals"
  on public.devotionals;

create policy "Anyone can read published devotionals"
  on public.devotionals
  for select
  to anon, authenticated
  using (is_published = true);

grant select on public.devotionals to anon, authenticated;

create table if not exists public.devotional_user_state (
  user_id uuid not null references auth.users(id) on delete cascade,
  devotional_id uuid not null references public.devotionals(id) on delete cascade,
  reflection text not null default '',
  is_saved boolean not null default false,
  updated_at timestamptz not null default now(),
  primary key (user_id, devotional_id)
);

alter table public.devotional_user_state enable row level security;

drop policy if exists "Users can read their devotional state"
  on public.devotional_user_state;

create policy "Users can read their devotional state"
  on public.devotional_user_state
  for select
  to authenticated
  using (auth.uid() = user_id);

drop policy if exists "Users can add their devotional state"
  on public.devotional_user_state;

create policy "Users can add their devotional state"
  on public.devotional_user_state
  for insert
  to authenticated
  with check (auth.uid() = user_id);

drop policy if exists "Users can update their devotional state"
  on public.devotional_user_state;

create policy "Users can update their devotional state"
  on public.devotional_user_state
  for update
  to authenticated
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);

drop policy if exists "Users can remove their devotional state"
  on public.devotional_user_state;

create policy "Users can remove their devotional state"
  on public.devotional_user_state
  for delete
  to authenticated
  using (auth.uid() = user_id);

grant select, insert, update, delete
  on public.devotional_user_state to authenticated;

insert into public.devotionals (
  published_on,
  locale,
  title,
  scripture_reference,
  reflection,
  application,
  questions,
  is_published
)
values
  (
    current_date,
    'en',
    'A lamp for the next step',
    'Psalm 119:105',
    'Wisdom often comes one faithful step at a time. God’s word gives direction for the choices in front of us, even when the whole road is not yet clear. Take time to listen, trust, and walk forward with patience.',
    'Choose one decision you are facing today. Read the passage, pray for wisdom, and take one thoughtful step rooted in what is good and true.',
    '["What part of your path needs guidance today?","What is one faithful step you can take?"]'::jsonb,
    true
  ),
  (
    current_date,
    'am',
    'ለቀጣዩ እርምጃ መብራት',
    'መዝሙር 119፥105',
    'ጥበብ ብዙ ጊዜ በአንድ ታማኝ እርምጃ ትገኛለች። የእግዚአብሔር ቃል ሙሉ መንገዱ ገና ባይታይም በፊታችን ላሉ ምርጫዎች አቅጣጫ ይሰጣል። ለማዳመጥ፣ ለመታመንና በትዕግሥት ወደፊት ለመሄድ ጊዜ ውሰድ።',
    'ዛሬ የሚያስብህን አንድ ውሳኔ ምረጥ። ክፍሉን አንብብ፣ ጥበብን ጠይቀህ ጸልይ፣ ከዚያም በመልካምና በእውነት ላይ የተመሠረተ አንድ የታሰበ እርምጃ ውሰድ።',
    '["ዛሬ የትኛው የሕይወትህ ክፍል መመሪያ ይፈልጋል?","ልትወስደው የምትችለው አንድ ታማኝ እርምጃ ምንድን ነው?"]'::jsonb,
    true
  ),
  (
    current_date,
    'om',
    'Ifa tarkaanfii itti aanuuf',
    'Faarfannaa 119:105',
    'Ogummaan yeroo baay’ee tarkaanfii amanamaa tokko tokkoon dhufa. Dubbiin Waaqayyoo filannoowwan nu dura jiranitti kallattii nuuf kenna, karaa guutuun yoo hin mul’annellee. Dhaggeeffachuuf, amanachuuf, obsaanis gara fuulduraatti tarkaanfachuuf yeroo fudhadhu.',
    'Har’a murtoo tokko si yaaddessu filadhu. Kutaa sana dubbisi, ogummaa gaafachuun kadhadhu, achiis waan gaarii fi dhugaa ta’e irratti hundaa’uun tarkaanfii tokko fudhadhu.',
    '["Har’a jireenya kee keessaa maaltu qajeelfama barbaada?","Tarkaanfiin amanamaan tokko ati fudhachuu dandeessu maali?"]'::jsonb,
    true
  )
on conflict (published_on, locale) do nothing;
