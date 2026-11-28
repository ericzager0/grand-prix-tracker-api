--
-- PostgreSQL database dump
--

\restrict OfN0Ze24QLeSyW8PlH4y8yJ8MWZsEkTvBxtcKxxXQkZoS54OxO2BW3zcMaKsJ5n

-- Dumped from database version 17.6
-- Dumped by pg_dump version 17.12

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: public; Type: SCHEMA; Schema: -; Owner: -
--

-- CREATE SCHEMA public;  (quitado: el esquema ya existe en una base nueva)


--
-- Name: SCHEMA public; Type: COMMENT; Schema: -; Owner: -
--

COMMENT ON SCHEMA public IS 'standard public schema';


--
-- Name: handle_new_auth_user(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.handle_new_auth_user() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $$
begin
  insert into public.clientes (id_cliente, nombre, apellido, email)
  values (
    new.id,
    coalesce(nullif(new.raw_user_meta_data->>'nombre', ''), split_part(new.email, '@', 1)),
    coalesce(new.raw_user_meta_data->>'apellido', ''),
    new.email
  )
  on conflict (id_cliente) do nothing;
  return new;
end;
$$;


SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: circuitos; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.circuitos (
    id_circuito uuid DEFAULT gen_random_uuid() NOT NULL,
    id_ciudad uuid NOT NULL,
    nombre character varying(150) NOT NULL,
    longitud_km numeric(5,3),
    curvas integer,
    vueltas integer,
    mapa_svg_url text,
    created_at timestamp with time zone DEFAULT timezone('utc'::text, now()),
    capacidad text,
    record text,
    velocidad_maxima text,
    maximo_ganador text,
    circuit_svg_url text
);


--
-- Name: ciudades; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.ciudades (
    id_ciudad uuid DEFAULT gen_random_uuid() NOT NULL,
    id_pais uuid NOT NULL,
    nombre character varying(100) NOT NULL,
    created_at timestamp with time zone DEFAULT timezone('utc'::text, now())
);


--
-- Name: clientes; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.clientes (
    id_cliente uuid DEFAULT gen_random_uuid() NOT NULL,
    nombre character varying(100) NOT NULL,
    apellido character varying(100) NOT NULL,
    email character varying(150) NOT NULL,
    telefono character varying(20),
    created_at timestamp with time zone DEFAULT timezone('utc'::text, now()),
    dni numeric,
    color text,
    CONSTRAINT clientes_color_check CHECK ((color = ANY (ARRAY['#E10600'::text, '#E7B33C'::text, '#F3F1EA'::text, '#00A651'::text, '#0054A6'::text])))
);


--
-- Name: entradas_gradas; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.entradas_gradas (
    id_entrada uuid DEFAULT gen_random_uuid() NOT NULL,
    id_evento uuid NOT NULL,
    nombre_tribuna character varying(100) NOT NULL,
    precio_usd numeric(10,2) NOT NULL,
    stock_disponible integer DEFAULT 0 NOT NULL,
    tipo character varying(50),
    created_at timestamp with time zone DEFAULT timezone('utc'::text, now()),
    CONSTRAINT entradas_gradas_tipo_check CHECK (((tipo)::text = ANY ((ARRAY['VIP'::character varying, 'Asiento Numerado'::character varying, 'General'::character varying])::text[])))
);


--
-- Name: eventos_f1; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.eventos_f1 (
    id_evento uuid DEFAULT gen_random_uuid() NOT NULL,
    id_circuito uuid NOT NULL,
    temporada integer NOT NULL,
    fecha_inicio date NOT NULL,
    fecha_fin date NOT NULL,
    estado character varying(20) DEFAULT 'Proximo'::character varying,
    created_at timestamp with time zone DEFAULT timezone('utc'::text, now()),
    CONSTRAINT eventos_f1_estado_check CHECK (((estado)::text = ANY ((ARRAY['Proximo'::character varying, 'En curso'::character varying, 'Finalizado'::character varying])::text[])))
);


--
-- Name: habitaciones_hotel; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.habitaciones_hotel (
    id_habitacion uuid DEFAULT gen_random_uuid() NOT NULL,
    id_hotel uuid NOT NULL,
    tipo character varying(50) NOT NULL,
    precio_por_noche_usd numeric(10,2) NOT NULL,
    stock_disponible integer DEFAULT 0 NOT NULL,
    created_at timestamp with time zone DEFAULT timezone('utc'::text, now()),
    CONSTRAINT habitaciones_hotel_tipo_check CHECK (((tipo)::text = ANY ((ARRAY['Single'::character varying, 'Doble'::character varying, 'Suite'::character varying])::text[])))
);


--
-- Name: hoteles; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.hoteles (
    id_hotel uuid DEFAULT gen_random_uuid() NOT NULL,
    id_ciudad uuid NOT NULL,
    nombre character varying(150) NOT NULL,
    estrellas integer,
    distancia_circuito_km numeric(5,2),
    ofrece_traslado boolean DEFAULT false,
    imagen_principal_url text,
    created_at timestamp with time zone DEFAULT timezone('utc'::text, now()),
    CONSTRAINT hoteles_estrellas_check CHECK (((estrellas >= 1) AND (estrellas <= 5)))
);


--
-- Name: metodos_pago; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.metodos_pago (
    id_metodo uuid DEFAULT gen_random_uuid() NOT NULL,
    id_cliente uuid NOT NULL,
    tipo character varying(50) NOT NULL,
    ultimos_4_digitos character varying(4) NOT NULL,
    proveedor_token text NOT NULL,
    fecha_expiracion character varying(5) NOT NULL,
    created_at timestamp with time zone DEFAULT timezone('utc'::text, now()),
    nombre_titular text,
    CONSTRAINT metodos_pago_tipo_check CHECK (((tipo)::text = ANY ((ARRAY['Credito'::character varying, 'Debito'::character varying])::text[])))
);


--
-- Name: notificaciones; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.notificaciones (
    id_notificacion uuid DEFAULT gen_random_uuid() NOT NULL,
    id_usuario uuid,
    titulo character varying(150) NOT NULL,
    mensaje text NOT NULL,
    tipo character varying(50) NOT NULL,
    leido boolean DEFAULT false NOT NULL,
    url_destino character varying(255),
    metadata text,
    creado_en timestamp with time zone DEFAULT now()
);


--
-- Name: paises; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.paises (
    id_pais uuid DEFAULT gen_random_uuid() NOT NULL,
    nombre character varying(100) NOT NULL,
    codigo_iso character varying(2) NOT NULL,
    created_at timestamp with time zone DEFAULT timezone('utc'::text, now()),
    continente character varying NOT NULL,
    CONSTRAINT paises_continente_check CHECK (((continente)::text = ANY ((ARRAY['north-america'::character varying, 'europe'::character varying, 'asia'::character varying, 'middle-east'::character varying, 'latin-america'::character varying])::text[])))
);


--
-- Name: reserva_detalle_entradas; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.reserva_detalle_entradas (
    id_detalle_entrada uuid DEFAULT gen_random_uuid() NOT NULL,
    id_reserva uuid NOT NULL,
    id_entrada uuid NOT NULL,
    cantidad integer NOT NULL,
    subtotal_usd numeric(10,2) NOT NULL,
    CONSTRAINT reserva_detalle_entradas_cantidad_check CHECK ((cantidad > 0))
);


--
-- Name: reserva_detalle_hoteles; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.reserva_detalle_hoteles (
    id_detalle_hotel uuid DEFAULT gen_random_uuid() NOT NULL,
    id_reserva uuid NOT NULL,
    id_habitacion uuid NOT NULL,
    fecha_check_in date NOT NULL,
    fecha_check_out date NOT NULL,
    cantidad_noches integer NOT NULL,
    subtotal_usd numeric(10,2) NOT NULL,
    CONSTRAINT reserva_detalle_hoteles_cantidad_noches_check CHECK ((cantidad_noches > 0))
);


--
-- Name: reserva_detalle_vuelos; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.reserva_detalle_vuelos (
    id_detalle_vuelo uuid DEFAULT gen_random_uuid() NOT NULL,
    id_reserva uuid NOT NULL,
    id_vuelo uuid NOT NULL,
    cantidad_pasajeros integer NOT NULL,
    subtotal_usd numeric(10,2) NOT NULL,
    CONSTRAINT reserva_detalle_vuelos_cantidad_pasajeros_check CHECK ((cantidad_pasajeros > 0))
);


--
-- Name: reservas; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.reservas (
    id_reserva uuid DEFAULT gen_random_uuid() NOT NULL,
    id_cliente uuid NOT NULL,
    id_metodo_pago uuid,
    codigo_confirmacion character varying(20) NOT NULL,
    total_usd numeric(12,2) NOT NULL,
    estado character varying(20) DEFAULT 'Pendiente'::character varying,
    fecha_compra timestamp with time zone DEFAULT timezone('utc'::text, now()),
    incluye_hotel boolean DEFAULT false,
    incluye_entrada boolean DEFAULT false,
    incluye_vuelo boolean DEFAULT false,
    incluye_transporte boolean DEFAULT false,
    id_evento uuid,
    CONSTRAINT reservas_estado_check CHECK (((estado)::text = ANY ((ARRAY['Pendiente'::character varying, 'Pagada'::character varying, 'Cancelada'::character varying])::text[])))
);


--
-- Name: vuelos; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.vuelos (
    id_vuelo uuid DEFAULT gen_random_uuid() NOT NULL,
    aerolinea character varying(100) NOT NULL,
    origen_id_ciudad uuid NOT NULL,
    destino_id_ciudad uuid NOT NULL,
    fecha_salida timestamp with time zone NOT NULL,
    fecha_llegada timestamp with time zone NOT NULL,
    precio_usd numeric(10,2) NOT NULL,
    stock_asientos integer DEFAULT 0 NOT NULL,
    created_at timestamp with time zone DEFAULT timezone('utc'::text, now())
);


--
-- Name: circuitos circuitos_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.circuitos
    ADD CONSTRAINT circuitos_pkey PRIMARY KEY (id_circuito);


--
-- Name: ciudades ciudades_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ciudades
    ADD CONSTRAINT ciudades_pkey PRIMARY KEY (id_ciudad);


--
-- Name: clientes clientes_email_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.clientes
    ADD CONSTRAINT clientes_email_key UNIQUE (email);


--
-- Name: clientes clientes_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.clientes
    ADD CONSTRAINT clientes_pkey PRIMARY KEY (id_cliente);


--
-- Name: entradas_gradas entradas_gradas_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.entradas_gradas
    ADD CONSTRAINT entradas_gradas_pkey PRIMARY KEY (id_entrada);


--
-- Name: eventos_f1 eventos_f1_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.eventos_f1
    ADD CONSTRAINT eventos_f1_pkey PRIMARY KEY (id_evento);


--
-- Name: habitaciones_hotel habitaciones_hotel_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.habitaciones_hotel
    ADD CONSTRAINT habitaciones_hotel_pkey PRIMARY KEY (id_habitacion);


--
-- Name: hoteles hoteles_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.hoteles
    ADD CONSTRAINT hoteles_pkey PRIMARY KEY (id_hotel);


--
-- Name: metodos_pago metodos_pago_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.metodos_pago
    ADD CONSTRAINT metodos_pago_pkey PRIMARY KEY (id_metodo);


--
-- Name: notificaciones notificaciones_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.notificaciones
    ADD CONSTRAINT notificaciones_pkey PRIMARY KEY (id_notificacion);


--
-- Name: paises paises_codigo_iso_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.paises
    ADD CONSTRAINT paises_codigo_iso_key UNIQUE (codigo_iso);


--
-- Name: paises paises_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.paises
    ADD CONSTRAINT paises_pkey PRIMARY KEY (id_pais);


--
-- Name: reserva_detalle_entradas reserva_detalle_entradas_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.reserva_detalle_entradas
    ADD CONSTRAINT reserva_detalle_entradas_pkey PRIMARY KEY (id_detalle_entrada);


--
-- Name: reserva_detalle_hoteles reserva_detalle_hoteles_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.reserva_detalle_hoteles
    ADD CONSTRAINT reserva_detalle_hoteles_pkey PRIMARY KEY (id_detalle_hotel);


--
-- Name: reserva_detalle_vuelos reserva_detalle_vuelos_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.reserva_detalle_vuelos
    ADD CONSTRAINT reserva_detalle_vuelos_pkey PRIMARY KEY (id_detalle_vuelo);


--
-- Name: reservas reservas_codigo_confirmacion_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.reservas
    ADD CONSTRAINT reservas_codigo_confirmacion_key UNIQUE (codigo_confirmacion);


--
-- Name: reservas reservas_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.reservas
    ADD CONSTRAINT reservas_pkey PRIMARY KEY (id_reserva);


--
-- Name: vuelos vuelos_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.vuelos
    ADD CONSTRAINT vuelos_pkey PRIMARY KEY (id_vuelo);


--
-- Name: idx_circuitos_id_ciudad; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_circuitos_id_ciudad ON public.circuitos USING btree (id_ciudad);


--
-- Name: idx_circuitos_nombre; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_circuitos_nombre ON public.circuitos USING btree (nombre);


--
-- Name: idx_ciudades_id_pais; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_ciudades_id_pais ON public.ciudades USING btree (id_pais);


--
-- Name: idx_ciudades_nombre; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_ciudades_nombre ON public.ciudades USING btree (nombre);


--
-- Name: idx_eventos_f1_estado; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_eventos_f1_estado ON public.eventos_f1 USING btree (estado);


--
-- Name: idx_eventos_f1_fecha_inicio; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_eventos_f1_fecha_inicio ON public.eventos_f1 USING btree (fecha_inicio);


--
-- Name: idx_eventos_f1_id_circuito; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_eventos_f1_id_circuito ON public.eventos_f1 USING btree (id_circuito);


--
-- Name: idx_eventos_f1_temp_fecha; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_eventos_f1_temp_fecha ON public.eventos_f1 USING btree (temporada, fecha_inicio);


--
-- Name: idx_eventos_f1_temporada; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_eventos_f1_temporada ON public.eventos_f1 USING btree (temporada);


--
-- Name: idx_notificaciones_creado_en; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_notificaciones_creado_en ON public.notificaciones USING btree (creado_en DESC);


--
-- Name: idx_notificaciones_id_usuario; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_notificaciones_id_usuario ON public.notificaciones USING btree (id_usuario);


--
-- Name: idx_notificaciones_usuario_leido; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_notificaciones_usuario_leido ON public.notificaciones USING btree (id_usuario, leido);


--
-- Name: idx_paises_continente; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_paises_continente ON public.paises USING btree (continente);


--
-- Name: idx_reservas_id_evento; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_reservas_id_evento ON public.reservas USING btree (id_evento);


--
-- Name: circuitos circuitos_id_ciudad_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.circuitos
    ADD CONSTRAINT circuitos_id_ciudad_fkey FOREIGN KEY (id_ciudad) REFERENCES public.ciudades(id_ciudad) ON DELETE RESTRICT;


--
-- Name: ciudades ciudades_id_pais_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ciudades
    ADD CONSTRAINT ciudades_id_pais_fkey FOREIGN KEY (id_pais) REFERENCES public.paises(id_pais) ON DELETE CASCADE;


--
-- Name: entradas_gradas entradas_gradas_id_evento_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.entradas_gradas
    ADD CONSTRAINT entradas_gradas_id_evento_fkey FOREIGN KEY (id_evento) REFERENCES public.eventos_f1(id_evento) ON DELETE CASCADE;


--
-- Name: eventos_f1 eventos_f1_id_circuito_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.eventos_f1
    ADD CONSTRAINT eventos_f1_id_circuito_fkey FOREIGN KEY (id_circuito) REFERENCES public.circuitos(id_circuito) ON DELETE CASCADE;


--
-- Name: habitaciones_hotel habitaciones_hotel_id_hotel_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.habitaciones_hotel
    ADD CONSTRAINT habitaciones_hotel_id_hotel_fkey FOREIGN KEY (id_hotel) REFERENCES public.hoteles(id_hotel) ON DELETE CASCADE;


--
-- Name: hoteles hoteles_id_ciudad_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.hoteles
    ADD CONSTRAINT hoteles_id_ciudad_fkey FOREIGN KEY (id_ciudad) REFERENCES public.ciudades(id_ciudad) ON DELETE RESTRICT;


--
-- Name: metodos_pago metodos_pago_id_cliente_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.metodos_pago
    ADD CONSTRAINT metodos_pago_id_cliente_fkey FOREIGN KEY (id_cliente) REFERENCES public.clientes(id_cliente) ON DELETE CASCADE;


--
-- Name: reserva_detalle_entradas reserva_detalle_entradas_id_entrada_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.reserva_detalle_entradas
    ADD CONSTRAINT reserva_detalle_entradas_id_entrada_fkey FOREIGN KEY (id_entrada) REFERENCES public.entradas_gradas(id_entrada) ON DELETE RESTRICT;


--
-- Name: reserva_detalle_entradas reserva_detalle_entradas_id_reserva_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.reserva_detalle_entradas
    ADD CONSTRAINT reserva_detalle_entradas_id_reserva_fkey FOREIGN KEY (id_reserva) REFERENCES public.reservas(id_reserva) ON DELETE CASCADE;


--
-- Name: reserva_detalle_hoteles reserva_detalle_hoteles_id_habitacion_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.reserva_detalle_hoteles
    ADD CONSTRAINT reserva_detalle_hoteles_id_habitacion_fkey FOREIGN KEY (id_habitacion) REFERENCES public.habitaciones_hotel(id_habitacion) ON DELETE RESTRICT;


--
-- Name: reserva_detalle_hoteles reserva_detalle_hoteles_id_reserva_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.reserva_detalle_hoteles
    ADD CONSTRAINT reserva_detalle_hoteles_id_reserva_fkey FOREIGN KEY (id_reserva) REFERENCES public.reservas(id_reserva) ON DELETE CASCADE;


--
-- Name: reserva_detalle_vuelos reserva_detalle_vuelos_id_reserva_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.reserva_detalle_vuelos
    ADD CONSTRAINT reserva_detalle_vuelos_id_reserva_fkey FOREIGN KEY (id_reserva) REFERENCES public.reservas(id_reserva) ON DELETE CASCADE;


--
-- Name: reserva_detalle_vuelos reserva_detalle_vuelos_id_vuelo_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.reserva_detalle_vuelos
    ADD CONSTRAINT reserva_detalle_vuelos_id_vuelo_fkey FOREIGN KEY (id_vuelo) REFERENCES public.vuelos(id_vuelo) ON DELETE RESTRICT;


--
-- Name: reservas reservas_id_cliente_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.reservas
    ADD CONSTRAINT reservas_id_cliente_fkey FOREIGN KEY (id_cliente) REFERENCES public.clientes(id_cliente) ON DELETE RESTRICT;


--
-- Name: reservas reservas_id_evento_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.reservas
    ADD CONSTRAINT reservas_id_evento_fkey FOREIGN KEY (id_evento) REFERENCES public.eventos_f1(id_evento);


--
-- Name: reservas reservas_id_metodo_pago_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.reservas
    ADD CONSTRAINT reservas_id_metodo_pago_fkey FOREIGN KEY (id_metodo_pago) REFERENCES public.metodos_pago(id_metodo) ON DELETE SET NULL;


--
-- Name: vuelos vuelos_destino_id_ciudad_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.vuelos
    ADD CONSTRAINT vuelos_destino_id_ciudad_fkey FOREIGN KEY (destino_id_ciudad) REFERENCES public.ciudades(id_ciudad) ON DELETE RESTRICT;


--
-- Name: vuelos vuelos_origen_id_ciudad_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.vuelos
    ADD CONSTRAINT vuelos_origen_id_ciudad_fkey FOREIGN KEY (origen_id_ciudad) REFERENCES public.ciudades(id_ciudad) ON DELETE RESTRICT;


--
-- Name: clientes Enable users to view their own data only; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Enable users to view their own data only" ON public.clientes FOR SELECT TO authenticated USING ((( SELECT auth.uid() AS uid) = id_cliente));


--
-- Name: circuitos; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.circuitos ENABLE ROW LEVEL SECURITY;

--
-- Name: ciudades; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.ciudades ENABLE ROW LEVEL SECURITY;

--
-- Name: clientes; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.clientes ENABLE ROW LEVEL SECURITY;

--
-- Name: entradas_gradas; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.entradas_gradas ENABLE ROW LEVEL SECURITY;

--
-- Name: eventos_f1; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.eventos_f1 ENABLE ROW LEVEL SECURITY;

--
-- Name: habitaciones_hotel; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.habitaciones_hotel ENABLE ROW LEVEL SECURITY;

--
-- Name: hoteles; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.hoteles ENABLE ROW LEVEL SECURITY;

--
-- Name: metodos_pago; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.metodos_pago ENABLE ROW LEVEL SECURITY;

--
-- Name: notificaciones; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.notificaciones ENABLE ROW LEVEL SECURITY;

--
-- Name: paises; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.paises ENABLE ROW LEVEL SECURITY;

--
-- Name: reserva_detalle_entradas; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.reserva_detalle_entradas ENABLE ROW LEVEL SECURITY;

--
-- Name: reserva_detalle_hoteles; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.reserva_detalle_hoteles ENABLE ROW LEVEL SECURITY;

--
-- Name: reserva_detalle_vuelos; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.reserva_detalle_vuelos ENABLE ROW LEVEL SECURITY;

--
-- Name: reservas; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.reservas ENABLE ROW LEVEL SECURITY;

--
-- Name: vuelos; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.vuelos ENABLE ROW LEVEL SECURITY;

--
-- PostgreSQL database dump complete
--

\unrestrict OfN0Ze24QLeSyW8PlH4y8yJ8MWZsEkTvBxtcKxxXQkZoS54OxO2BW3zcMaKsJ5n

