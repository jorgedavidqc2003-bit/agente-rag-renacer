-- Tablas de control del agente Reni (persistencia en Postgres de Supabase).
-- Pegar completo en Supabase > SQL Editor > New query > Run.
-- n8n se conecta con el usuario postgres (dueño de las tablas), por eso no necesita permisos extra.
-- RLS activado y sin políticas: nadie puede leerlas desde la API pública.

-- 1. Memoria del chat (la usa el nodo "Postgres Chat Memory").
create table if not exists n8n_chat_histories (
  id serial primary key,
  session_id varchar(255) not null,
  message jsonb not null
);
create index if not exists n8n_chat_histories_session_idx on n8n_chat_histories (session_id);

-- 2. Control de consumo: mensajes por contacto y por día.
create table if not exists consumo_ia (
  dia date not null default current_date,
  contacto text not null,
  mensajes int not null default 0,
  primary key (dia, contacto)
);

-- 3. Anti-duplicados del formulario web (misma consulta del mismo contacto en 10 minutos).
create table if not exists formularios_recibidos (
  huella text primary key,
  contacto text not null,
  recibido timestamptz not null default now()
);

-- 4. Cola de derivaciones: el chat responde al instante y un worker avisa al asesor.
create table if not exists cola_derivaciones (
  id bigserial primary key,
  creado timestamptz not null default now(),
  canal text not null,
  contacto text not null,
  nombre text,
  tipo_lote text,
  motivo text,
  resumen text,
  mensaje text,
  borrador_respuesta text,
  estado text not null default 'pendiente',   -- pendiente | notificado | fallido
  intentos int not null default 0,
  ultimo_error text,
  notificado timestamptz
);
create index if not exists cola_derivaciones_estado_idx on cola_derivaciones (estado, creado);

alter table n8n_chat_histories enable row level security;
alter table consumo_ia enable row level security;
alter table formularios_recibidos enable row level security;
alter table cola_derivaciones enable row level security;
