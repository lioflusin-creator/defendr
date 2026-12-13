-- =====================================================================
-- DEFENDR — nom du/de la secrétaire (Paramètres → Club),
-- affiché avec le président et le trésorier en bas du menu.
-- À exécuter une fois dans Supabase → Éditeur SQL (après migration-17.sql).
-- =====================================================================
alter table public.club_settings
  add column if not exists secretary_name text;
