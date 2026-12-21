create extension if not exists pgcrypto;
create table if not exists public.content (
 id uuid primary key default gen_random_uuid(),
 name text not null,
 category text not null default 'Texturas',
 version text default '', size text default '', description text default '',
 is_new boolean not null default false,
 file_url text not null, file_name text default '', cover_url text, banner_url text,
 created_at timestamptz not null default now()
);
create table if not exists public.settings (
 id integer primary key check (id=1),
 profile_url text,
 links jsonb not null default '{}'::jsonb
);
insert into public.settings(id,links) values(1,'{}'::jsonb) on conflict(id) do nothing;
-- Crie também um bucket público chamado site-assets no Storage do Supabase.
-- As operações de escrita são feitas somente pela função serverless usando a Service Role Key.
