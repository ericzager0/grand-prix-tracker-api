-- Compatibilidad mínima con Supabase para cargar el esquema exportado (01_schema.sql)
-- en una Postgres común. Crea los roles y funciones de "auth" que usan las policies de RLS.
-- La app se conecta como "postgres" (dueño de las tablas), así que RLS no le aplica.
CREATE ROLE anon NOLOGIN;
CREATE ROLE authenticated NOLOGIN;
CREATE ROLE service_role NOLOGIN;

CREATE SCHEMA IF NOT EXISTS auth;
CREATE FUNCTION auth.uid()  RETURNS uuid  LANGUAGE sql STABLE AS 'select null::uuid';
CREATE FUNCTION auth.role() RETURNS text  LANGUAGE sql STABLE AS 'select null::text';
CREATE FUNCTION auth.jwt()  RETURNS jsonb LANGUAGE sql STABLE AS 'select null::jsonb';
