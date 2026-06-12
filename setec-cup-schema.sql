-- ============================================================
-- Setec Cup — schéma de base de données Supabase
-- À exécuter dans : Supabase > SQL Editor > New query > Run
-- ============================================================

create table users (
  username           text primary key,
  display_name       text not null,
  password_hash      text not null,
  total_points       integer not null default 0,
  predictions_count  integer not null default 0
);

create table matches (
  id        text primary key,
  team_a    text not null,
  team_b    text not null,
  date      timestamptz not null,
  status    text not null default 'a_venir', -- a_venir | en_cours | termine
  score_a   integer,
  score_b   integer
);

create table predictions (
  username  text not null references users(username) on delete cascade,
  match_id  text not null references matches(id) on delete cascade,
  winner    text,    -- 'A' | 'B' | 'D'
  pred_a    integer,
  pred_b    integer,
  points    integer,
  primary key (username, match_id)
);

-- ------------------------------------------------------------
-- IMPORTANT : ce projet utilise la clé "anon" côté navigateur
-- pour TOUT (inscription, pronostics, et même les actions admin),
-- car il n'y a pas de backend séparé. On désactive donc la RLS
-- (Row Level Security) pour que ces requêtes fonctionnent.
--
-- Conséquence : toute personne connaissant l'URL et la clé anon
-- de ton projet peut lire/écrire ces 3 tables. C'est suffisant
-- pour une démo / un projet scolaire, mais PAS pour une vraie
-- plateforme en production avec des données sensibles.
-- ------------------------------------------------------------
alter table users disable row level security;
alter table matches disable row level security;
alter table predictions disable row level security;
