create table if not exists public.learning_lessons (
  id uuid primary key default gen_random_uuid(),
  slug text not null,
  category text not null check (
    category in ('bible_study', 'christian_living')
  ),
  locale text not null check (locale in ('en', 'am', 'om')),
  title text not null,
  summary text not null,
  scripture_reference text not null,
  content text not null,
  questions jsonb not null default '[]'::jsonb
    check (jsonb_typeof(questions) = 'array'),
  position integer not null default 0,
  is_published boolean not null default false,
  created_at timestamptz not null default now(),
  unique (slug, locale)
);

alter table public.learning_lessons enable row level security;

drop policy if exists "Anyone can read published learning lessons"
  on public.learning_lessons;

create policy "Anyone can read published learning lessons"
  on public.learning_lessons
  for select
  to anon, authenticated
  using (is_published = true);

grant select on public.learning_lessons to anon, authenticated;

create table if not exists public.learning_progress (
  user_id uuid not null references auth.users(id) on delete cascade,
  lesson_id uuid not null references public.learning_lessons(id) on delete cascade,
  note text not null default '',
  is_completed boolean not null default false,
  updated_at timestamptz not null default now(),
  primary key (user_id, lesson_id)
);

alter table public.learning_progress enable row level security;

drop policy if exists "Users can read their learning progress"
  on public.learning_progress;

create policy "Users can read their learning progress"
  on public.learning_progress
  for select
  to authenticated
  using (auth.uid() = user_id);

drop policy if exists "Users can add their learning progress"
  on public.learning_progress;

create policy "Users can add their learning progress"
  on public.learning_progress
  for insert
  to authenticated
  with check (auth.uid() = user_id);

drop policy if exists "Users can update their learning progress"
  on public.learning_progress;

create policy "Users can update their learning progress"
  on public.learning_progress
  for update
  to authenticated
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);

drop policy if exists "Users can remove their learning progress"
  on public.learning_progress;

create policy "Users can remove their learning progress"
  on public.learning_progress
  for delete
  to authenticated
  using (auth.uid() = user_id);

grant select, insert, update, delete
  on public.learning_progress to authenticated;

