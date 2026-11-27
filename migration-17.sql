-- =====================================================================
-- DEFENDR — réinscription de fin de saison
-- * « Veut se réinscrire » : le lien de réinscription n'est proposé qu'aux
--   membres qui ont dit vouloir revenir (page Inscription en ligne).
-- * Date du questionnaire de santé (ou du certificat) remplie avec la
--   réinscription, affichée sur la fiche du membre.
-- À exécuter une fois dans Supabase → Éditeur SQL (après migration-16.sql).
-- =====================================================================
alter table public.members
  add column if not exists renewal_wanted boolean not null default false,
  add column if not exists health_date date;
