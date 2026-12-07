-- Permisos para que n8n (clave secret = rol service_role) use la tabla.
-- Pegar completo en Supabase > SQL Editor > New query > Run.

grant select, insert, update, delete on table public.documents to service_role;
grant usage, select on sequence public.documents_id_seq to service_role;
grant execute on function public.match_documents(vector, int, jsonb) to service_role;
