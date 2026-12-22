-- Base de données de l'appli « Nos dîners d'hiver »
-- À coller dans Supabase > SQL Editor > New query, puis cliquer sur Run.

create table if not exists votes (
  semaine   text not null,          -- ex. 2026-12-28
  menu_id   text not null,          -- ex. saumon-celeri
  votant    text not null check (votant in ('papa','maman')),
  valeur    smallint not null check (valeur in (-1, 0, 1)),  -- 1 = envie, -1 = pas envie
  maj       timestamptz not null default now(),
  primary key (semaine, menu_id, votant)
);

create table if not exists choix (
  semaine   text not null,
  menu_id   text not null,
  titre     text not null,
  jour      text,                   -- lundi ... dimanche
  maj       timestamptz not null default now(),
  primary key (semaine, menu_id)
);

grant usage on schema public to anon;
grant select, insert, update on table votes to anon;
grant select, insert, update, delete on table choix to anon;

alter table votes enable row level security;
alter table choix enable row level security;

-- L'appli n'a pas de compte : toute personne qui a l'appli peut lire et voter.
create policy "lire votes"    on votes for select to anon using (true);
create policy "ecrire votes"  on votes for insert to anon with check (true);
create policy "modif votes"   on votes for update to anon using (true) with check (true);
create policy "lire choix"    on choix for select to anon using (true);
create policy "ecrire choix"  on choix for insert to anon with check (true);
create policy "modif choix"   on choix for update to anon using (true) with check (true);
create policy "suppr choix"   on choix for delete to anon using (true);

-- Mise à jour en direct entre les deux téléphones
alter publication supabase_realtime add table votes;
alter publication supabase_realtime add table choix;
