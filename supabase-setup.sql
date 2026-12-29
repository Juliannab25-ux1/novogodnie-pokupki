create table if not exists public.shopping_items (id text primary key, room_id text not null, category text not null, label text not null, sort_order integer not null default 0, checked boolean not null default false, bought_by text, updated_at timestamptz not null default now());
alter table public.shopping_items enable row level security;
drop policy if exists "family room read" on public.shopping_items;
drop policy if exists "family room insert" on public.shopping_items;
drop policy if exists "family room update" on public.shopping_items;
create policy "family room read" on public.shopping_items for select to anon using (room_id = 'newyear-2026-family');
create policy "family room insert" on public.shopping_items for insert to anon with check (room_id = 'newyear-2026-family');
create policy "family room update" on public.shopping_items for update to anon using (room_id = 'newyear-2026-family') with check (room_id = 'newyear-2026-family');
alter table public.shopping_items replica identity full;
do $$ begin alter publication supabase_realtime add table public.shopping_items; exception when duplicate_object then null; when undefined_object then null; end $$;
insert into public.shopping_items(id,room_id,category,label,sort_order) values
('seed-00','newyear-2026-family','🥩 Мясо, птица, рыба','Курица целая — 1 шт. (2–2,3 кг)',0),
('seed-01','newyear-2026-family','🥩 Мясо, птица, рыба','Куриное филе для оливье — 500 г',1),
('seed-02','newyear-2026-family','🥩 Мясо, птица, рыба','Копчёная курица для рулетиков — 300–350 г',2),
('seed-03','newyear-2026-family','🥩 Мясо, птица, рыба','Слабосолёный лосось — упаковка для бутербродов',3),
('seed-04','newyear-2026-family','🥩 Мясо, птица, рыба','Филе сельди — 500–600 г',4),
('seed-05','newyear-2026-family','🥩 Мясо, птица, рыба','Мясо, копчёности, колбасы для солянки (говядина есть — привезти)',5),
('seed-06','newyear-2026-family','🥩 Мясо, птица, рыба','Мясная нарезка — 250–300 г',6),
('seed-70','newyear-2026-family','🥕 Овощи и зелень','Картофель — 4 кг',100),
('seed-71','newyear-2026-family','🥕 Овощи и зелень','Морковь — 700–800 г',101),
('seed-72','newyear-2026-family','🥕 Овощи и зелень','Свёкла — 700–800 г',102),
('seed-73','newyear-2026-family','🥕 Овощи и зелень','Лук репчатый — 5–6 шт.',103),
('seed-74','newyear-2026-family','🥕 Овощи и зелень','Чеснок — 2 головки',104),
('seed-75','newyear-2026-family','🥕 Овощи и зелень','Огурцы солёные — 800 г – 1 кг',105),
('seed-76','newyear-2026-family','🥕 Овощи и зелень','Огурцы свежие — 3 шт.',106),
('seed-77','newyear-2026-family','🥕 Овощи и зелень','Болгарский перец — 2 шт.',107),
('seed-78','newyear-2026-family','🥕 Овощи и зелень','Кабачок — 1 шт.',108),
('seed-79','newyear-2026-family','🥕 Овощи и зелень','Укроп — 2 пучка',109),
('seed-710','newyear-2026-family','🥕 Овощи и зелень','Петрушка — 1 пучок',110),
('seed-711','newyear-2026-family','🥕 Овощи и зелень','Листья салата — 1 упаковка',111),
('seed-712','newyear-2026-family','🥕 Овощи и зелень','Лимоны — 3 шт.',112),
('seed-200','newyear-2026-family','🥚 Молочные продукты и яйца','Яйца — 12 шт.',200),
('seed-201','newyear-2026-family','🥚 Молочные продукты и яйца','Сливочный сыр — 2 упаковки',201),
('seed-202','newyear-2026-family','🥚 Молочные продукты и яйца','Майонез — 700–800 г',202),
('seed-203','newyear-2026-family','🥚 Молочные продукты и яйца','Сметана — 300–400 г',203),
('seed-204','newyear-2026-family','🥚 Молочные продукты и яйца','Сыры для тарелки — 300–350 г',204),
('seed-205','newyear-2026-family','🥚 Молочные продукты и яйца','Сливочное масло — 100 г',205),
('seed-260','newyear-2026-family','🥫 Консервы и бакалея','Зелёный горошек — 1 банка',300),
('seed-261','newyear-2026-family','🥫 Консервы и бакалея','Маслины — 1 банка',301),
('seed-262','newyear-2026-family','🥫 Консервы и бакалея','Томатная паста — 1 банка',302),
('seed-263','newyear-2026-family','🥫 Консервы и бакалея','Лаваш тонкий — 2 шт.',303),
('seed-264','newyear-2026-family','🥫 Консервы и бакалея','Горчица — 1 баночка',304),
('seed-265','newyear-2026-family','🥫 Консервы и бакалея','Оливковое/растительное масло — 1 бутылка',305),
('seed-266','newyear-2026-family','🥫 Консервы и бакалея','Орехи — 150 г',306),
('seed-267','newyear-2026-family','🥫 Консервы и бакалея','Лавровый лист',307),
('seed-268','newyear-2026-family','🥫 Консервы и бакалея','Соль',308),
('seed-269','newyear-2026-family','🥫 Консервы и бакалея','Чёрный перец',309),
('seed-2610','newyear-2026-family','🥫 Консервы и бакалея','Паприка',310),
('seed-2611','newyear-2026-family','🥫 Консервы и бакалея','Прованские травы',311),
('seed-2612','newyear-2026-family','🥫 Консервы и бакалея','Сушёный чеснок',312),
('seed-390','newyear-2026-family','🥖 Хлеб','Багет — 2 шт.',400),
('seed-391','newyear-2026-family','🥖 Хлеб','Хлеб к солянке — 1 буханка',401),
('seed-410','newyear-2026-family','🍊 Фрукты и десерт','Мандарины — 2 кг',500),
('seed-411','newyear-2026-family','🍊 Фрукты и десерт','Виноград — 700 г',501),
('seed-412','newyear-2026-family','🍊 Фрукты и десерт','Киви — 4–5 шт.',502),
('seed-413','newyear-2026-family','🍊 Фрукты и десерт','Ананас — 1 шт.',503),
('seed-414','newyear-2026-family','🍊 Фрукты и десерт','Торт — 1–1,2 кг',504),
('seed-460','newyear-2026-family','🥂 Напитки','Сок — 3–4 л',600),
('seed-461','newyear-2026-family','🥂 Напитки','Вода газированная — 2 л',601),
('seed-480','newyear-2026-family','🫒 Дополнительно к закускам','Маринованные грибы — 1 банка (количество уточнить)',700),
('seed-481','newyear-2026-family','🫒 Дополнительно к закускам','Корнишоны — 1 банка',701)
on conflict(id) do nothing;