insert into public.learning_lessons (
  slug,
  category,
  locale,
  title,
  summary,
  scripture_reference,
  content,
  questions,
  position,
  is_published
)
values
  (
    'sermon-on-the-mount',
    'bible_study',
    'en',
    'Listening to the Sermon on the Mount',
    'A guided way to observe the setting, message, and response in Matthew 5.',
    'Matthew 5:1-12',
    'Begin by noticing who is present and how Jesus begins teaching. Read the passage slowly and mark repeated ideas, contrasts, and promises.\n\nThe Beatitudes describe the character and hope of life in God’s kingdom. Rather than treating them as a checklist, consider how each blessing reshapes our understanding of strength, mercy, and faithfulness.\n\nRead the surrounding chapter for context. Write down one question, compare your observations with the passage, and choose one response to practice this week.',
    '["Which idea or phrase stands out as you read?","How does this passage challenge a common idea of success?","What response could you practice this week?"]'::jsonb,
    1,
    true
  ),
  (
    'sermon-on-the-mount',
    'bible_study',
    'am',
    'በተራራው ስብከት ላይ ማሰላሰል',
    'በማቴዎስ 5 ያለውን አውድ፣ መልእክትና ምላሽ ለማየት የሚረዳ ጥናት።',
    'ማቴዎስ 5፥1-12',
    'በመጀመሪያ ማን እንዳለ እና ኢየሱስ ትምህርቱን እንዴት እንደጀመረ አስተውል። ክፍሉን በቀስታ አንብብ፤ የሚደጋገሙ ሐሳቦችን፣ ንጽጽሮችንና ተስፋዎችን ለይ።\n\nየብፁዓን ንግግሮች በእግዚአብሔር መንግሥት ያለውን ባሕርይና ተስፋ ያሳያሉ። እንደ ዝርዝር መመሪያ ከመመልከት ይልቅ፣ እያንዳንዱ በረከት ስለ ኃይል፣ ምሕረትና ታማኝነት ያለንን ግንዛቤ እንዴት እንደሚቀይር አስብ።\n\nአውዱን ለመረዳት የምዕራፉን ቀጣይ ክፍልም አንብብ። አንድ ጥያቄ ጻፍ፣ ሐሳብህን ከጽሑፉ ጋር አረጋግጥ፣ በዚህ ሳምንት ልትተገብረው የምትችለውን አንድ ምላሽ ምረጥ።',
    '["ስታነብ የትኛው ሐሳብ ወይም አገላለጽ ይማርክሃል?","ይህ ክፍል ስለ ስኬት ያለ የተለመደ ግንዛቤን እንዴት ይፈትናል?","በዚህ ሳምንት ምን ልትተገብር ትችላለህ?"]'::jsonb,
    1,
    true
  ),
  (
    'sermon-on-the-mount',
    'bible_study',
    'om',
    'Lallaba Gaara Tulluu Xiyyeeffannoo Kenni',
    'Haala, ergaa fi deebii Maatewos 5 keessatti hubachuuf qo’annoo qajeelfamaa.',
    'Maatewos 5:1-12',
    'Jalqaba namoonni achi jiran eenyu akka ta’an, Yesuus barsiisa isaa akkamitti akka jalqabe hubadhu. Kutaa kana suuta dubbisi; yaadota irra deddeebi’an, wal bira qabuu fi abdiiwwan adda baasi.\n\nEebbifamtoonni amala fi abdii jireenya mootummaa Waaqayyoo ibsu. Tarree ajajaa qofaatti ilaaluu mannaa, eebbi tokkoon tokkoon isaa yaada keenya waa’ee humna, araaraa fi amanamummaa akkamitti akka jijjiiru xiinxali.\n\nHaala isaa hubachuuf boqonnaa guutuu dubbisi. Gaaffii tokko barreessi, hubannoo kee barruu waliin mirkaneeffadhu, torban kana deebii tokko hojii irra oolchuu filadhu.',
    '["Yeroo dubbistu yaadni ykn jechi kam si tuqa?","Kutaan kun yaada baramaa waa’ee milkaa’inaa akkamitti qormaata?","Torban kana deebii akkamii hojii irra oolchuu dandeessa?"]'::jsonb,
    1,
    true
  ),
  (
    'compassion-in-practice',
    'christian_living',
    'en',
    'Practicing compassion in ordinary life',
    'Turn the story in Luke 10 into thoughtful, practical care for a neighbor.',
    'Luke 10:25-37',
    'Read the passage and notice who stops, who passes by, and what care costs the person who helps. Compassion is more than a feeling; it pays attention, moves toward a need, and follows through.\n\nConsider the people and routines around you. A practical response might be listening without rushing, offering specific help, or making room for someone who is often overlooked.\n\nChoose one response that respects the other person’s dignity and boundaries. Afterward, reflect on what you learned and what support may be needed to continue.',
    '["Whose needs might you be overlooking?","What kind of help would be respectful and useful?","What small act of care can you follow through on this week?"]'::jsonb,
    1,
    true
  ),
  (
    'compassion-in-practice',
    'christian_living',
    'am',
    'ርኅራኄን በዕለት ተዕለት ሕይወት መተግበር',
    'በሉቃስ 10 ያለውን ታሪክ ለባልንጀራ ተግባራዊና አሳቢ እንክብካቤ ቀይር።',
    'ሉቃስ 10፥25-37',
    'ክፍሉን አንብብ፤ ማን እንደቆመ፣ ማን እንዳለፈና ረዳቱ ያደረገው እንክብካቤ ምን እንደጠየቀ አስተውል። ርኅራኄ ስሜት ብቻ አይደለም፤ በትኩረት ማየት፣ ወደ ፍላጎት መቅረብና እርዳታን መቀጠል ነው።\n\nበዙሪያህ ያሉትን ሰዎችና የዕለት ተዕለት ልምዶች አስብ። ተግባራዊ ምላሽ ሳታቋርጥ ማዳመጥ፣ ግልጽ እርዳታ ማቅረብ ወይም ብዙ ጊዜ ለማይታይ ሰው ቦታ መስጠት ሊሆን ይችላል።\n\nየሌላውን ሰው ክብርና ወሰን የሚያከብር አንድ ምላሽ ምረጥ። ከዚያ በኋላ የተማርከውንና ለመቀጠል ምን ድጋፍ እንደሚያስፈልግ አስብ።',
    '["የማንን ፍላጎት ሳታይ እያለፍክ ሊሆን ይችላል?","የትኛው ዓይነት እርዳታ አክብሮት ያለውና ጠቃሚ ይሆናል?","በዚህ ሳምንት ልትፈጽመው የምትችለው ትንሽ የእንክብካቤ ተግባር ምንድን ነው?"]'::jsonb,
    1,
    true
  ),
  (
    'compassion-in-practice',
    'christian_living',
    'om',
    'Jaalala Namaaf Qabnu Guyyaa Guyyaan Hojii Irra Oolchuu',
    'Seenaa Luqaas 10 keessatti argamu kunuunsa ollaa keenyaaf yaadamee fi hojii irra oolu godhi.',
    'Luqaas 10:25-37',
    'Kutaa kana dubbisi; eenyu akka dhaabbate, eenyu akka darbe, fi kunuunsi namicha gargaaruuf maal akka gaafate hubadhu. Gara-laafinni miira qofa miti; xiyyeeffannoo kenna, gara nama rakkatuutti dhihaata, gargaarsa isaa itti fufas.\n\nNamootaa fi hojiiwwan guyyaa guyyaa naannoo kee jiran yaadi. Deebiin hojii irra oolu ariifachuu malee dhaggeeffachuu, gargaarsa ifaa dhiyeessuu, ykn nama yeroo baay’ee dagatamuuf bakka kennuu ta’uu danda’a.\n\nKabaja fi daangaa nama biraa eeguudhaan tarkaanfii tokko filadhu. Sana booda waan baratte fi itti fufuuf gargaarsi akkamii akka barbaachisu xiinxali.',
    '["Fedhii eenyuu xiyyeeffannoo dhabsiisaa jirta ta’a?","Gargaarsi akkamii kabajaa fi faayidaa qabaata?","Torban kana hojii irra oolchuu dandeessu kunuunsi xiqqaan maali?"]'::jsonb,
    1,
    true
  )
on conflict (slug, locale) do nothing;

update public.learning_lessons
set content = replace(content, E'\\n', E'\n')
where slug in ('sermon-on-the-mount', 'compassion-in-practice')
  and position(E'\\n' in content) > 0;
