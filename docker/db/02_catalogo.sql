--
-- PostgreSQL database dump
--

\restrict H8cYxhUEcsH0IcdFmgMQiWcT4MBYhl7NWpe1l7AVQhAaWvS8cgDK0Lf9NoJhLyP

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
-- Data for Name: paises; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.paises (id_pais, nombre, codigo_iso, created_at, continente) FROM stdin;
2b52f502-5a32-4b99-823d-6c4c4c184c28	España	ES	2026-09-09 12:43:34.722688+00	europe
fa344f51-9451-4a45-a7b5-3891b09ad938	Azerbaiyán	AZ	2026-09-09 12:43:34.722688+00	europe
dfd934e8-ea08-4a24-8cce-767fa7aeb3ab	Singapur	SG	2026-09-09 12:43:34.722688+00	asia
596464d6-5bb2-45e3-a7b1-d85662e68c70	Estados Unidos	US	2026-09-09 12:43:34.722688+00	north-america
61454785-7e55-43c5-8f2e-dd6408ae04aa	México	MX	2026-09-09 12:43:34.722688+00	latin-america
7442201b-d234-4086-b2c7-48e57526e9fb	Brasil	BR	2026-09-09 12:43:34.722688+00	latin-america
7b5a6a9f-313a-48a5-a8b3-e37eb6d60775	Qatar	QA	2026-09-09 12:43:34.722688+00	middle-east
fd6d5a81-cdc4-4f82-a850-f7a19579b57d	Emiratos Árabes Unidos	AE	2026-09-09 12:43:34.722688+00	middle-east
11111111-0000-4000-8000-000000000001	Argentina	AR	2026-09-28 18:10:18.969719+00	latin-america
959509d8-ca7c-4ff2-aafe-4fef5724cc72	Bahréin	BH	2026-09-28 23:28:44.400174+00	middle-east
3490deba-6d60-4fc3-96b4-812047d894e0	Arabia Saudita	SA	2026-09-28 23:28:44.400174+00	middle-east
e73da3da-bf53-420c-b863-276d906b5f9c	Australia	AU	2026-09-28 23:28:44.400174+00	asia
79339fab-1f4f-4796-bea2-9d7f578fafae	Japón	JP	2026-09-28 23:28:44.400174+00	asia
6e155b4b-f6f4-45ba-9d18-6b6ead7bf2d2	China	CN	2026-09-28 23:28:44.400174+00	asia
2e0136fa-4e79-43ce-bd68-295f78619730	Canadá	CA	2026-09-28 23:28:44.400174+00	north-america
fd9d7f6c-3a80-41ec-bedb-df28ade5033f	Mónaco	MC	2026-09-28 23:28:44.400174+00	europe
d3e9fd9a-d564-49b1-af0a-3c0b8b88f327	Portugal	PT	2026-09-28 23:28:44.400174+00	europe
1e30c15f-6fca-4989-a73d-2f836654eadb	Reino Unido	GB	2026-09-28 23:28:44.400174+00	europe
\.


--
-- Data for Name: ciudades; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.ciudades (id_ciudad, id_pais, nombre, created_at) FROM stdin;
34053323-6e73-47d9-b306-b4dc8df920cb	2b52f502-5a32-4b99-823d-6c4c4c184c28	Madrid	2026-09-09 12:43:34.722688+00
a010620b-e30a-48c6-8b2a-21ec0b18bb90	fa344f51-9451-4a45-a7b5-3891b09ad938	Bakú	2026-09-09 12:43:34.722688+00
1c3915ad-97c0-46cf-9a93-d73826bee539	dfd934e8-ea08-4a24-8cce-767fa7aeb3ab	Singapur	2026-09-09 12:43:34.722688+00
6f9d5fbb-c1a3-492e-a625-1cb1942282a6	596464d6-5bb2-45e3-a7b1-d85662e68c70	Austin	2026-09-09 12:43:34.722688+00
0ddcaf82-55ca-4c1c-af87-b777acca60d4	596464d6-5bb2-45e3-a7b1-d85662e68c70	Las Vegas	2026-09-09 12:43:34.722688+00
c3be3c61-bb7c-433b-8249-b59b1eba96c9	61454785-7e55-43c5-8f2e-dd6408ae04aa	Ciudad de México	2026-09-09 12:43:34.722688+00
a81419b4-d2d2-4bc7-9255-7db766e71a32	7b5a6a9f-313a-48a5-a8b3-e37eb6d60775	Lusail	2026-09-09 12:43:34.722688+00
d028fc05-78cd-4dd8-96d0-9134ff624468	fd6d5a81-cdc4-4f82-a850-f7a19579b57d	Abu Dabi	2026-09-09 12:43:34.722688+00
22222222-0000-4000-8000-000000000001	11111111-0000-4000-8000-000000000001	Buenos Aires	2026-09-28 18:10:18.969719+00
4501eeb9-010b-468a-9024-4343f698cf58	7442201b-d234-4086-b2c7-48e57526e9fb	Sao Paulo	2026-09-09 12:43:34.722688+00
3e1f5f36-aae4-4499-a3bf-469698515167	959509d8-ca7c-4ff2-aafe-4fef5724cc72	Sakhir	2026-09-28 23:28:44.400174+00
f8dcf9af-df06-4f0c-a72e-ae8100c9a7d2	3490deba-6d60-4fc3-96b4-812047d894e0	Yeda	2026-09-28 23:28:44.400174+00
545e94e2-b90e-4b1d-9a65-ed9f85710b00	e73da3da-bf53-420c-b863-276d906b5f9c	Melbourne	2026-09-28 23:28:44.400174+00
afc1ef81-973a-4a82-a904-4e9fbf0688ba	79339fab-1f4f-4796-bea2-9d7f578fafae	Suzuka	2026-09-28 23:28:44.400174+00
66215536-b554-4028-90b0-be74b485f913	6e155b4b-f6f4-45ba-9d18-6b6ead7bf2d2	Shanghái	2026-09-28 23:28:44.400174+00
b1044436-1e90-4ea4-aa04-a6be47db01d2	596464d6-5bb2-45e3-a7b1-d85662e68c70	Miami	2026-09-28 23:28:44.400174+00
36851257-396b-48fa-9539-219a07248dc0	2e0136fa-4e79-43ce-bd68-295f78619730	Montreal	2026-09-28 23:28:44.400174+00
4feae55b-e6e4-4d97-b62c-bc55a501af51	fd9d7f6c-3a80-41ec-bedb-df28ade5033f	Montecarlo	2026-09-28 23:28:44.400174+00
05e3a519-00e1-47a3-8c56-c3e6f5a06514	d3e9fd9a-d564-49b1-af0a-3c0b8b88f327	Portimão	2026-09-28 23:28:44.400174+00
909dfe29-dd7d-41ba-a580-545d1443b2b6	1e30c15f-6fca-4989-a73d-2f836654eadb	Silverstone	2026-09-28 23:28:44.400174+00
\.


--
-- Data for Name: circuitos; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.circuitos (id_circuito, id_ciudad, nombre, longitud_km, curvas, vueltas, mapa_svg_url, created_at, capacidad, record, velocidad_maxima, maximo_ganador, circuit_svg_url) FROM stdin;
40aa6ffa-30ad-4def-8b65-be66cfbb796f	34053323-6e73-47d9-b306-b4dc8df920cb	Circuito de Madring (IFEMA)	5.416	22	56	public\\races\\madrid.png	2026-09-09 12:43:34.722688+00	110,000	1:35.587	340	Andrea Kimi Antonelli	public\\circuit\\madrid.svg
64f00acc-8cce-4e72-83da-fde9133906c0	3e1f5f36-aae4-4499-a3bf-469698515167	Bahrain International Circuit	5.412	15	57	public\\races\\bahrain.jpg	2026-09-28 23:28:44.400174+00	70,000	1:31.447	325	Lewis Hamilton	public\\circuit\\bahrein.svg
71ef5553-abcd-4f67-9d50-5b34e66f66da	4feae55b-e6e4-4d97-b62c-bc55a501af51	Circuit de Monaco	3.337	19	78	public\\races\\monaco.jpg	2026-09-28 23:28:44.400174+00	37,000	1:12.909	290	Ayrton Senna	public\\circuit\\monaco.svg
8b57fe87-7a77-426e-b51c-9061ee3efa63	b1044436-1e90-4ea4-aa04-a6be47db01d2	Miami International Autodrome	5.412	19	57	public\\races\\miami.png	2026-09-28 23:28:44.400174+00	85,000	1:29.708	340	Max Verstappen	public\\circuit\\miami.svg
9df239f6-96c7-4688-8f5d-6d910ede563f	a81419b4-d2d2-4bc7-9255-7db766e71a32	Lusail International Circuit	5.419	16	57	public\\races\\qtar.jpg	2026-09-09 12:43:34.722688+00	80,000	1:24.319	340	Max Verstappen/Lewis Hamilton	public\\circuit\\qatar.svg
a79a50c3-db28-47f2-9ca8-efdb6a569bbe	afc1ef81-973a-4a82-a904-4e9fbf0688ba	Suzuka International Racing Course	5.807	18	53	public\\races\\Japan.jpg	2026-09-28 23:28:44.400174+00	155,000	1:30.983	330	Michael Schumacher	public\\circuit\\japan.svg
b8703ad1-177b-4a1b-9790-9b0ce2902275	c3be3c61-bb7c-433b-8249-b59b1eba96c9	Autódromo Hermanos Rodríguez	4.304	17	71	public\\races\\mejico.jpg	2026-09-09 12:43:34.722688+00	110,000	1:17.774	350	Max Verstappen	public\\circuit\\mexico.svg
be06f8df-95af-46fe-a920-de122e44d01b	909dfe29-dd7d-41ba-a580-545d1443b2b6	Silverstone Circuit	5.891	18	52	public\\races\\silverstone.jpg	2026-09-28 23:28:44.400174+00	150,000	1:27.097	330	Lewis Hamilton	public\\circuit\\silverstone.svg
cabc9923-8d01-415c-83ba-69bb1f1e5995	545e94e2-b90e-4b1d-9a65-ed9f85710b00	Albert Park Circuit	5.278	14	58	public\\races\\albert-park.jpg	2026-09-28 23:28:44.400174+00	130,000	1:19.813	325	Michael Schumacher	public\\circuit\\albert-park.svg
d41ea128-595c-4a1a-a0b9-203c11736769	1c3915ad-97c0-46cf-9a93-d73826bee539	Marina Bay Street Circuit	4.940	19	62	public\\races\\signapur.jpg	2026-09-09 12:43:34.722688+00	90,000	1:35.867	320	Sebastian Vettel	public\\circuit\\singapour.svg
d75cf964-2ab5-4668-9655-6bad5af79cdf	66215536-b554-4028-90b0-be74b485f913	Shanghai International Circuit	5.451	16	56	public\\races\\china.png	2026-09-28 23:28:44.400174+00	200,000	1:32.238	340	Lewis Hamilton	public\\circuit\\china.svg
e0da66a0-7957-4d15-afe0-007f65edc85a	a010620b-e30a-48c6-8b2a-21ec0b18bb90	Baku City Circuit	6.003	20	51	public\\races\\baku.jpg	2026-09-09 12:43:34.722688+00	18,500	1:43.009	378	Sergio Pérez	public\\circuit\\baku.svg
edd86a83-f07a-4521-864b-2dff776f454e	36851257-396b-48fa-9539-219a07248dc0	Circuit Gilles Villeneuve	4.361	14	70	public\\races\\canada.png	2026-09-28 23:28:44.400174+00	100,000	1:13.078	340	Lewis Hamilton/Michael Schumacher	public\\circuit\\canada.svg
0ac98c92-b5f1-4bf0-b3fd-9ff24d750a31	0ddcaf82-55ca-4c1c-af87-b777acca60d4	Las Vegas Strip Circuit	6.201	17	50	public\\races\\las_vegas.jpg	2026-09-09 12:43:34.722688+00	100,000	1:35.490	350	Max Verstappen	public\\circuit\\las_vegas.svg
383888c6-cdb0-45aa-b044-9418ca49a67b	d028fc05-78cd-4dd8-96d0-9134ff624468	Yas Marina Circuit	5.281	16	58	public\\races\\yas_marina.jpg	2026-09-09 12:43:34.722688+00	60,000	1:26.103	335	Lewis Hamilton	public\\circuit\\yas_marina.svg
3edf972a-cc90-44de-8b94-bf8460182a76	6f9d5fbb-c1a3-492e-a625-1cb1942282a6	Circuit of the Americas	5.513	20	56	public\\races\\austin.jpg	2026-09-09 12:43:34.722688+00	120,000	1:36.169	330	Lewis Hamilton	public\\circuit\\austin.svg
404baafd-c8e0-4f26-957e-82167075ba8a	4501eeb9-010b-468a-9024-4343f698cf58	Autódromo José Carlos Pace (Interlagos)	4.309	15	71	public\\races\\interlagos.jpg	2026-09-09 12:43:34.722688+00	60,000	1:10.540	330	Michael Schumacher	public\\circuit\\sao_pablo.svg
fa9ef591-ff0f-48f4-9f98-3c72b7f61b39	f8dcf9af-df06-4f0c-a72e-ae8100c9a7d2	Jeddah Corniche Circuit	6.174	27	50	public\\races\\jedah.png	2026-09-28 23:28:44.400174+00	35,000	1:30.73	335	Max Verstappen	public\\circuit\\jedah.svg
963063b0-b0b0-4361-9202-e37c07ba5f2a	05e3a519-00e1-47a3-8c56-c3e6f5a06514	Autódromo Internacional do Algarve	4.653	15	66	public\\races\\portugal.jpg	2026-09-28 23:28:44.400174+00	100,000	1:18.750	290	Lewis Hamilton	public\\circuit\\portugal.svg
\.


--
-- Data for Name: eventos_f1; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.eventos_f1 (id_evento, id_circuito, temporada, fecha_inicio, fecha_fin, estado, created_at) FROM stdin;
992ae124-3d59-4adb-9fd2-f0e825c605e8	40aa6ffa-30ad-4def-8b65-be66cfbb796f	2026	2026-09-11	2026-09-13	Proximo	2026-09-09 12:43:34.722688+00
f1a34d7f-3f76-446b-bed9-22fced10166e	e0da66a0-7957-4d15-afe0-007f65edc85a	2026	2026-09-25	2026-09-27	Proximo	2026-09-09 12:43:34.722688+00
28780217-2728-4321-865d-db4de3d9ec26	d41ea128-595c-4a1a-a0b9-203c11736769	2026	2026-10-09	2026-10-11	Proximo	2026-09-09 12:43:34.722688+00
b3ebbdfa-a64b-4e3f-a0a8-782af0b5b472	3edf972a-cc90-44de-8b94-bf8460182a76	2026	2026-10-23	2026-10-25	Proximo	2026-09-09 12:43:34.722688+00
9f2762ef-6bde-4ee4-8c43-2a701e887162	b8703ad1-177b-4a1b-9790-9b0ce2902275	2026	2026-10-30	2026-11-01	Proximo	2026-09-09 12:43:34.722688+00
c25c1812-9ced-4f15-ad77-842e52214f05	404baafd-c8e0-4f26-957e-82167075ba8a	2026	2026-11-06	2026-11-08	Proximo	2026-09-09 12:43:34.722688+00
0807f206-e3b8-4855-9ea7-2f8b8db1cfb7	0ac98c92-b5f1-4bf0-b3fd-9ff24d750a31	2026	2026-11-19	2026-11-21	Proximo	2026-09-09 12:43:34.722688+00
4513e753-0b39-4dbd-84a1-01eb594cbf09	9df239f6-96c7-4688-8f5d-6d910ede563f	2026	2026-11-27	2026-11-29	Proximo	2026-09-09 12:43:34.722688+00
691efae9-acc9-4c45-95dc-210acf720d83	383888c6-cdb0-45aa-b044-9418ca49a67b	2026	2026-12-04	2026-12-06	Proximo	2026-09-09 12:43:34.722688+00
a3308380-0283-407f-b5ff-57162191f6dd	64f00acc-8cce-4e72-83da-fde9133906c0	2027	2027-03-12	2027-03-14	Proximo	2026-09-28 23:28:44.400174+00
7d9898d0-9288-4346-9f4b-f05c53ca97d7	fa9ef591-ff0f-48f4-9f98-3c72b7f61b39	2027	2027-03-19	2027-03-21	Proximo	2026-09-28 23:28:44.400174+00
8dcec172-eff8-4d21-bd7e-3a2fa463f109	cabc9923-8d01-415c-83ba-69bb1f1e5995	2027	2027-04-02	2027-04-04	Proximo	2026-09-28 23:28:44.400174+00
a63a9d28-66c4-474b-bd18-7af4153742a8	a79a50c3-db28-47f2-9ca8-efdb6a569bbe	2027	2027-04-09	2027-04-11	Proximo	2026-09-28 23:28:44.400174+00
7f18728f-2bd2-4a39-902f-ee793116a49c	d75cf964-2ab5-4668-9655-6bad5af79cdf	2027	2027-04-16	2027-04-18	Proximo	2026-09-28 23:28:44.400174+00
be293f66-3c56-4026-82a2-1ff2f5745123	8b57fe87-7a77-426e-b51c-9061ee3efa63	2027	2027-04-30	2027-05-02	Proximo	2026-09-28 23:28:44.400174+00
92bca9cd-9adf-4719-8ef8-968dab71725d	edd86a83-f07a-4521-864b-2dff776f454e	2027	2027-05-21	2027-05-23	Proximo	2026-09-28 23:28:44.400174+00
c70b90fa-9daf-4f4c-b0be-ee77cdf54cf4	71ef5553-abcd-4f67-9d50-5b34e66f66da	2027	2027-06-04	2027-06-06	Proximo	2026-09-28 23:28:44.400174+00
ae4d7695-9767-4d39-94e2-3d02fb5e6236	963063b0-b0b0-4361-9202-e37c07ba5f2a	2027	2027-06-18	2027-06-20	Proximo	2026-09-28 23:28:44.400174+00
6a75b6a1-685a-40f5-a5d2-a94f7365d1a4	be06f8df-95af-46fe-a920-de122e44d01b	2027	2027-07-02	2027-07-04	Proximo	2026-09-28 23:28:44.400174+00
\.


--
-- Data for Name: hoteles; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.hoteles (id_hotel, id_ciudad, nombre, estrellas, distancia_circuito_km, ofrece_traslado, imagen_principal_url, created_at) FROM stdin;
8f44803a-3be9-4d49-83e3-f56fdb43b77c	34053323-6e73-47d9-b306-b4dc8df920cb	Hotel Rey Arturo Burgos	3	16.90	f	https://cf.bstatic.com/xdata/images/hotel/square500/683048303.jpg?k=fd6a62d46a68789cd393d3a96f1ec21b28f547a5e91a8e0813b04d5287961fe2&o=	2026-09-29 02:02:45.73371+00
ad6b305e-8f76-4f92-b8ba-6d96f552149e	34053323-6e73-47d9-b306-b4dc8df920cb	Silken Gran Teatro	4	12.50	t	https://cf.bstatic.com/xdata/images/hotel/square500/529763801.jpg?k=e68c37b0c91049188ca99a9aa806dd253d00273e097a23d611e9f604a5202aa9&o=	2026-09-29 02:02:45.73371+00
d263b40b-25d1-4a3c-96ac-9f4856de2fb5	34053323-6e73-47d9-b306-b4dc8df920cb	HOSTAL FRANCISCO SALINAS	2	12.80	f	https://cf.bstatic.com/xdata/images/hotel/square500/305158631.jpg?k=0d455df106c77415f360706c4146ebc2660a26b69992f8aa76846527e276872b&o=	2026-09-29 02:02:45.73371+00
a91da52f-1c35-4d60-b9a6-17804ddaf695	34053323-6e73-47d9-b306-b4dc8df920cb	Hotel Norte y Londres	2	16.00	f	https://cf.bstatic.com/xdata/images/hotel/square500/7387630.jpg?k=66722724a2ec278bce98a1b67006c15efa0a70c5214be7f2681d89ec7fc01df3&o=	2026-09-29 02:02:45.73371+00
4e9f6641-969a-4601-84ce-05815c17a71f	34053323-6e73-47d9-b306-b4dc8df920cb	El Jardín de María Luisa Suites	4	16.50	t	https://cf.bstatic.com/xdata/images/hotel/square500/592321746.jpg?k=e402445f222749838c390fe424adb8a5767deff4d3249003caae1d23ee02fea3&o=	2026-09-29 02:02:45.73371+00
204b0b0c-2207-4c41-96d8-e8a379b1a6c5	34053323-6e73-47d9-b306-b4dc8df920cb	GUMERFLAT PATIO-Yaard, Parking &, WiFi Fibra Free, Downtown	4	13.50	t	https://cf.bstatic.com/xdata/images/hotel/square500/661256142.jpg?k=5e43449212c2254eb97abdbe339a9b5df3717989ace13dca7ee0fa051b87e35c&o=	2026-09-29 02:02:45.73371+00
92ec4af9-2024-42e4-ad81-e9a9f9991f2b	34053323-6e73-47d9-b306-b4dc8df920cb	Calera 2	3	16.40	f	https://cf.bstatic.com/xdata/images/hotel/square500/588385856.jpg?k=c3c505462c931ffcf85ebbb5a7e99061807214c510d019aca5f8d1430341d078&o=	2026-09-29 02:02:45.73371+00
c7e667f6-594e-4053-9c44-cd10493dd952	34053323-6e73-47d9-b306-b4dc8df920cb	Spirit Hotel Ciudad de Burgos	3	14.20	f	https://cf.bstatic.com/xdata/images/hotel/square500/547587765.jpg?k=ff3c18c0a99b863a9fda8c9e827bb16ef23469c445d94e436bc2066d1e200fb4&o=	2026-09-29 02:02:45.73371+00
7ee294e6-c1bd-46a3-a008-b3f65c4d56d1	34053323-6e73-47d9-b306-b4dc8df920cb	Hotel Rural El Majuelo	3	16.40	f	https://cf.bstatic.com/xdata/images/hotel/square500/787294440.jpg?k=57873b8439560dceca3ed5e764a5ea562bfa6493697015191bc4818101d63847&o=	2026-09-29 02:02:45.734712+00
32827f6e-ca8c-487a-a149-8a8d45b91106	34053323-6e73-47d9-b306-b4dc8df920cb	Hotel Río Cabia	3	16.40	f	https://cf.bstatic.com/xdata/images/hotel/square500/12919803.jpg?k=c45642c38d1f42a0422c247a7f17bfca2a3405dbecaebeb54c9e051068a866bf&o=	2026-09-29 02:02:45.734712+00
e866632e-e3bf-48f5-b5a6-99063a569a3b	34053323-6e73-47d9-b306-b4dc8df920cb	Las Loras del Brullés · Alojamiento en Villadiego	4	13.00	t	https://cf.bstatic.com/xdata/images/hotel/square500/891713651.jpg?k=7bcf983002620ae4f63d255d388e5749a3f61deae49b35f87f796712cfb2ed07&o=	2026-09-29 02:02:45.734712+00
95a9d72f-e942-4906-9d25-2c607adf3919	34053323-6e73-47d9-b306-b4dc8df920cb	Hotel El Peregrino	2	14.40	f	https://cf.bstatic.com/xdata/images/hotel/square500/252858108.jpg?k=37c991c895fc37dc0839188bab6a1b2669e462d0c0d1ff939cdd6da70b4b6173&o=	2026-09-29 02:02:45.734712+00
6ba29dc1-e55a-4989-bc0f-036e7246c0ba	a010620b-e30a-48c6-8b2a-21ec0b18bb90	OYO 473 Ranchotel Drive-in	3	1.90	f	https://cf.bstatic.com/xdata/images/hotel/square500/225893163.jpg?k=17c5908fd9f9cc4a1a93050034030009c440df48c2e86adb58ebc5acb8c219f7&o=	2026-09-29 02:03:04.075901+00
3a684a93-2224-4876-a06a-5b28f38f551b	a010620b-e30a-48c6-8b2a-21ec0b18bb90	Neat Unit in Holland Park Southwoods	3	2.00	f	https://cf.bstatic.com/xdata/images/hotel/square500/490686516.jpg?k=cf4d428a32759997031740145bb3430ec5e92933a81aa16bb1268003dc510965&o=	2026-09-29 02:03:04.075901+00
93aa02d9-3c14-4b94-9f1e-bbdd787506ba	a010620b-e30a-48c6-8b2a-21ec0b18bb90	OYO 195 Ranchotel - Biñan	3	3.80	f	https://cf.bstatic.com/xdata/images/hotel/square500/668077492.jpg?k=bce73dd313a331636851aef5ea7c1aa3106f57e2d38def51a92162ba09ad2e1c&o=	2026-09-29 02:03:04.075901+00
ac7009a1-e955-43f9-a195-dc45dca4124a	a010620b-e30a-48c6-8b2a-21ec0b18bb90	1Bedroom, living room w balcony ADHI staycation	5	1.10	t	https://cf.bstatic.com/xdata/images/hotel/square500/754393983.jpg?k=38054efbea38c11f1905ac47691a75389f6b3684a68dffe558eefca3bec829db&o=	2026-09-29 02:03:04.075901+00
c7c87aa6-cab0-480b-a6a1-c065434707b1	a010620b-e30a-48c6-8b2a-21ec0b18bb90	Condo Near Southwoods Mall Splash Island SLEX Exit	3	1.20	f	https://cf.bstatic.com/xdata/images/hotel/square500/845363295.jpg?k=c42cfd1ea579937987ee3416549974b3dba96e7540c3c6feab100820ddad117c&o=	2026-09-29 02:03:04.075901+00
88c6ffda-5bd8-43bb-ada4-4cdd8eac8e61	a010620b-e30a-48c6-8b2a-21ec0b18bb90	LEAF RESIDENCES MUNTINLUPA - M&G Staycation	5	3.80	t	https://cf.bstatic.com/xdata/images/hotel/square500/730599667.jpg?k=d54efc53d7b49e8f5cb6a2635e222b06edbe2b4aec1f0b56d9e8e2d507086d4d&o=	2026-09-29 02:03:04.075901+00
987eff4c-8113-4e2d-b0c2-d13b2c59a9a8	a010620b-e30a-48c6-8b2a-21ec0b18bb90	Leaf residences 2bedroom Muntinlupa	5	0.80	t	https://cf.bstatic.com/xdata/images/hotel/square500/697519175.jpg?k=77d4aaa31219eff3dac5b7363762c6c15df7eed2a23f947a7442e914dcf56fe6&o=	2026-09-29 02:03:04.075901+00
d88a7570-34a9-440a-8222-eec1c5408183	a010620b-e30a-48c6-8b2a-21ec0b18bb90	Leaf Residences Alabang Muntinlupa Condotel	4	3.00	t	https://cf.bstatic.com/xdata/images/hotel/square500/664924211.jpg?k=26e1f4a31ddccc862ec15f86762d7f887beb4b51e1c4786be8d968d263aa0c72&o=	2026-09-29 02:03:04.075901+00
a094db7f-aa76-4ec0-9145-afb330eacc23	a010620b-e30a-48c6-8b2a-21ec0b18bb90	Getaway Haven at Southwoods, Biñan with Fast Internet	5	1.40	t	https://cf.bstatic.com/xdata/images/hotel/square500/670865961.jpg?k=922fe15072d6e1562b87ec6e5992b5026af953838d3ce5b25f6aef9e01194eb6&o=	2026-09-29 02:03:04.075901+00
0e956598-7c40-46c9-9fce-cf349e9cd6eb	a010620b-e30a-48c6-8b2a-21ec0b18bb90	R and K Staycation	2	1.70	f	https://cf.bstatic.com/xdata/images/hotel/square500/825296890.jpg?k=5fb319434ca9fae2468b3b1fca241fd06b4e8090dd54ee77dba39fc639df0fd7&o=	2026-09-29 02:03:04.075901+00
0d3824a6-f991-48fd-81ab-c46f3631194d	a010620b-e30a-48c6-8b2a-21ec0b18bb90	RedDoorz near SM City Muntinlupa	2	0.80	f	https://cf.bstatic.com/xdata/images/hotel/square500/547552900.jpg?k=5276e67ed60d616efe6ca2298df3e321090f01eae76d4c42123297bcad9027dc&o=	2026-09-29 02:03:04.075901+00
ce4a5471-cd50-4685-b122-441d0a39d05b	a010620b-e30a-48c6-8b2a-21ec0b18bb90	J&A Cozy Calm Stay	3	0.80	f	https://cf.bstatic.com/xdata/images/hotel/square500/784824031.jpg?k=dcd0a64c582d5ceff35ba6c18a2fccbb3bd127cfde1aa94eeb4e17a83cbdcd60&o=	2026-09-29 02:03:04.075901+00
40c2c96a-c21e-48d6-a2dc-ec6fda6b77bf	a010620b-e30a-48c6-8b2a-21ec0b18bb90	RedDoorz at Joels Apartelle	1	4.70	f	https://cf.bstatic.com/xdata/images/hotel/square500/590330119.jpg?k=6de0ad14a75aeb59027656df39d742da3be7f6f7cd0d395d53c4f98f55f09f77&o=	2026-09-29 02:03:04.075901+00
4d5ff7cc-e7d1-4eba-99d0-d1b93f2b873a	a010620b-e30a-48c6-8b2a-21ec0b18bb90	Leaf Residences	3	1.10	f	https://cf.bstatic.com/xdata/images/hotel/square500/798147697.jpg?k=94f53d51188c3b43498f91ad9cf1d07424be3309120148b7958acfacb537742d&o=	2026-09-29 02:03:04.075901+00
f5b49a8e-ea69-48f2-b044-762eb74ff64e	a010620b-e30a-48c6-8b2a-21ec0b18bb90	Athlete's House	4	0.80	t	https://cf.bstatic.com/xdata/images/hotel/square500/533035059.jpg?k=494e16a9bfe69e75225757683347a0dde3d34cc495c0f31b04cb962bb4b12da1&o=	2026-09-29 02:03:04.075901+00
ba096554-a5c2-4702-9bc4-b0f9418f6571	a010620b-e30a-48c6-8b2a-21ec0b18bb90	Elijah Hotel Dasmarinas City Cavite	4	0.90	t	https://cf.bstatic.com/xdata/images/hotel/square500/826780024.jpg?k=50e67717623947e5c20af9f8cf32f553a64320a0e00d7fb4d723ed262565d525&o=	2026-09-29 02:03:04.075901+00
a468a251-c83f-4522-ab5e-34904109c003	a010620b-e30a-48c6-8b2a-21ec0b18bb90	Somerset Alabang Manila	4	0.80	t	https://cf.bstatic.com/xdata/images/hotel/square500/331061966.jpg?k=3de6cd128f5ae09bec1d20ebd62157bd401064174c53564d55e22a643e5c08a6&o=	2026-09-29 02:03:04.075901+00
62d68a70-9c29-42f3-bb27-3e7177ca4c54	a010620b-e30a-48c6-8b2a-21ec0b18bb90	SMDC Park Residences 201- SM City Sta Rosa Laguna	5	3.40	t	https://cf.bstatic.com/xdata/images/hotel/square500/848578649.jpg?k=d4da2d8ea0aa3176fd36ec3d03d3cf47482bf13b28b171d593dd7ec16c38997c&o=	2026-09-29 02:03:04.075901+00
40674b2d-904f-4a0c-9cb3-14886377a794	1c3915ad-97c0-46cf-9a93-d73826bee539	Casa Pesca	4	0.80	t	https://cf.bstatic.com/xdata/images/hotel/square500/806482450.jpg?k=8e2bb4eebf3914fadcb14f232ca4eee5c331ac9c19ed3aff8ea47253b5b64f15&o=	2026-09-29 02:03:32.216547+00
2532b5d6-fd27-41bc-80db-49e519b13982	1c3915ad-97c0-46cf-9a93-d73826bee539	Casa I Corbezzoli - Paduledda - Isola Rossa	4	0.80	t	https://cf.bstatic.com/xdata/images/hotel/square500/553924482.jpg?k=9d6e8a00ba9e03babb608420642c80b0cdf454d61a16810f7a1ad61f64f42fea&o=	2026-09-29 02:03:32.216547+00
70eafcbd-5a51-4f22-9440-39e6c626db91	1c3915ad-97c0-46cf-9a93-d73826bee539	Appartamento mare Isola Rossa, Paduledda, Sardegna	4	0.80	t	https://cf.bstatic.com/xdata/images/hotel/square500/638333547.jpg?k=517d032ce2e84f435c6e30635bd6cc36eafb77309cfb29112a232ab70803dad3&o=	2026-09-29 02:03:32.216547+00
eafb17e8-0c9c-4938-8ef1-f16e6148e5ce	1c3915ad-97c0-46cf-9a93-d73826bee539	Appartamento trilocale vista mare FT4	4	0.80	t	https://cf.bstatic.com/xdata/images/hotel/square500/441127593.jpg?k=cd5a5aa7f959d21379d843d543a9c7b62679075d208f567a91638e1d67c070a4&o=	2026-09-29 02:03:32.216547+00
f3f8d722-5362-4b80-a1f6-3ba46f823cfd	1c3915ad-97c0-46cf-9a93-d73826bee539	Apartment Le verande Bilo by Interhome	4	1.90	t	https://cf.bstatic.com/xdata/images/hotel/square500/330938673.jpg?k=f26cf6b182f36b6c5c791732ac2ba7e6e2eaeff538df033be64e2c18da4442ba&o=	2026-09-29 02:03:32.216547+00
a35710cc-afef-4eb0-a408-36f2edee39dc	1c3915ad-97c0-46cf-9a93-d73826bee539	Appartamento bilocale vista mare FT7	5	1.70	t	https://cf.bstatic.com/xdata/images/hotel/square500/441101320.jpg?k=c832abe8cad344915b8b40e8ad9a6c49f8e590e9e2c9152d69ba1c6c1860d4c8&o=	2026-09-29 02:03:32.216547+00
3c8f662f-2811-4991-9cef-55d8c0ec7928	1c3915ad-97c0-46cf-9a93-d73826bee539	Li sireni LA FRISAIA Bilocale vista mare FP7 Trinità d'Agultu e Vignola	4	1.20	t	https://cf.bstatic.com/xdata/images/hotel/square500/576695830.jpg?k=a7e10fbdf477022ec1a969a328c0191751ec479258eaf0983e961e768c6a8c0e&o=	2026-09-29 02:03:32.216547+00
92acf17e-b401-4af5-badd-62c37b9b288c	1c3915ad-97c0-46cf-9a93-d73826bee539	Tinnari home	3	1.70	f	https://cf.bstatic.com/xdata/images/hotel/square500/626851759.jpg?k=51401d976af6cfea08801ff6d8cfef2c52adaea61063f054ad1a7677e6b8859e&o=	2026-09-29 02:03:32.216547+00
16c8f035-58ed-4c20-b84e-13765aaa51ab	1c3915ad-97c0-46cf-9a93-d73826bee539	Onyx Island	4	2.40	t	https://cf.bstatic.com/xdata/images/hotel/square500/841863663.jpg?k=28138ec9a95bdc70bc277a5e764382b001dd15273e95d23cc9964262b88ca5da&o=	2026-09-29 02:03:32.216547+00
d6d4bf35-d4f0-46e7-b37c-de8a30cfb80a	1c3915ad-97c0-46cf-9a93-d73826bee539	Affittimoderni Isola Rossa Elite - PATI08	3	0.80	f	https://cf.bstatic.com/xdata/images/hotel/square500/684501424.jpg?k=78f659bae854c2873ff7f97636f354cf2434fb02148cbfc07932438e9b834fba&o=	2026-09-29 02:03:32.216547+00
ee898721-a242-413d-8e80-fc99a5a86d7b	1c3915ad-97c0-46cf-9a93-d73826bee539	L' Ancora - Key to Villas	3	3.80	f	https://cf.bstatic.com/xdata/images/hotel/square500/870449067.jpg?k=efce1bd6536aa077b10741095ad58c86f8177fb16ed2fb39ffffca9497420f49&o=	2026-09-29 02:03:32.216547+00
bd9ba911-4912-4c12-9b1a-b31df0043684	1c3915ad-97c0-46cf-9a93-d73826bee539	Golden Sunset House - Isola Rossa	3	2.30	f	https://cf.bstatic.com/xdata/images/hotel/square500/872076250.jpg?k=3551f233c20c2d9354e2aa548edcc2e7fa2b197ac8e9f5746f640f6f40a5df3f&o=	2026-09-29 02:03:32.216547+00
af96a565-6d0f-4f52-a6b6-80822d7e8b03	1c3915ad-97c0-46cf-9a93-d73826bee539	Perla Marina	3	0.80	f	https://cf.bstatic.com/xdata/images/hotel/square500/889953756.jpg?k=25be4510f33a43200a0864ae501974315e4ad779c4d6ab91340c20fb2da42f19&o=	2026-09-29 02:03:32.216547+00
ae668319-6201-4aca-b1c1-028c85d97002	1c3915ad-97c0-46cf-9a93-d73826bee539	Sea View Isola Rossa Tinnari	3	0.80	f	https://cf.bstatic.com/xdata/images/hotel/square500/874799020.jpg?k=3374635f8da35e1828ef9a39449dab89d463dbb97d8967c290702b9dbfbf4235&o=	2026-09-29 02:03:32.216547+00
38cd94f7-b212-409c-918f-c895b4d00354	1c3915ad-97c0-46cf-9a93-d73826bee539	Sea View Isola Rossa Apartment 6	3	3.90	f	https://cf.bstatic.com/xdata/images/hotel/square500/874804755.jpg?k=1cb539c64b7f6d06cfefaaf25fbd38a3f9a65f0e37520f54fd3ada53f3584541&o=	2026-09-29 02:03:32.216547+00
31da9b5f-4f9e-4702-883e-caf24c3cf117	1c3915ad-97c0-46cf-9a93-d73826bee539	Affittimoderni Paduledda MariStella	3	2.80	f	https://cf.bstatic.com/xdata/images/hotel/square500/623693345.jpg?k=d9da429ee4003902061047f2208dd08777014848f65d26f261a073678b0cba7e&o=	2026-09-29 02:03:32.216547+00
85d57c30-7098-4567-9a46-e062bed5787f	1c3915ad-97c0-46cf-9a93-d73826bee539	Sea View Apartment Isola Rossa 1	3	2.00	f	https://cf.bstatic.com/xdata/images/hotel/square500/870353667.jpg?k=9e5703b9db8f4625840f0d17f39095142efe51441dda5d2e7307bd6ce55a810e&o=	2026-09-29 02:03:32.217545+00
134b711e-576f-4dca-8a16-0cc56f5349e4	1c3915ad-97c0-46cf-9a93-d73826bee539	Sea View Isola Rossa Apartment 2	3	0.80	f	https://cf.bstatic.com/xdata/images/hotel/square500/870349842.jpg?k=d7695be159002b8bcaa42bdbdab4bd8b31e140e1a44aa8b07d79c6ac5185c091&o=	2026-09-29 02:03:32.217545+00
ba969c72-2dd5-47c0-af6d-a646ca71ccf2	1c3915ad-97c0-46cf-9a93-d73826bee539	Sea View Isola Rossa Apartment 3	3	4.20	f	https://cf.bstatic.com/xdata/images/hotel/square500/870911023.jpg?k=244d0ba49f186b2f505e1901b560d5d12bf9a491db8fd8791f9608dcd3b7fe3f&o=	2026-09-29 02:03:32.217545+00
871dbcc5-c7e1-44e9-bdd6-627a8f7c9cf0	1c3915ad-97c0-46cf-9a93-d73826bee539	Apartment in Paduledda 53780	3	1.90	f	https://cf.bstatic.com/xdata/images/hotel/square500/676555697.jpg?k=6f5d9968446b8ac52872ac9941b0e0f880ffe05ffdc2d7a5d1a31f903eaffe3d&o=	2026-09-29 02:03:32.217545+00
65937d31-6caa-4a37-ad33-94310cb3c2a8	6f9d5fbb-c1a3-492e-a625-1cb1942282a6	Blue Lake Casino and Hotel	2	18.20	f	https://cf.bstatic.com/xdata/images/hotel/square500/390285640.jpg?k=f08a63f0793cf1d5d1dd0e35f335c3512362ccf690f1dd14e5cd4288593be8f2&o=	2026-09-29 02:04:00.210126+00
8e72166c-11a7-4da4-ac1a-28d39adce998	6f9d5fbb-c1a3-492e-a625-1cb1942282a6	Arcata Forest Retreat Peaceful Redwood Suite 5 min to Downtown Arcata w Private Patio Fountain & Fire Pit	5	19.40	t	https://cf.bstatic.com/xdata/images/hotel/square500/657905752.jpg?k=249cd8ea386685b34f6d66f3ff5704078a2d34915e5321731973e839e18156d1&o=	2026-09-29 02:04:00.210126+00
f6be79da-5662-4475-89f8-e469ea1a963d	6f9d5fbb-c1a3-492e-a625-1cb1942282a6	Ravens Nest Tranquil Forest Suite 5 min to Downtown Arcata with Stunning Redwood Views	5	20.10	t	https://cf.bstatic.com/xdata/images/hotel/square500/657948878.jpg?k=e774c8522606263f8148cb717c300d23a54e8c3e151d3fe9faf9ea0d2ef451f8&o=	2026-09-29 02:04:00.210126+00
848d9a5d-6e98-40df-90a0-8849414fadf2	6f9d5fbb-c1a3-492e-a625-1cb1942282a6	'Coastal Soul' Arcata Area California Home	5	17.30	t	https://cf.bstatic.com/xdata/images/hotel/square500/237576672.jpg?k=ee9790c58c4651f7f660f4f29d0795fc8cd8d644a0854e2964beb0271ee0202d&o=	2026-09-29 02:04:00.210126+00
970c9422-606a-4220-80af-7715a1030e7f	6f9d5fbb-c1a3-492e-a625-1cb1942282a6	Peaceful Farm Airstream Camper Retreat - Hot Tub	5	17.00	t	https://cf.bstatic.com/xdata/images/hotel/square500/762728162.jpg?k=3b2eee30397956c5eb08542d7db8f1f4b3a8d1787203fc85be2d2bdcbaf28535&o=	2026-09-29 02:04:00.210126+00
5e8e0393-be60-4528-9b78-b0d0d98a8ead	6f9d5fbb-c1a3-492e-a625-1cb1942282a6	Unique Farm Apartment with Woodstove	5	18.20	t	https://cf.bstatic.com/xdata/images/hotel/square500/762721245.jpg?k=46f4e5f0a1ebc96644a4950a25f5a70bc1741c59d1e76fcec47001f66015e54c&o=	2026-09-29 02:04:00.210126+00
48411365-d582-41f5-bcbf-a71c8846b5df	6f9d5fbb-c1a3-492e-a625-1cb1942282a6	Humboldt Farm Studio	3	19.60	f	https://cf.bstatic.com/xdata/images/hotel/square500/762725755.jpg?k=de675a55886ef655eaf80b3898d49675d1e038dde53ed8bd24edfc73455249c0&o=	2026-09-29 02:04:00.210126+00
23f54b84-195b-4592-8835-91609773836e	6f9d5fbb-c1a3-492e-a625-1cb1942282a6	Newly Renovated Arcata Sunny Mid-Century Gem	4	17.30	t	https://cf.bstatic.com/xdata/images/hotel/square500/410673884.jpg?k=e31b708ca84a6d686d49a6d7f38044bb55c3be96652b48296d16f004cb66249d&o=	2026-09-29 02:04:00.210126+00
019d210b-3696-4b20-8f53-c431245877fd	6f9d5fbb-c1a3-492e-a625-1cb1942282a6	Secluded Safari Tent Perfect for a Glamping Getaway near Blue Lake, California	3	17.00	f	https://cf.bstatic.com/xdata/images/hotel/square500/749006031.jpg?k=50be208ac3fb967532da7a93b02bb99de0db3b9094aff4a5d44e6676c693461a&o=	2026-09-29 02:04:00.211126+00
05bd8e9e-dadd-473a-baa6-93444367559a	6f9d5fbb-c1a3-492e-a625-1cb1942282a6	Super 8 by Wyndham Eureka	3	18.80	f	https://cf.bstatic.com/xdata/images/hotel/square500/676616467.jpg?k=9fdbda9e92f259d40a129df8f3f674c5674f1ab889c7e84ee6abb81db24590fc&o=	2026-09-29 02:04:00.211126+00
43a46e25-c087-42ca-b5ec-83655c221d29	6f9d5fbb-c1a3-492e-a625-1cb1942282a6	Ramada by Wyndham Arcata	3	17.40	f	https://cf.bstatic.com/xdata/images/hotel/square500/394648704.jpg?k=48f575ddb2b82172cb5e3efe4af69de201f4a99eeb9c75f95c9039eebefd5a71&o=	2026-09-29 02:04:00.211126+00
5ea20ea8-0bac-4608-90c7-a5743d0a8bf3	6f9d5fbb-c1a3-492e-a625-1cb1942282a6	Comfort Inn Arcata	4	19.20	t	https://cf.bstatic.com/xdata/images/hotel/square500/825841742.jpg?k=21149d87346187550aef4657dd047bd0ca9b5bb4c894dadc8259ae7303d9926d&o=	2026-09-29 02:04:00.211126+00
c4222f00-5dd9-4d9c-ad56-262e31cffb5f	6f9d5fbb-c1a3-492e-a625-1cb1942282a6	Clarion Hotel By Humboldt Bay	4	19.70	t	https://cf.bstatic.com/xdata/images/hotel/square500/742274723.jpg?k=ff51a5a640f588e0e1cb559ca824226ba6f636ca8057724e5c0cf5908927c791&o=	2026-09-29 02:04:00.211126+00
c97af7e7-6632-4e9a-8c65-15c02440d8b6	6f9d5fbb-c1a3-492e-a625-1cb1942282a6	Super 8 by Wyndham Arcata	2	19.10	f	https://cf.bstatic.com/xdata/images/hotel/square500/258489838.jpg?k=f0a61d6389498150dfbd8f75ae44c5c93b1aee4ed95712cfb808dce33f085821&o=	2026-09-29 02:04:00.211126+00
c3279017-5c3d-4dfb-b352-c637d43f4b16	6f9d5fbb-c1a3-492e-a625-1cb1942282a6	Ramada Bayside Inn & Suites Eureka	3	19.90	f	https://cf.bstatic.com/xdata/images/hotel/square500/882514726.jpg?k=468976763906aeed6f67fe4609bbaf7f230fef62baef1e10628cb1547ca5a809&o=	2026-09-29 02:04:00.211126+00
72f04b0f-3855-4932-9cfb-54faeb3a0544	6f9d5fbb-c1a3-492e-a625-1cb1942282a6	Best Western Arcata Inn	3	20.40	f	https://cf.bstatic.com/xdata/images/hotel/square500/756827017.jpg?k=bf0427de5f25ac965c10e68bb8c3099b3ed590592d176f344d065a5bbcf6fb7b&o=	2026-09-29 02:04:00.211126+00
3e734932-f5e4-4f5c-a2d3-84bca27e73b2	6f9d5fbb-c1a3-492e-a625-1cb1942282a6	Motel 6-Arcata, CA Cal Poly Humboldt	3	17.20	f	https://cf.bstatic.com/xdata/images/hotel/square500/37449502.jpg?k=53f2e3d83509bfe00b386268a7683928ddbee58f6f577cacfe17b3fe19b622f2&o=	2026-09-29 02:04:00.211126+00
e78dfa85-df8a-4323-a2ff-20bfcf07a8e0	6f9d5fbb-c1a3-492e-a625-1cb1942282a6	Hampton Inn & Suites Arcata	3	19.20	f	https://cf.bstatic.com/xdata/images/hotel/square500/485993827.jpg?k=4171e962388c2195db4e56d0beeb7d2a8355cbbf72650ccecaf72d75cfdc469e&o=	2026-09-29 02:04:00.211126+00
17214aa8-6489-4fb5-aadd-d9baab94221f	6f9d5fbb-c1a3-492e-a625-1cb1942282a6	The Snoozzz Inn	4	17.00	t	https://cf.bstatic.com/xdata/images/hotel/square500/890646711.jpg?k=72408e433ca464e6e06650cdeee30b7a243cd2e191031e30186bee4ef9255d64&o=	2026-09-29 02:04:00.211126+00
49469d06-aa3e-4177-aff6-42f19a1c50fb	6f9d5fbb-c1a3-492e-a625-1cb1942282a6	Hotel Arcata	3	19.50	f	https://cf.bstatic.com/xdata/images/hotel/square500/263420366.jpg?k=89a0027a97e0d16ae9448cf5f32836716aeffcfed00d303572e3c7edcb12c9a1&o=	2026-09-29 02:04:00.211126+00
65320c55-84e0-4807-8e2c-a5f9a3590f57	c3be3c61-bb7c-433b-8249-b59b1eba96c9	One Ciudad de México Periférico	3	7.90	f	https://cf.bstatic.com/xdata/images/hotel/square500/266618710.jpg?k=228bc08a7fd999e3f6d01059cb28972bfa1b8d4f47ad83f21a7c02d214a35c94&o=	2026-09-29 02:04:28.432638+00
7fc93564-9495-4b8d-b868-bc8d80713d98	c3be3c61-bb7c-433b-8249-b59b1eba96c9	Camino Real Aeropuerto	5	10.00	t	https://cf.bstatic.com/xdata/images/hotel/square500/588856393.jpg?k=81b4b752162f4402dde145d41b6ec618614a6efb317ed4587e55006b387c1efb&o=	2026-09-29 02:04:28.433639+00
2437990d-cd6d-4a21-9812-d8d7f21dc2f0	c3be3c61-bb7c-433b-8249-b59b1eba96c9	Hotel El Senador	3	8.20	f	https://cf.bstatic.com/xdata/images/hotel/square500/915937798.jpg?k=6c0285ee4dc74afd735a421d710d5d95f2884fe1607600f6bcee3ac71d6af04d&o=	2026-09-29 02:04:28.433639+00
b3164b8b-181e-42ab-9c2e-4ab56d2639fe	c3be3c61-bb7c-433b-8249-b59b1eba96c9	Hotel La Luna	4	8.20	t	https://cf.bstatic.com/xdata/images/hotel/square500/66824999.jpg?k=32aa3b3252067624a24886762dc54f615295805ed4600ce624d3b858a95decbd&o=	2026-09-29 02:04:28.433639+00
02bb2606-0127-4a1c-b0d6-77e00d8b896d	c3be3c61-bb7c-433b-8249-b59b1eba96c9	Hotel Quinta Tlalpan	3	6.10	f	https://cf.bstatic.com/xdata/images/hotel/square500/214837560.jpg?k=9e98e2cc0c697128b454d533ca799d4d1dee8a53f84e2ac856ed636dd4bcbe4a&o=	2026-09-29 02:04:28.433639+00
85273c8a-daa4-4148-9329-1d63c0383347	c3be3c61-bb7c-433b-8249-b59b1eba96c9	Hotel Princesa	3	8.00	f	https://cf.bstatic.com/xdata/images/hotel/square500/502298751.jpg?k=0e2a40dcb6c20d4d1c06bece61491fbb84db970c9b92224dcd66ef34db8a25fc&o=	2026-09-29 02:04:28.433639+00
a9f9bb9e-d16d-400a-a2df-875634e12c54	c3be3c61-bb7c-433b-8249-b59b1eba96c9	Casa Danubio Reforma by VH	4	10.60	t	https://cf.bstatic.com/xdata/images/hotel/square500/333339941.jpg?k=73e968a293b42df6602954c290113460e941725fab456b17e0fdf3a51706d4f9&o=	2026-09-29 02:04:28.433639+00
793d0cec-9257-4dab-b1c9-8573d896f0d3	c3be3c61-bb7c-433b-8249-b59b1eba96c9	Hotel Sevilla	4	7.30	t	https://cf.bstatic.com/xdata/images/hotel/square500/20874984.jpg?k=8db116cdbfe39e64616bbd5a4984c88930a2597fe8c12ad8fa645b570bfd47a6&o=	2026-09-29 02:04:28.433639+00
9a22fbdb-3ddf-4796-9063-b6789da4524e	c3be3c61-bb7c-433b-8249-b59b1eba96c9	Hotel del Prado	4	8.20	t	https://cf.bstatic.com/xdata/images/hotel/square500/526463745.jpg?k=f7f39ed7fe1b33f52f9133c9175c48ab906db4e5b073247e3a9b712364a728fd&o=	2026-09-29 02:04:28.433639+00
a542b2fd-685a-49d0-93ad-ac38a3598d9e	c3be3c61-bb7c-433b-8249-b59b1eba96c9	Hotel Pasadena CDMX	4	6.60	t	https://cf.bstatic.com/xdata/images/hotel/square500/443775720.jpg?k=44bcc0fa1bd1a27d32b99c43e15f2548738e66109af65b103d1de130ab4f544e&o=	2026-09-29 02:04:28.433639+00
b4a97da4-acd4-4216-ad11-9c6acf128766	c3be3c61-bb7c-433b-8249-b59b1eba96c9	Hotel Catedral	4	8.90	t	https://cf.bstatic.com/xdata/images/hotel/square500/850754525.jpg?k=172d7b53d199b362da39a8b4ef857e0c9e129e2689498296683790735c36b823&o=	2026-09-29 02:04:28.433639+00
127105a2-745e-438a-b147-c741249e8d0d	c3be3c61-bb7c-433b-8249-b59b1eba96c9	HOTEL ORION	4	9.00	t	https://cf.bstatic.com/xdata/images/hotel/square500/274459160.jpg?k=4eb77dd9ce1cec3060371da095a58a40ab918a401b428214d152685d7b9fd0ae&o=	2026-09-29 02:04:28.433639+00
c344b67f-3e12-42c1-be46-ec03da7a7519	c3be3c61-bb7c-433b-8249-b59b1eba96c9	La Casa Azul (Zona de Hospitales)	5	10.80	t	https://cf.bstatic.com/xdata/images/hotel/square500/288875535.jpg?k=246ebd22907ed52d484aabdc6071a1a30c39df5b004363d48b6923d4e9158e61&o=	2026-09-29 02:04:28.433639+00
9496a23d-d258-456c-9d4e-a5670da4c35f	c3be3c61-bb7c-433b-8249-b59b1eba96c9	Continental Mexicano	3	6.20	f	https://cf.bstatic.com/xdata/images/hotel/square500/896215477.jpg?k=922b564f743b80ee9bc6234e33a3600a8dabf6c7e3e5c57e4f7a3e71a7fdfe90&o=	2026-09-29 02:04:28.433639+00
364b2039-eaeb-493c-8e99-40d358c98f9c	c3be3c61-bb7c-433b-8249-b59b1eba96c9	HOTEL PARQUE VIA	2	10.70	f	https://cf.bstatic.com/xdata/images/hotel/square500/503731510.jpg?k=8539203cfb372cb56fa2f3817f0ff0036a26d6d0c9eda5b232b44f558cd9cb62&o=	2026-09-29 02:04:28.433639+00
72f745f4-d4ea-4169-96eb-4f6b6be76b9a	c3be3c61-bb7c-433b-8249-b59b1eba96c9	Hotel Lua	4	10.10	t	https://cf.bstatic.com/xdata/images/hotel/square500/268392305.jpg?k=3bd83c89aae165423fd9122a7c3f5582520dea388b0c384005e0f74c9c32e2a7&o=	2026-09-29 02:04:28.433639+00
7d457fef-5ad1-4779-88a1-ee7a06d1a263	c3be3c61-bb7c-433b-8249-b59b1eba96c9	Hotel Oslo	3	10.20	f	https://cf.bstatic.com/xdata/images/hotel/square500/332084380.jpg?k=5210cb83cb222392e41ec4a3a0adcbc5ee23d0a07deca9aba2162263db42c882&o=	2026-09-29 02:04:28.433639+00
145ad885-80aa-40c4-ad17-fbc7da1d2295	c3be3c61-bb7c-433b-8249-b59b1eba96c9	Orgánico Hotel Boutique	4	7.90	t	https://cf.bstatic.com/xdata/images/hotel/square500/833890813.jpg?k=a61e17c338e65957cca7ed67575bb40ef73ac783f872720ada06ddf5a66386f4&o=	2026-09-29 02:04:28.433639+00
0bf295cc-51c3-43cf-a520-27d63e6e1f25	c3be3c61-bb7c-433b-8249-b59b1eba96c9	Polanco Luxury Apartments Torre Babel	4	7.30	t	https://cf.bstatic.com/xdata/images/hotel/square500/793715297.jpg?k=9aeefa8ce0cf478e46b418428f87edd0b5219b582521efa8f5f2f888dfa3800c&o=	2026-09-29 02:04:28.433639+00
d40e94c4-38cb-4351-aa41-7ea38059368e	c3be3c61-bb7c-433b-8249-b59b1eba96c9	KALI La Raza Mexico City	5	9.70	t	https://cf.bstatic.com/xdata/images/hotel/square500/671397782.jpg?k=4b9865b88d4a3b6d9b1fdd6165828b36a6b9f9dafdfc938ac74ea3537ac822a4&o=	2026-09-29 02:04:28.433639+00
5adc4349-af3e-4602-9f32-eba7db897433	4501eeb9-010b-468a-9024-4343f698cf58	Tabas - Apartamentos de Alto Padrão, Una no Parque da Cidade	3	15.30	f	https://cf.bstatic.com/xdata/images/hotel/square500/922073821.jpg?k=7c3ade09a36df7c872e2020ee324893add8a6a781160033c1048dc5f5dcab89c&o=	2026-09-29 02:04:57.882243+00
58ba771a-0874-4350-9216-3a08852abf58	4501eeb9-010b-468a-9024-4343f698cf58	Add Hotel Vila Guilherme	3	18.70	f	https://cf.bstatic.com/xdata/images/hotel/square500/922342222.jpg?k=7ef5a2acfbe6e9eddb2a2fdd52372b95eb7ccbacb3524e3e64cf15302a2b58d2&o=	2026-09-29 02:04:57.882243+00
bf42b867-7511-4d3c-b46d-f05113141ee0	4501eeb9-010b-468a-9024-4343f698cf58	ibis Sao Paulo Barra Funda	3	18.50	f	https://cf.bstatic.com/xdata/images/hotel/square500/847537800.jpg?k=da4dfa7c1bee4d2ae12a279e0b7c862d37dd5c968418ed3ad2329b2422173b21&o=	2026-09-29 02:04:57.882243+00
b96bbebc-876e-46fe-821b-cb22e74b081c	4501eeb9-010b-468a-9024-4343f698cf58	ibis São Paulo Ibirapuera	3	14.50	f	https://cf.bstatic.com/xdata/images/hotel/square500/904105055.jpg?k=f8a034319fd1e57788dc6f2fca244cd3063e15008538b295a4b03cf8b89e268f&o=	2026-09-29 02:04:57.882243+00
5d6a7fca-0f76-4353-84d3-f1c804f80900	4501eeb9-010b-468a-9024-4343f698cf58	ibis budget Sao Paulo Paraiso	2	17.10	f	https://cf.bstatic.com/xdata/images/hotel/square500/882042802.jpg?k=789729c863c9a042446ebc0a79d9605dbf856b07c1d141a19060c01f8d0710c0&o=	2026-09-29 02:04:57.882243+00
f8e3f6c2-28ae-47e6-86ad-ef9f77d11ac4	4501eeb9-010b-468a-9024-4343f698cf58	BOOK A FLAT Jardins Prime Stay	3	15.60	f	https://cf.bstatic.com/xdata/images/hotel/square500/921177636.jpg?k=150848c9cd1c607139d3956f7e84d1eaaac974624584b9ceebc463cfcbb644b2&o=	2026-09-29 02:04:57.882243+00
f77004a7-0545-49cc-ac86-7835943fca1f	4501eeb9-010b-468a-9024-4343f698cf58	VN Álvaro Rodrigues - Ap moderno com academia no Brooklin	3	16.60	f	https://cf.bstatic.com/xdata/images/hotel/square500/917003811.jpg?k=cbd16ca9acb6531ec2a56adf0f08043ef1aad0bbc1d372ef939f341134b95ffe&o=	2026-09-29 02:04:57.882243+00
50cee535-7d90-4048-9cdb-fdacb5b50413	4501eeb9-010b-468a-9024-4343f698cf58	Wyndham Garden Sao Paulo Aclimacao	3	18.10	f	https://cf.bstatic.com/xdata/images/hotel/square500/908821904.jpg?k=36b19f97743beae137fd4d8027b1422e65b1f2466ff14758b22227e02487794a&o=	2026-09-29 02:04:57.882243+00
f4d00811-ad01-4b0b-9afe-d827e48cc711	4501eeb9-010b-468a-9024-4343f698cf58	ibis Sao Paulo Tatuape	3	15.30	f	https://cf.bstatic.com/xdata/images/hotel/square500/914877871.jpg?k=3f1c55b0710396a92b03535d51a5a966356c2348479ff1b801490a23e0110510&o=	2026-09-29 02:04:57.882243+00
3fae4bd6-40f4-4d6d-beaa-5e2a8bcfda55	4501eeb9-010b-468a-9024-4343f698cf58	Wyndham Sao Paulo Ibirapuera Convention Plaza	4	16.90	t	https://cf.bstatic.com/xdata/images/hotel/square500/890334062.jpg?k=0aa9f01326a9f3bbde3480da4af5f2cd356431931e2f6df7277fe477952f0668&o=	2026-09-29 02:04:57.882243+00
6611c48a-2951-4da2-94dd-fcbafa2153b9	4501eeb9-010b-468a-9024-4343f698cf58	TRYP by Wyndham São Paulo Paulista Paraíso	4	15.40	t	https://cf.bstatic.com/xdata/images/hotel/square500/837002142.jpg?k=9469fcf5c44ba6a6eddf87945ee10a3255e919de93ab8f6ee8714e8c2f70acf2&o=	2026-09-29 02:04:57.882243+00
25ef5f59-6af2-42cb-8456-61d0a14e62fa	4501eeb9-010b-468a-9024-4343f698cf58	Pullman Sao Paulo Vila Olimpia	5	17.40	t	https://cf.bstatic.com/xdata/images/hotel/square500/783043384.jpg?k=a365528bef4f06e586642e95ac45d3ceba6955904757aab60cf1d2ee50acdbfb&o=	2026-09-29 02:04:57.882243+00
13a13baf-5faf-480c-8fc1-78728398a970	4501eeb9-010b-468a-9024-4343f698cf58	Studio Moderno na Vila Mariana a 350m do Metro perto do Parque Ibirapuera com Academia WeCare	3	16.20	f	https://cf.bstatic.com/xdata/images/hotel/square500/920555792.jpg?k=e22cd9278414742e63a234a9d554bdd4fdc9e78f7f4ff02d0f87f503ef7a06e4&o=	2026-09-29 02:04:57.882243+00
c84ad81a-57c7-4bc7-b712-b13ce7cb1e40	4501eeb9-010b-468a-9024-4343f698cf58	Conforto - Estilo - Metrô República	3	17.20	f	https://cf.bstatic.com/xdata/images/hotel/square500/920537157.jpg?k=b12f40135ff96aa790b21101450ec3f8016671c983496bf3e3bb145a7a3bdbb5&o=	2026-09-29 02:04:57.882243+00
220ae0b4-f9b2-4247-ba2a-52df5cda73bd	4501eeb9-010b-468a-9024-4343f698cf58	ST Vila Mariana - Apê estiloso próx à estação Santa Cruz	3	15.40	f	https://cf.bstatic.com/xdata/images/hotel/square500/916581925.jpg?k=2174ebc0b1ebb6a70da81dcd212c7983d204627179674214f9fafdfde3ff3df0&o=	2026-09-29 02:04:57.882243+00
0e1c3fd1-976b-48dc-8dc6-3d45ae064633	4501eeb9-010b-468a-9024-4343f698cf58	Hotel Cadoro São Paulo	4	14.20	t	https://cf.bstatic.com/xdata/images/hotel/square500/496375186.jpg?k=090ab99f7fe9ce2fb763385430560d1cf3e0d4e3a63eb5bf791cc146b9f594e4&o=	2026-09-29 02:04:57.882243+00
c1438c71-5373-4cb9-8f1b-165cc3c52f79	4501eeb9-010b-468a-9024-4343f698cf58	Luxo e Comodidade Setin Downtown República SP	3	16.60	f	https://cf.bstatic.com/xdata/images/hotel/square500/861537302.jpg?k=b5e1afaef53a25b0db3f6cae0557bf2d087d12c39b13d6402e5cca1ec8df230d&o=	2026-09-29 02:04:57.882243+00
9fbc5187-87e4-4d3d-b326-ddc4c7c29d6c	4501eeb9-010b-468a-9024-4343f698cf58	ibis Styles Sao Paulo Barra Funda	3	14.50	f	https://cf.bstatic.com/xdata/images/hotel/square500/876908480.jpg?k=eaf12db59e582b4074f32a2e2ad4cf91a77d3244f1652908e815f2a6caaa9b69&o=	2026-09-29 02:04:57.882243+00
18cf0fcf-d720-470c-8b16-059a12ad6cdd	4501eeb9-010b-468a-9024-4343f698cf58	16 Studio Boutique e Conforto próx Consulado e Metrô	3	16.80	f	https://cf.bstatic.com/xdata/images/hotel/square500/922055950.jpg?k=362e651e7514eb41eb47f6b012c3a7fe9eb473c915feb5242d082e0cb6bedf14&o=	2026-09-29 02:04:57.882243+00
0cf660fc-b1ee-4632-a542-8c27c687232f	4501eeb9-010b-468a-9024-4343f698cf58	Studio Prático - Coworking e Lazer	3	14.10	f	https://cf.bstatic.com/xdata/images/hotel/square500/916955412.jpg?k=8a7565089d6908ff84357f44766f565cd90f491201a23bde331a7a09b4bf1eb2&o=	2026-09-29 02:04:57.882243+00
0ab3cfc8-058d-4ccc-933b-fcb129147e71	0ddcaf82-55ca-4c1c-af87-b777acca60d4	Flamingo Las Vegas Hotel & Casino	3	1.80	f	https://cf.bstatic.com/xdata/images/hotel/square500/687401818.jpg?k=4570f593307df1435445e74a1fe1e57086a9a9289fb56a63d37dc7ea0ea305d4&o=	2026-09-29 02:05:25.265385+00
88a622a6-ea2a-4cdf-af60-78530c7b6fa1	0ddcaf82-55ca-4c1c-af87-b777acca60d4	Planet Hollywood Resort & Casino	4	3.50	t	https://cf.bstatic.com/xdata/images/hotel/square500/263737469.jpg?k=3335726c28e6df7ee765689afd5c30ce8749f3ac1abe2f44290aa80d9509794f&o=	2026-09-29 02:05:25.265385+00
1bc6d559-937b-4df8-bf99-c480f4a91619	0ddcaf82-55ca-4c1c-af87-b777acca60d4	Paris Las Vegas Hotel & Casino	4	2.80	t	https://cf.bstatic.com/xdata/images/hotel/square500/675637270.jpg?k=bd4e7ae3351d665dc30e5b66983262492436ce11a223e957fcd6f690d6fa026b&o=	2026-09-29 02:05:25.265385+00
0639d19f-f282-4016-8ab3-2331f2773754	0ddcaf82-55ca-4c1c-af87-b777acca60d4	Harrah's Las Vegas, A Caesars Destination	3	0.80	f	https://cf.bstatic.com/xdata/images/hotel/square500/713289025.jpg?k=440f42410961590e7cf14617f7a7370f48ed7bd5c54fa18a1cb53f06a11c3dde&o=	2026-09-29 02:05:25.265385+00
25e927e8-edea-4268-a845-2cc1e1a99aa2	0ddcaf82-55ca-4c1c-af87-b777acca60d4	The LINQ Hotel & Casino, A Caesars Destination	4	2.30	t	https://cf.bstatic.com/xdata/images/hotel/square500/498528280.jpg?k=079e7e06485325b5f2040fcfa4c2541edffe6575b8830892846c82022861c357&o=	2026-09-29 02:05:25.265385+00
e3360eb0-71c0-4f3e-9d8d-3e2f9e93bd7a	0ddcaf82-55ca-4c1c-af87-b777acca60d4	Park MGM Las Vegas	4	3.10	t	https://cf.bstatic.com/xdata/images/hotel/square500/786942472.jpg?k=4a661e548ffc54d2045a933fca54ff38fcf7431b2165faaeffe50c0886617452&o=	2026-09-29 02:05:25.265385+00
b6747945-3f90-4b63-be31-8f3331ecc993	0ddcaf82-55ca-4c1c-af87-b777acca60d4	Caesars Palace Hotel & Casino	5	3.10	t	https://cf.bstatic.com/xdata/images/hotel/square500/130819460.jpg?k=8ae0eb93d296c66e158997281e652b653fc7815540f00e4631cc3994498b3b4d&o=	2026-09-29 02:05:25.265385+00
4207ab65-d900-419c-99bb-fb9071e65f54	0ddcaf82-55ca-4c1c-af87-b777acca60d4	Circus Circus Hotel, Casino & Theme Park	3	1.80	f	https://cf.bstatic.com/xdata/images/hotel/square500/215656547.jpg?k=c57abe719b290b7ac3dc23263f60ec56b166376110fc4998b315d19f8fed0f4d&o=	2026-09-29 02:05:25.265385+00
45ea820a-4fc4-497e-86c2-407b972ff4c5	0ddcaf82-55ca-4c1c-af87-b777acca60d4	Wynn Las Vegas	5	0.80	t	https://cf.bstatic.com/xdata/images/hotel/square500/106290165.jpg?k=02b072c8e44d6937dadc0f95054fe8c412dab9bf0f9b18a82d2b5722402ef2d5&o=	2026-09-29 02:05:25.266408+00
bf78d917-8a2f-4308-8f37-4e445fca2deb	0ddcaf82-55ca-4c1c-af87-b777acca60d4	The Venetian® Resort Las Vegas	5	3.80	t	https://cf.bstatic.com/xdata/images/hotel/square500/115325234.jpg?k=e376cc78590700e127afa5b8887664f6f4443ba085ebddb0c6d8bb1811748310&o=	2026-09-29 02:05:25.266408+00
9401e1cb-db51-4ec9-8c2d-c27d17be6cf1	0ddcaf82-55ca-4c1c-af87-b777acca60d4	Bellagio	5	4.10	t	https://cf.bstatic.com/xdata/images/hotel/square500/193378702.jpg?k=98609da2fd2d673cc37ba59a55f4352cdcb38c689f155a70aee694b6c8810861&o=	2026-09-29 02:05:25.266408+00
53b9d733-b81a-4ab9-b0e2-0b6b99c21454	0ddcaf82-55ca-4c1c-af87-b777acca60d4	ARIA Resort & Casino	5	3.50	t	https://cf.bstatic.com/xdata/images/hotel/square500/894664324.jpg?k=21c0c0d36fe38adccbdc02f4862bf20d34c627817f43bfa403ecd54098873608&o=	2026-09-29 02:05:25.266408+00
29b6261e-8afa-4308-a103-e7a4794ea7aa	0ddcaf82-55ca-4c1c-af87-b777acca60d4	Encore at Wynn Las Vegas	5	0.80	t	https://cf.bstatic.com/xdata/images/hotel/square500/127657153.jpg?k=389dc0b9f9d6ebdc898578148750b0718776702e61747011390c89fbeaf3e082&o=	2026-09-29 02:05:25.266408+00
6525990f-fa7f-4877-948f-fc29f5858607	0ddcaf82-55ca-4c1c-af87-b777acca60d4	Excalibur	3	3.10	f	https://cf.bstatic.com/xdata/images/hotel/square500/757342237.jpg?k=37fc519b19b2ad70d3a351b6f31bf780bd8a5f7e01b12073732dc4b052edd1ec&o=	2026-09-29 02:05:25.266408+00
ef6280f5-94d8-4e62-ad84-ce175fc34f54	0ddcaf82-55ca-4c1c-af87-b777acca60d4	Vdara Hotel & Spa at ARIA Las Vegas	5	2.60	t	https://cf.bstatic.com/xdata/images/hotel/square500/310869211.jpg?k=7bb9a7b67d7cbec54d0d66858f8dfe7e2b20440bcaca2a4ef4f9a333837949bb&o=	2026-09-29 02:05:25.266408+00
4e4c33b8-eef0-4326-a321-a6c045d5436c	0ddcaf82-55ca-4c1c-af87-b777acca60d4	Golden Nugget Hotel & Casino Las Vegas	4	2.80	t	https://cf.bstatic.com/xdata/images/hotel/square500/344401225.jpg?k=563488dae57d6e608ef5ec863c53a1058d62c037635a1b28482d363c3030efdb&o=	2026-09-29 02:05:25.266408+00
f87a1a46-55df-4a3e-9283-2416ccfcafa1	0ddcaf82-55ca-4c1c-af87-b777acca60d4	The Palazzo at The Venetian®	5	3.80	t	https://cf.bstatic.com/xdata/images/hotel/square500/553558218.jpg?k=12a277cfd549389ebf5a4b4d489dbc9a206da9baea6e67173c5793d5820684d6&o=	2026-09-29 02:05:25.266408+00
c3cd6928-d874-45c7-9a27-9c66857aa5f6	0ddcaf82-55ca-4c1c-af87-b777acca60d4	MGM Grand	4	0.90	t	https://cf.bstatic.com/xdata/images/hotel/square500/831832691.jpg?k=e6cf1660e5216a31d2a69956773347daec7c69afe0a3c072388c9d2e40456562&o=	2026-09-29 02:05:25.266408+00
218d1c02-7041-41bf-b02d-d9310866e37f	0ddcaf82-55ca-4c1c-af87-b777acca60d4	New York-New York	4	2.30	t	https://cf.bstatic.com/xdata/images/hotel/square500/382919761.jpg?k=0d35b99bc5176af5bb4334e08669512fde1052488b259adf5bc1cbf15c6f6ea8&o=	2026-09-29 02:05:25.266408+00
72c43d3f-7fbc-44b8-bf53-7bad8e33ee6f	0ddcaf82-55ca-4c1c-af87-b777acca60d4	Luxor	3	2.40	f	https://cf.bstatic.com/xdata/images/hotel/square500/915005594.jpg?k=8156b5e6e62ea582e7b12310d6f4cce524d57ed93edeb2157a80bdaeefdbb4de&o=	2026-09-29 02:05:25.266408+00
19c95e6d-6fa0-442c-8fa4-774abfdcef6d	a81419b4-d2d2-4bc7-9255-7db766e71a32	Bougainvillea by StayJade PoolBonfire Mysore Rd	3	21.10	f	https://cf.bstatic.com/xdata/images/hotel/square500/921980909.jpg?k=5143ddc200085d70d8e9e7f6260c328aca0a11bc93cb123633944491e6662610&o=	2026-09-29 02:05:54.148655+00
04c5d060-d269-4706-a157-d83286bec93a	a81419b4-d2d2-4bc7-9255-7db766e71a32	Coconut Grove Eco Stay with Pool BBQ and Cinema	4	23.00	t	https://cf.bstatic.com/xdata/images/hotel/square500/917180123.jpg?k=0ce3328cf965fbef4e578deb76dfab7eaa8765b9ffa0eefa05e8cff10f8255ac&o=	2026-09-29 02:05:54.148655+00
873dc5d6-aa48-45f0-a586-1b8be14b3a03	a81419b4-d2d2-4bc7-9255-7db766e71a32	Oh - Bali Villa by Travent Mug	4	23.70	t	https://cf.bstatic.com/xdata/images/hotel/square500/503366758.jpg?k=3511c1cf959d17a67ad270b4c152fb4bdfe1b74b0d4913a194fe43ef1832fa63&o=	2026-09-29 02:05:54.148655+00
a762a581-9b48-46e0-b659-39998e309510	a81419b4-d2d2-4bc7-9255-7db766e71a32	The Calms Villa by Travent Mug	4	22.80	t	https://cf.bstatic.com/xdata/images/hotel/square500/716272281.jpg?k=45b18f9a4511f48fa3634c848d3236ce113110e7636124ef4c8a38a6efda3fcd&o=	2026-09-29 02:05:54.148655+00
2f29e3c1-7bd8-44a2-a0aa-437c9331be0f	a81419b4-d2d2-4bc7-9255-7db766e71a32	Greenline Farm Stays Chanapatna near vaishali hotel	3	21.60	f	https://cf.bstatic.com/xdata/images/hotel/square500/883344676.jpg?k=df5566cd3f2b7f7648d83e1e03dc81e4d09913636462ba04cf00c238c3ff7c71&o=	2026-09-29 02:05:54.148655+00
6d6f0e9a-ba85-4923-8b1b-d2b15ada8774	a81419b4-d2d2-4bc7-9255-7db766e71a32	Greenline Farm Stays Chanapatna with swimming pool	3	24.40	f	https://cf.bstatic.com/xdata/images/hotel/square500/889229792.jpg?k=6bdf890414c6d75bb7efc4b6296975098d7232d64a61f582dc447ffdd00ca825&o=	2026-09-29 02:05:54.148655+00
b801349c-d063-4e80-a7bd-cece9e39a1fa	a81419b4-d2d2-4bc7-9255-7db766e71a32	Ambara Kovilakam Private Pool Villa By Travent Mug	4	19.50	t	https://cf.bstatic.com/xdata/images/hotel/square500/734297119.jpg?k=24cec1fe2bdeb2838b98ada506754ef346bc48352c2ec0e185de35224462a25c&o=	2026-09-29 02:05:54.148655+00
1d692a30-1b77-4cac-ad14-7e9236e1f424	a81419b4-d2d2-4bc7-9255-7db766e71a32	Valley Vibes	1	21.30	f	https://cf.bstatic.com/xdata/images/hotel/square500/900878923.jpg?k=c31bd14d45ba716f54e87a15a6a39d7bdcdd9eca3672f3b4dd8dbd77e379be17&o=	2026-09-29 02:05:54.148655+00
ebb763a0-3e6b-4bb3-a263-b23b53dacdac	a81419b4-d2d2-4bc7-9255-7db766e71a32	Greenline Grameena Farm Stays Chanapthna Near Empire Hotel	1	22.40	f	https://cf.bstatic.com/xdata/images/hotel/square500/886426224.jpg?k=4a4acff90a191189831514987e8ed513286d20a1a052c81904e824c0f2f78f34&o=	2026-09-29 02:05:54.148655+00
65b5482e-9880-4fba-b083-c124cd5acf06	a81419b4-d2d2-4bc7-9255-7db766e71a32	White House, Managed By Triora Escapes	3	20.50	f	https://cf.bstatic.com/xdata/images/hotel/square500/826784327.jpg?k=dbc6040ab8f3b8e0f64492924b225a5cbf3ebe3f10f8a0af77e72ecea9595ee7&o=	2026-09-29 02:05:54.148655+00
b37e53c5-327c-4c0d-9b86-57a28ce998f4	a81419b4-d2d2-4bc7-9255-7db766e71a32	SaffronStays Chandra Amara	3	22.50	f	https://cf.bstatic.com/xdata/images/hotel/square500/830387783.jpg?k=2cef60591507a2ad98d23a9ba8bec4621e5bb551963d8153d917302a558a4811&o=	2026-09-29 02:05:54.148655+00
ecbc2fee-448e-400c-a328-beaf509a29bc	a81419b4-d2d2-4bc7-9255-7db766e71a32	White Swan by StayJadePoolBBQBonfire Mysore Rd	3	23.20	f	https://cf.bstatic.com/xdata/images/hotel/square500/921980390.jpg?k=9c52af60334da8c97f2063e02dae3e642f233e3af22e4d083043c1a844008579&o=	2026-09-29 02:05:54.148655+00
f3d3c119-7f5f-4a1b-b3fd-43e6b0715c00	a81419b4-d2d2-4bc7-9255-7db766e71a32	Alaya Stays APR Pet-Friendly One-Room Suites with Swimming Pool	5	24.30	t	https://cf.bstatic.com/xdata/images/hotel/square500/795502866.jpg?k=b885e94357cdedbcb1017a4d1affb6eee5ae8287a29e451fe793ae96557630c0&o=	2026-09-29 02:05:54.148655+00
8260cd8e-8751-40d1-8f0f-c6e4958e34a8	a81419b4-d2d2-4bc7-9255-7db766e71a32	Hotel Srs Manor	3	19.60	f	https://cf.bstatic.com/xdata/images/hotel/square500/840923873.jpg?k=cbf70673abac216efab4a1e374287067088e88b12b7825aa0e04a7efc244c18e&o=	2026-09-29 02:05:54.148655+00
f2149b40-10a4-4d65-a967-8e00abfbf1d8	a81419b4-d2d2-4bc7-9255-7db766e71a32	Vilasini Inn	3	24.10	f	https://cf.bstatic.com/xdata/images/hotel/square500/596561061.jpg?k=a87a459b56237ceb618637b9b46c1f2ad0e292e853a7d18fafc443a0a69e7c0f&o=	2026-09-29 02:05:54.148655+00
b99d35f4-631d-4d20-bdc2-ac87576b2a7f	a81419b4-d2d2-4bc7-9255-7db766e71a32	Aavaranaa Farmstay	3	23.80	f	https://cf.bstatic.com/xdata/images/hotel/square500/901246024.jpg?k=5cf24c0c18804e71f1f32768752c13a4247c85f60cd265b36a423b7d45afa933&o=	2026-09-29 02:05:54.148655+00
417fdee4-b94e-434c-a415-0e09d17d63ee	a81419b4-d2d2-4bc7-9255-7db766e71a32	Suggi Farm House	5	20.80	t	https://cf.bstatic.com/xdata/images/hotel/square500/612647798.jpg?k=a59fd1a17a4e9150b7fd8cd3c72d74d19fbe30040bf3933f32cbc41050e85c56&o=	2026-09-29 02:05:54.149625+00
978fd5aa-b126-462a-a851-6b76f114bb9d	a81419b4-d2d2-4bc7-9255-7db766e71a32	Offline Resort	3	20.10	f	https://cf.bstatic.com/xdata/images/hotel/square500/807107669.jpg?k=e4a3acdc42bdc9b139f4f43f3928394d856dcc3d72889b488058674ba3c4f63b&o=	2026-09-29 02:05:54.149625+00
3e00f280-4530-43e8-b16c-138ae2147afb	a81419b4-d2d2-4bc7-9255-7db766e71a32	Aloha Sunrise	3	21.10	f	https://cf.bstatic.com/xdata/images/hotel/square500/791828102.jpg?k=5fd85aca324be204d4bc2e197a0513abde1ef5656fe7c213bb0b5ca4565c108a&o=	2026-09-29 02:05:54.149625+00
b934a99b-7406-4670-b012-bd036479a411	d028fc05-78cd-4dd8-96d0-9134ff624468	Premier Inn Abu Dhabi Airport Business Park	3	3.70	f	https://cf.bstatic.com/xdata/images/hotel/square500/905943510.jpg?k=f8e720abda33bbb779165e3d37a3dbb79bd8d1f41f7d080fa9e15f421bcadefb&o=	2026-09-29 02:06:20.177678+00
a5be09e6-4fac-4626-9f73-0fa7df7741e2	d028fc05-78cd-4dd8-96d0-9134ff624468	Radisson Blu Hotel & Resort, Abu Dhabi Corniche	5	6.10	t	https://cf.bstatic.com/xdata/images/hotel/square500/886106421.jpg?k=a8c3e3c8d3e05373214e1f8717386aec026f4f3d9dadaaf09cb101af034579c0&o=	2026-09-29 02:06:20.177678+00
d409f711-b6d2-4d9a-98d7-6e28a0b66a5a	d028fc05-78cd-4dd8-96d0-9134ff624468	Premier Inn Abu Dhabi Capital Centre	3	1.90	f	https://cf.bstatic.com/xdata/images/hotel/square500/905943515.jpg?k=7cce61a992fe732d182ee7816224e34704aae7f9241823d1b23195094425cb57&o=	2026-09-29 02:06:20.178679+00
8464fec9-52e8-4429-9810-6d33109d0a33	d028fc05-78cd-4dd8-96d0-9134ff624468	Novotel Abu Dhabi Al Bustan	4	2.20	t	https://cf.bstatic.com/xdata/images/hotel/square500/763676173.jpg?k=220414dbaadcc39f1f0b209f5906f6de24a6beb5adee61b1936d8e15f0be7fe4&o=	2026-09-29 02:06:20.178679+00
86b377d1-cad4-4cb2-aa95-df5053338cc8	d028fc05-78cd-4dd8-96d0-9134ff624468	Capital Suites Hotel & Residences	4	4.10	t	https://cf.bstatic.com/xdata/images/hotel/square500/805256149.jpg?k=3f4155b7de16c169224a32f53a3d5444027fe80b4566615090158b7653a83774&o=	2026-09-29 02:06:20.178679+00
65318c86-1ee1-4023-b6b2-50a8f3556e7d	d028fc05-78cd-4dd8-96d0-9134ff624468	The St. Regis Saadiyat Island Resort, Abu Dhabi	5	1.70	t	https://cf.bstatic.com/xdata/images/hotel/square500/428594769.jpg?k=fc54096085bcb205e3ef344742c5698fcef175bf945c1211ed6216e0fb0f9b61&o=	2026-09-29 02:06:20.178679+00
8b887429-f0ed-450f-841e-c5d97d82ba7e	d028fc05-78cd-4dd8-96d0-9134ff624468	Southern Sun Abu Dhabi	4	3.90	t	https://cf.bstatic.com/xdata/images/hotel/square500/846353631.jpg?k=7d9425734cdf4bc53c78de5c2f6c445dd61ecf38662982f961b6d804a136cf7c&o=	2026-09-29 02:06:20.178679+00
e8525d04-bdfd-4515-92d3-4d393f21f4da	d028fc05-78cd-4dd8-96d0-9134ff624468	Times Inn Hotel Apartments Abu Dhabi By Betu	4	5.20	t	https://cf.bstatic.com/xdata/images/hotel/square500/917383938.jpg?k=15b3f99ef0a1f0db658c777f24a7412f6e84517ae9870734dedbe9c4d36b85dc&o=	2026-09-29 02:06:20.178679+00
570e476b-784e-40dd-9125-12903cbafd0f	d028fc05-78cd-4dd8-96d0-9134ff624468	MajesticTown by DSV	4	2.50	t	https://cf.bstatic.com/xdata/images/hotel/square500/904252450.jpg?k=1553cd9f2283333a398dbc4ced52a81772318f3a3050ec0b4508d1bc3694e2cf&o=	2026-09-29 02:06:20.179723+00
b24c0cd9-7a1c-4720-988b-6bc730779492	d028fc05-78cd-4dd8-96d0-9134ff624468	THE LUXURY EDITION by STAY HOUSE	4	2.50	t	https://cf.bstatic.com/xdata/images/hotel/square500/908133734.jpg?k=3fc43e9bbab0d9a646cae0d1e5123b199f6bda52f1767fca06d9cbb49a066f33&o=	2026-09-29 02:06:20.179723+00
f3f921da-6552-4ab0-b8db-891d8c4f8f9f	d028fc05-78cd-4dd8-96d0-9134ff624468	Al Diar Dana Hotel	2	6.00	f	https://cf.bstatic.com/xdata/images/hotel/square500/27158972.jpg?k=f08f52d015f68f17b1a916d19eaf68d0a8bd91fe3da610859927aaee83c17c55&o=	2026-09-29 02:06:20.179723+00
5aacc534-893f-41bc-94cc-26cbc636dccb	d028fc05-78cd-4dd8-96d0-9134ff624468	Kingsgate Hotel Abu Dhabi by Millennium	3	6.50	f	https://cf.bstatic.com/xdata/images/hotel/square500/476984463.jpg?k=b9067913cb25cb0ae822b7be8a62333000f9e2557426065d20b1a27fb028890c&o=	2026-09-29 02:06:20.179723+00
5c9db053-701a-4791-bcc1-5385b9b0aaa7	d028fc05-78cd-4dd8-96d0-9134ff624468	Sheraton Abu Dhabi Hotel & Resort	5	2.40	t	https://cf.bstatic.com/xdata/images/hotel/square500/886105952.jpg?k=96bf4afb37830d37249e99b246e4a3a33818a9a235a5774a0378dad36b87a5ad&o=	2026-09-29 02:06:20.179723+00
7eefc6ef-d40f-496f-b7a3-84688681e577	d028fc05-78cd-4dd8-96d0-9134ff624468	Uptown Hotel Apartments Abu Dhabi by Gewan	4	4.20	t	https://cf.bstatic.com/xdata/images/hotel/square500/614448084.jpg?k=ed23eff25a3017992dec61881dc4c692819d3434e52cc66c262b27a0569c1447&o=	2026-09-29 02:06:20.179723+00
08480428-38e7-42c3-b3da-c12436539b9f	d028fc05-78cd-4dd8-96d0-9134ff624468	Metropolitan Al Mafraq Hotel	4	5.80	t	https://cf.bstatic.com/xdata/images/hotel/square500/772237077.jpg?k=ed16937242b1875e421148cc6ec735dc784f5d01b3d3a8d693f33392605b077b&o=	2026-09-29 02:06:20.180723+00
13f8326d-bb13-47a7-98cb-5f3b18bd48b9	d028fc05-78cd-4dd8-96d0-9134ff624468	Mercure Abu Dhabi Downtown	4	4.00	t	https://cf.bstatic.com/xdata/images/hotel/square500/781604103.jpg?k=8d86718d2e7bcbb7c16181cc0db91acaabbb4ff68be2d50cc6c52a9794195cd0&o=	2026-09-29 02:06:20.180723+00
348bd841-d65f-4a05-b309-85c0471e63d0	d028fc05-78cd-4dd8-96d0-9134ff624468	Al Diar Sawa Hotel Apartments	4	2.70	t	https://cf.bstatic.com/xdata/images/hotel/square500/174196194.jpg?k=ac3740f16e50a18813ac7322d329d4e8b5c82df6907fcba2818dc4bd12382b2d&o=	2026-09-29 02:06:20.180723+00
96094c2e-2984-4f2d-9c74-956106475b34	d028fc05-78cd-4dd8-96d0-9134ff624468	The Ritz-Carlton Abu Dhabi, Grand Canal	5	4.80	t	https://cf.bstatic.com/xdata/images/hotel/square500/671264403.jpg?k=83921f60f2490a5f21997cd6dc3cc3192bb09a913072be48d0a9055a58cd5996&o=	2026-09-29 02:06:20.180723+00
10dab050-b237-4173-aef8-e29cf4ed4eb5	d028fc05-78cd-4dd8-96d0-9134ff624468	Grand International abu dhabi	3	5.10	f	https://cf.bstatic.com/xdata/images/hotel/square500/901959403.jpg?k=fcddefe9d43206c9ca639ac012dcfe092e20046bec644445b829b89161c100d9&o=	2026-09-29 02:06:20.180723+00
d55858fd-c8d1-452d-bee3-0ba494e8985c	d028fc05-78cd-4dd8-96d0-9134ff624468	Orchid International	4	5.00	t	https://cf.bstatic.com/xdata/images/hotel/square500/655184656.jpg?k=c2483d1071da344857272c7d507e5293b3fd25e237ac41e580e853b4edc4bd18&o=	2026-09-29 02:06:20.180723+00
ecb3bcbd-b7b9-432f-b27c-565b9c5704e4	3e1f5f36-aae4-4499-a3bf-469698515167	Sofitel Bahrain Zallaq Thalassa Sea & Spa	5	6.00	t	https://cf.bstatic.com/xdata/images/hotel/square500/907520498.jpg?k=95317dd1984ef87a9f59257bb9699943ea36cf8b14d4a209c14f91cd311b9dd4&o=	2026-09-29 02:06:49.749091+00
781ebdbf-d0b5-4349-8681-d9bd10c29a6a	3e1f5f36-aae4-4499-a3bf-469698515167	Raffles Al Areen Palace Bahrain	5	3.60	t	https://cf.bstatic.com/xdata/images/hotel/square500/907403861.jpg?k=d98ef45bbc9cb5e834b84649105fc33155e3577478f271d915acea581d9da7b3&o=	2026-09-29 02:06:49.749091+00
e1829759-42d8-4d2f-ab9b-33aae089f211	3e1f5f36-aae4-4499-a3bf-469698515167	Hamad	3	7.50	f	https://cf.bstatic.com/xdata/images/hotel/square500/908358520.jpg?k=a438d4cc03ccb1ae36394f5f7ea8cd25d276694b3b4525e4144eb61dfa0d9270&o=	2026-09-29 02:06:49.749091+00
81215592-9e60-4bb0-8aef-046436edf44c	3e1f5f36-aae4-4499-a3bf-469698515167	Askar Villa With Sea View	3	6.00	f	https://cf.bstatic.com/xdata/images/hotel/square500/823766925.jpg?k=50727efa8336f50ddbc6edb003bffcab5406ba31b5cfb58413b7f3f9cef6d730&o=	2026-09-29 02:06:49.749091+00
27c2fa17-5b73-4481-a6c5-1eebe9e2db8c	3e1f5f36-aae4-4499-a3bf-469698515167	The Bungalow Resthouse	3	3.40	f	https://cf.bstatic.com/xdata/images/hotel/square500/615459474.jpg?k=0c2c083d0f20618928211b06eaa73e18ba49e713483ca9e03927052c422dfd7b&o=	2026-09-29 02:06:49.749091+00
6e2016be-902c-477a-b839-e99099e3fadc	3e1f5f36-aae4-4499-a3bf-469698515167	Sun & Sea Pool Villa	3	7.30	f	https://cf.bstatic.com/xdata/images/hotel/square500/922480725.jpg?k=e79ac5264db93af4681e845b7f6de2ccc7c430044958db0a6e67112ca35fd867&o=	2026-09-29 02:06:49.749091+00
9e54e5a6-6349-4f8f-90c3-4fd93086b9eb	3e1f5f36-aae4-4499-a3bf-469698515167	Fraser Suites Al Liwan	4	5.80	t	https://cf.bstatic.com/xdata/images/hotel/square500/525186982.jpg?k=604593d8030f359916809041a82f72d0daa31d0014988230ac2abfe3a2745972&o=	2026-09-29 02:06:49.749091+00
8da2e8c5-9f55-4638-a460-904dc1c1504d	3e1f5f36-aae4-4499-a3bf-469698515167	Nordic Resort	4	6.60	t	https://cf.bstatic.com/xdata/images/hotel/square500/253375913.jpg?k=2fd89d5f93ba8b7c2602781bbcc5806e1ee38b662d42619e9a7cfd9c3a1833a9&o=	2026-09-29 02:06:49.749091+00
c8ac722d-dca0-427a-95b4-dc84e99c6389	3e1f5f36-aae4-4499-a3bf-469698515167	Jaw Resort & Spa	4	6.10	t	https://cf.bstatic.com/xdata/images/hotel/square500/525122288.jpg?k=cf5de929841000a9f8ec6d98170f7df93d9ca89f68aa2af6fb7e20ac8e43d972&o=	2026-09-29 02:06:49.749091+00
971e0f14-a4a9-45f7-bcbd-8ccb3ce10c57	3e1f5f36-aae4-4499-a3bf-469698515167	Cozy 2 Bedroom Apartment next to garden	3	7.40	f	https://cf.bstatic.com/xdata/images/hotel/square500/808092539.jpg?k=ed0408a3b8d96edf5480a86182664710b5a1a3b7b61b3ec8143b77d5f5f3647d&o=	2026-09-29 02:06:49.749091+00
72c82374-5f9f-43d2-b352-40901567aadc	3e1f5f36-aae4-4499-a3bf-469698515167	Modern & Elegant Fully Equipped Apartment	5	5.00	t	https://cf.bstatic.com/xdata/images/hotel/square500/791154415.jpg?k=0db51797b95b5a39c95dec52572f92ddd1840fe4184c5b9112ac06b1561a0ccb&o=	2026-09-29 02:06:49.749091+00
9a5340e0-8fc8-4904-b4c2-0d851cc42c19	3e1f5f36-aae4-4499-a3bf-469698515167	Savoy Grande Hotel	4	4.30	t	https://cf.bstatic.com/xdata/images/hotel/square500/715168761.jpg?k=e26370cc1c512d5ae87735a4b7164d5c05abf4542e10ad30b5a40d6572fa5937&o=	2026-09-29 02:06:49.749091+00
ff13d6fa-7108-4e41-a316-093ec5c337c3	3e1f5f36-aae4-4499-a3bf-469698515167	Talia Residence	3	7.10	f	https://cf.bstatic.com/xdata/images/hotel/square500/618375294.jpg?k=7b0769d1646683c39cb4d2460480f3172946baf71ef2bdf9e6e81e6b7c3c7a5e&o=	2026-09-29 02:06:49.749091+00
3aefba7d-a5eb-438d-9ffb-c663a95845c7	3e1f5f36-aae4-4499-a3bf-469698515167	Farhan Tower	4	3.90	t	https://cf.bstatic.com/xdata/images/hotel/square500/508074715.jpg?k=669eb56d3390f8bfa7b1d9e3395760de7568f688919c281eaaf39b5515620652&o=	2026-09-29 02:06:49.749091+00
329008f5-f113-4347-b050-c32aacc2098f	3e1f5f36-aae4-4499-a3bf-469698515167	Seef Residence	4	4.10	t	https://cf.bstatic.com/xdata/images/hotel/square500/801613572.jpg?k=d82f6d6c405926c7fcac07a087ea89ea63e533e0ecc855b54f0f83d123d4cf8d&o=	2026-09-29 02:06:49.749091+00
144d90ea-b23b-4dc8-972a-365fd942f7b0	3e1f5f36-aae4-4499-a3bf-469698515167	JUFFAIR BOULEVARD HOTEL & SUITES	4	7.40	t	https://cf.bstatic.com/xdata/images/hotel/square500/341919906.jpg?k=1eb2141ad4d149e2e436b7887cec27bc38c036e77afcb804588a17f8d1cdf6e9&o=	2026-09-29 02:06:49.749091+00
b3efafdb-c00d-49f6-a1a4-28fc0b54fd4a	3e1f5f36-aae4-4499-a3bf-469698515167	Springfield Suites	5	3.80	t	https://cf.bstatic.com/xdata/images/hotel/square500/329593319.jpg?k=a58ecf4a4e800b1255efb380f1da1514b1008d4053c29f22e9eff4034657e8e8&o=	2026-09-29 02:06:49.749091+00
59d8698e-2c46-4ef5-9c65-8596ca779844	3e1f5f36-aae4-4499-a3bf-469698515167	JOOD RESIDENCE	4	3.80	t	https://cf.bstatic.com/xdata/images/hotel/square500/324672430.jpg?k=9f10e0e2ba16d5071f1129022abb1e9799c6f003955524cfb5ad2681b4c8eb0c&o=	2026-09-29 02:06:49.749091+00
c72b540d-c2ed-413b-8af7-c25c2dcbd032	3e1f5f36-aae4-4499-a3bf-469698515167	seef manzil	4	4.40	t	https://cf.bstatic.com/xdata/images/hotel/square500/500202674.jpg?k=f01a58e780f52a17cdaced9d2dcc471e68dcc7a39cc9b6fcad51e35502952a22&o=	2026-09-29 02:06:49.749091+00
ca09dfd2-b1ec-4ae3-a9a5-1f45b8d9e99e	3e1f5f36-aae4-4499-a3bf-469698515167	ibis Seef Manama	4	4.50	t	https://cf.bstatic.com/xdata/images/hotel/square500/914563365.jpg?k=4cc8e3bbea7d27c584f3c85f60952b26f765f1bf0b96993274dc9e337dd4da70&o=	2026-09-29 02:06:49.749091+00
928c33f7-e930-469e-ad1e-74d3b7a7723e	f8dcf9af-df06-4f0c-a72e-ae8100c9a7d2	Areen Almatar Serviced Apartments شقق ارين المطار للشقق المخدومة	5	1.60	t	https://cf.bstatic.com/xdata/images/hotel/square500/898236676.jpg?k=9e87a411f41cc6162e1e473a9ae73d96644831bf509171b22635c9898146b808&o=	2026-09-29 02:07:18.480406+00
6e5e84ba-9bb8-41d3-9e83-a49a2117fe63	f8dcf9af-df06-4f0c-a72e-ae8100c9a7d2	Aerotel Jeddah Accessible to International Transit Customers Only, Jeddah	4	5.60	t	https://cf.bstatic.com/xdata/images/hotel/square500/602153543.jpg?k=5d68023d600ba0fb3ac10741fbbbbf2dacd97691bd41871d31b585208c10ae1d&o=	2026-09-29 02:07:18.480406+00
63b4c8ea-8a37-4a81-8049-17b41193ef12	f8dcf9af-df06-4f0c-a72e-ae8100c9a7d2	Naviti By Warwick Jeddah	5	2.30	t	https://cf.bstatic.com/xdata/images/hotel/square500/908618926.jpg?k=376b0fd5f4a224790e0ae7b818cdbb9d6870e91987302bd2e93609ed6a94b86d&o=	2026-09-29 02:07:18.480406+00
f9cdbfc3-a768-438b-8bc6-bdb72d77c807	f8dcf9af-df06-4f0c-a72e-ae8100c9a7d2	شقة في جوهرة داماك جدة	5	5.90	t	https://cf.bstatic.com/xdata/images/hotel/square500/911939516.jpg?k=233d8d163e4447f4243adf4f055ffe7ad9993de1146ee314e8b45d337e7232ce&o=	2026-09-29 02:07:18.481405+00
49b31771-22d8-44f4-ba60-7cb6665d14ba	f8dcf9af-df06-4f0c-a72e-ae8100c9a7d2	Mirada Purple Obhur - Serviced Apartments	4	1.60	t	https://cf.bstatic.com/xdata/images/hotel/square500/411190957.jpg?k=18b078f32c4a8a3025fd5f65d243810696644a63428bfed5b09cae245cf5167e&o=	2026-09-29 02:07:18.481405+00
a3f5dc3b-54d1-4ee1-aaf9-fec4b6934b38	f8dcf9af-df06-4f0c-a72e-ae8100c9a7d2	مساكن جدة	2	5.90	f	https://cf.bstatic.com/xdata/images/hotel/square500/861238153.jpg?k=b34745cc07077289fb5cd180cc5fae3740bd9662f820a2939d348eccc17ccc08&o=	2026-09-29 02:07:18.481405+00
a8de75aa-4d83-4d21-9bd5-634d4aa50fd2	f8dcf9af-df06-4f0c-a72e-ae8100c9a7d2	شقق في برج داماك الجوهرة جدة	2	1.60	f	https://cf.bstatic.com/xdata/images/hotel/square500/914268017.jpg?k=4c013ff6f3f0efe6683beff14e377dfa72fbf12e7e7ab741981cb2a89ed53e1a&o=	2026-09-29 02:07:18.482399+00
b46f9dca-2d23-4aae-8c0b-f025976c0988	f8dcf9af-df06-4f0c-a72e-ae8100c9a7d2	Sunday Jeddah Hotel	1	2.30	f	https://cf.bstatic.com/xdata/images/hotel/square500/728820562.jpg?k=12e2ea81111f394b7f4dadb20e8f48e65cd5d2908e5c298361a1ab88ded9ded2&o=	2026-09-29 02:07:18.482399+00
f09a3b18-0037-4e2b-a389-47fc67271541	f8dcf9af-df06-4f0c-a72e-ae8100c9a7d2	Soft studio with a quiet design	5	5.60	t	https://cf.bstatic.com/xdata/images/hotel/square500/907696572.jpg?k=f39369a50a614cee7cfb1e595f149a54ca146060e5d6d7588416a23ec271bef0&o=	2026-09-29 02:07:18.482399+00
df74c60c-0187-43c1-b1ef-9e0801c97929	f8dcf9af-df06-4f0c-a72e-ae8100c9a7d2	شقق نوفا حي الروضة Nova Stays	3	3.30	f	https://cf.bstatic.com/xdata/images/hotel/square500/915954737.jpg?k=253b2b820d8a89ae573eb343eb508124f007af3218f40bdebb0c892fc56fd55e&o=	2026-09-29 02:07:18.482399+00
fe424b4d-1a41-4ac0-baec-7379e8561793	f8dcf9af-df06-4f0c-a72e-ae8100c9a7d2	ارين بلازا AreenPlaza	5	2.00	t	https://cf.bstatic.com/xdata/images/hotel/square500/917057871.jpg?k=a92e14a04e2e8bc155ef89dab4879a3476bb787bbc30affed0730be7ea9ad2d3&o=	2026-09-29 02:07:18.482399+00
826774eb-d295-4cc3-8c57-de622c4a72e4	f8dcf9af-df06-4f0c-a72e-ae8100c9a7d2	Weekend Hotel Sari	4	3.30	t	https://cf.bstatic.com/xdata/images/hotel/square500/856674602.jpg?k=fc976cc65e32065201199fb4fada8f60790143dbb550973a50da1bd624496939&o=	2026-09-29 02:07:18.482399+00
4a0a1afd-700f-4d9a-8486-3dc740b61e13	f8dcf9af-df06-4f0c-a72e-ae8100c9a7d2	Mirada Purple Zahra - Serviced Apartments	4	5.60	t	https://cf.bstatic.com/xdata/images/hotel/square500/331358172.jpg?k=e651b5962e9b1cebc1ea2bf8a7f3b2560b02906ddaca64211b199b4d0d439083&o=	2026-09-29 02:07:18.482399+00
70aab926-48e0-4a8f-af59-65f45be5379a	f8dcf9af-df06-4f0c-a72e-ae8100c9a7d2	Demure -Razin Serviced Apartments	4	1.80	t	https://cf.bstatic.com/xdata/images/hotel/square500/529488068.jpg?k=5910c7e321330c5cafdcfc1068994f47eb2937ff24d0d94c840fb6274579dd68&o=	2026-09-29 02:07:18.482399+00
090bba9d-2e25-491f-815c-02896066e21a	f8dcf9af-df06-4f0c-a72e-ae8100c9a7d2	دار السناء للشقق المخدومة Dar Al Sanaa Serviced Apartments	4	1.50	t	https://cf.bstatic.com/xdata/images/hotel/square500/879152090.jpg?k=398e073a2277db4c2c3c28ba2586df94b50d959a1b54fb94db163b091aebe92c&o=	2026-09-29 02:07:18.483393+00
e9abd547-7de4-4f14-addf-2aad0a97c2ad	f8dcf9af-df06-4f0c-a72e-ae8100c9a7d2	التميز الراقي للشقق المخدومة حراء	4	3.10	t	https://cf.bstatic.com/xdata/images/hotel/square500/871963012.jpg?k=380ea7bd20dec3e4e995e4ebe26006be8e5529e1d38647114dabdd9d937c6fc9&o=	2026-09-29 02:07:18.483393+00
8144a2d1-1861-4d04-9cc1-8c47709facc2	f8dcf9af-df06-4f0c-a72e-ae8100c9a7d2	Luxury 2BR Apartment King Abdulaziz Airport DAR M	5	5.40	t	https://cf.bstatic.com/xdata/images/hotel/square500/886253624.jpg?k=17d4a625c8f611fb150794cfab8cf4404c3db44e71473a8a38bee1daf6afb2dd&o=	2026-09-29 02:07:18.483393+00
4fc6db99-78be-434d-a38f-d91e49b25875	f8dcf9af-df06-4f0c-a72e-ae8100c9a7d2	Lavent Park Serviced Apartments - Economic	4	3.90	t	https://cf.bstatic.com/xdata/images/hotel/square500/615158364.jpg?k=a4c7c3a2df444350224a0d01c8dbf79c9bcf67e6e4e01b20e1a60600ce53afd7&o=	2026-09-29 02:07:18.483393+00
b7ada0ec-69e6-47ca-82a3-15ec9d926140	f8dcf9af-df06-4f0c-a72e-ae8100c9a7d2	التميز الراقي للشقق المخدومة الفيصلية	4	4.90	t	https://cf.bstatic.com/xdata/images/hotel/square500/845153003.jpg?k=6e6ab9aafda790bd023a99716f3106ceb33fd583b190810294aea6a5bb2165b3&o=	2026-09-29 02:07:18.483393+00
e4f7010b-c53f-4d6b-8d29-e3ee30d9416c	f8dcf9af-df06-4f0c-a72e-ae8100c9a7d2	Casa Di Ora Hotel Al Rawdah	4	2.00	t	https://cf.bstatic.com/xdata/images/hotel/square500/922565108.jpg?k=de111aa06568432e0771a98f36542dcd7e21c1fcdbcb5bfc34586897dbb8e846&o=	2026-09-29 02:07:18.483393+00
111ea045-68b2-4807-b823-9f2287d7d584	545e94e2-b90e-4b1d-9a65-ed9f85710b00	Hotel Indigo Melbourne on Flinders by IHG	4	3.60	t	https://cf.bstatic.com/xdata/images/hotel/square500/493171207.jpg?k=926074c9f9b13b811dc0d44ab1057370c1c006792a923621f87becda0d1fbd7e&o=	2026-09-29 02:07:47.924292+00
23281ed3-f095-455d-8e4f-dc818123c4c6	545e94e2-b90e-4b1d-9a65-ed9f85710b00	Meriton Suites Melbourne	5	2.80	t	https://cf.bstatic.com/xdata/images/hotel/square500/468603102.jpg?k=06e0c2845a1e8b8c2ab3e62b31f83d6dfb8ac89548aff0914e32870bf3dd0b19&o=	2026-09-29 02:07:47.924292+00
90426cae-0f58-4fbc-8b87-c1be182a21ce	545e94e2-b90e-4b1d-9a65-ed9f85710b00	Atlantis Hotel Melbourne	4	4.30	t	https://cf.bstatic.com/xdata/images/hotel/square500/16204585.jpg?k=f6d0db3bedcc05b6160676128b787479c48b71b64806528ce98efcdf6649c031&o=	2026-09-29 02:07:47.924292+00
a42fc447-8bf1-4147-b836-b8f6b37b3fe7	545e94e2-b90e-4b1d-9a65-ed9f85710b00	Together Co-Living Melbourne	3	4.10	f	https://cf.bstatic.com/xdata/images/hotel/square500/876298085.jpg?k=624a320d6c49468aaf7871e741e1b4f7130991473220d217d819427a98e247ff&o=	2026-09-29 02:07:47.924292+00
00f05fc8-db6b-4492-a308-d157b4af1b0c	545e94e2-b90e-4b1d-9a65-ed9f85710b00	Imagine Lighthouse	5	6.80	t	https://cf.bstatic.com/xdata/images/hotel/square500/200731958.jpg?k=06029167e28837830384a4cee21b014b9e77236ac3e5a9f9dc437fbb8f478869&o=	2026-09-29 02:07:47.924292+00
d2ce6b47-5fd6-4349-95ba-ee56b4d85d0f	545e94e2-b90e-4b1d-9a65-ed9f85710b00	Ciloms Airport Lodge Melbourne Airport	4	5.90	t	https://cf.bstatic.com/xdata/images/hotel/square500/794872865.jpg?k=90fc111d40ffb80660f9cd45ca3262ffef3eaa4cb1dfc1ea3df7d731f24a1a53&o=	2026-09-29 02:07:47.924292+00
240b3e48-7ce4-4428-958b-76f139b3a5a6	545e94e2-b90e-4b1d-9a65-ed9f85710b00	ibis Styles Melbourne Airport	4	3.10	t	https://cf.bstatic.com/xdata/images/hotel/square500/915050185.jpg?k=a6a98fc7bb124286e6d816b117b47fe3fba1ccc4102b47b65537645ab9dcf06c&o=	2026-09-29 02:07:47.924292+00
0ff707e4-c063-4561-9570-1041971b81a2	545e94e2-b90e-4b1d-9a65-ed9f85710b00	The Howey	5	2.30	t	https://cf.bstatic.com/xdata/images/hotel/square500/477227863.jpg?k=634aff23dc08033d2388d39d940a703b31eec53a2278da20257434cb5b23fb36&o=	2026-09-29 02:07:47.924292+00
b2e576ae-c2a3-4989-a94e-10f5ab69a875	545e94e2-b90e-4b1d-9a65-ed9f85710b00	ibis Styles Melbourne Southbank	4	5.50	t	https://cf.bstatic.com/xdata/images/hotel/square500/883171671.jpg?k=d5809361fd899fa24348da31c30b0ca5f1015f9ec9dfef38f107cbd047e874ab&o=	2026-09-29 02:07:47.924292+00
ff4aa9a9-2571-417c-adab-6748c81169ee	545e94e2-b90e-4b1d-9a65-ed9f85710b00	Citadines on Bourke Melbourne	4	4.40	t	https://cf.bstatic.com/xdata/images/hotel/square500/29196852.jpg?k=38defffaca4c65a36046f93a96584583cf01ff48b202436ef967ae32ca9e6ef5&o=	2026-09-29 02:07:47.924292+00
f3ec8a5b-1cdc-4894-af9a-aab132bde771	545e94e2-b90e-4b1d-9a65-ed9f85710b00	Classy 2B apt next to Albert Park w Free Parking#LA08	4	2.10	t	https://cf.bstatic.com/xdata/images/hotel/square500/489493577.jpg?k=13029172e8fbebd6ea9dd8ea8b4d4596f33b8639932187807cc2f423758adb79&o=	2026-09-29 02:07:47.924292+00
6face019-d73f-4b00-a2dd-ecbbca9ce7bf	545e94e2-b90e-4b1d-9a65-ed9f85710b00	PARKROYAL Melbourne Airport	5	2.70	t	https://cf.bstatic.com/xdata/images/hotel/square500/518715977.jpg?k=b39dd029484d7c6c93c150d9ed5b8d7977cd95b6dde791e9b8ee68df266942f1&o=	2026-09-29 02:07:47.924292+00
8cebf864-2c18-4e47-8cff-a163b303272b	545e94e2-b90e-4b1d-9a65-ed9f85710b00	ibis Styles Kingsgate Melbourne	3	5.90	f	https://cf.bstatic.com/xdata/images/hotel/square500/750309443.jpg?k=2b4b2b9ae9e27f54355f09a8038e36fadbf51b2ae2818b9063edc0cee028ca24&o=	2026-09-29 02:07:47.924292+00
1e59c617-385d-4c69-a1ec-86cb0f98a2df	545e94e2-b90e-4b1d-9a65-ed9f85710b00	Pullman East Melbourne	5	4.70	t	https://cf.bstatic.com/xdata/images/hotel/square500/765808771.jpg?k=5f482c48c6807737509a45b22bf08401f7d61b6f5a7ccd20318a534dda3d5913&o=	2026-09-29 02:07:47.924292+00
969cbab7-2f0b-4420-978c-ecd22fe21a45	545e94e2-b90e-4b1d-9a65-ed9f85710b00	Holiday Inn Melbourne Bourke Street Mall by IHG	4	4.00	t	https://cf.bstatic.com/xdata/images/hotel/square500/738778093.jpg?k=6a834765a273e29dd5128a61ad204dc05366992399c96c15a85456576c72a742&o=	2026-09-29 02:07:47.924292+00
47b7f42e-fd4e-47ed-b69c-ffa6e0ab467d	545e94e2-b90e-4b1d-9a65-ed9f85710b00	Miami Hotel Melbourne	3	3.20	f	https://cf.bstatic.com/xdata/images/hotel/square500/251660612.jpg?k=e6fc01a897f6e6f3623f9d7c674f62f76d351a16a03f397b6dcb4f109de72f5c&o=	2026-09-29 02:07:47.924292+00
42605f58-beff-4f65-9f02-0dd94ebad2ee	545e94e2-b90e-4b1d-9a65-ed9f85710b00	Boutique Collins St Stay Opposite Regent Theatre	5	6.70	t	https://cf.bstatic.com/xdata/images/hotel/square500/790963594.jpg?k=50ff12c9e65198622d0378143d60a894481c83fed4174a7231d5096b2a355ced&o=	2026-09-29 02:07:47.924292+00
59d7a719-f929-48f2-b812-c61e07798bb2	545e94e2-b90e-4b1d-9a65-ed9f85710b00	Cloudview Skyline 1BR Luxury Stay in Central CBD	5	5.50	t	https://cf.bstatic.com/xdata/images/hotel/square500/895292672.jpg?k=3d5a133fb0030730ab949422893168f6fc476bc6752f6a943cf97a43f7839226&o=	2026-09-29 02:07:47.924292+00
c2f0f646-3f26-48ae-8822-62dfa7210b83	545e94e2-b90e-4b1d-9a65-ed9f85710b00	Rydges Melbourne	5	2.30	t	https://cf.bstatic.com/xdata/images/hotel/square500/465983701.jpg?k=de1ced73fd35edaff9d4025c113067bcf4d74dcde7b03dc8ec3656dc0385eb16&o=	2026-09-29 02:07:47.924292+00
7a42e996-1eab-4460-a0a4-5f21c8da65d3	545e94e2-b90e-4b1d-9a65-ed9f85710b00	Skyline Suites - Stylish Corner Suite, City Views	4	6.10	t	https://cf.bstatic.com/xdata/images/hotel/square500/920427542.jpg?k=2b03a9407490a6d69a7d4e7776791f7f13510f7421a44138e3bed2907091f00b&o=	2026-09-29 02:07:47.924292+00
0e55b966-62be-48cd-bfe9-25a927c36b58	afc1ef81-973a-4a82-a904-4e9fbf0688ba	Hotel Fine Garden Suzuka	3	2.70	f	https://cf.bstatic.com/xdata/images/hotel/square500/27112747.jpg?k=eee1726c486af4ddf60e2ca498c70b255aab740239abfbce7dd00eeac8be8040&o=	2026-09-29 02:08:16.753176+00
7dfffb3c-298d-4d4b-8e20-adb5a4b1ec4f	afc1ef81-973a-4a82-a904-4e9fbf0688ba	大同 Garden Hotel 湯の山リゾート	4	0.80	t	https://cf.bstatic.com/xdata/images/hotel/square500/916297528.jpg?k=7c5a95636a1b1788f9cece477c3f78f09409bb24a6722d9287e112b5abd3b9a3&o=	2026-09-29 02:08:16.753176+00
647ada86-1fcb-4616-b6e7-2d1306dedc1a	afc1ef81-973a-4a82-a904-4e9fbf0688ba	Centrair Hotel	4	3.70	t	https://cf.bstatic.com/xdata/images/hotel/square500/568689910.jpg?k=cfc664d3715261e4e92ef5aa3cd6a00e3e0aaaca124f82ff73b2a97e512e991e&o=	2026-09-29 02:08:16.753176+00
b054da43-9086-48ef-8f46-b80e2e44a69f	afc1ef81-973a-4a82-a904-4e9fbf0688ba	Loft House K2 Anotsu Midpoint三重県真ん中観光便利津市鈴鹿伊勢伊賀	5	0.80	t	https://cf.bstatic.com/xdata/images/hotel/square500/913101800.jpg?k=164ff8187d0aafe33e80df97d7f8f0553dac17f1249da26a90e5eedb4e4acbb1&o=	2026-09-29 02:08:16.753176+00
2b1494db-8526-4ebe-9336-b0ee425bbb73	afc1ef81-973a-4a82-a904-4e9fbf0688ba	Toyoko Inn Chubu International Airport No1	3	3.70	f	https://cf.bstatic.com/xdata/images/hotel/square500/481815979.jpg?k=f8c6448d081208259d42d7e75cfa39a5291ba5ec8ded890850702c9023ecd3d3&o=	2026-09-29 02:08:16.753176+00
70785d5c-b193-4bb1-996a-aa33421f8e0d	afc1ef81-973a-4a82-a904-4e9fbf0688ba	Toyoko Inn Chubu International Airport No 2	3	1.20	f	https://cf.bstatic.com/xdata/images/hotel/square500/584019349.jpg?k=9b1d0f18bb04d6f163311c89fd99fe0b2aabd4200787ebf40cd8e30d7d02d90f&o=	2026-09-29 02:08:16.753176+00
fe271e6e-e8e0-47b9-9c33-aeb8a6b7bdca	afc1ef81-973a-4a82-a904-4e9fbf0688ba	J Hotel Rinku	3	1.00	f	https://cf.bstatic.com/xdata/images/hotel/square500/615061499.jpg?k=92a41bac223510a5cfef0b6822c02b36c0da16ae4354ebc6cdc3a2a10ad1e419&o=	2026-09-29 02:08:16.753176+00
d32fb4d3-e502-428d-8db7-924500c1232d	afc1ef81-973a-4a82-a904-4e9fbf0688ba	Comfort Hotel Central International Airport	4	0.80	t	https://cf.bstatic.com/xdata/images/hotel/square500/804052916.jpg?k=d01fd7e67e6f8c35cc55184d565bd9e2748e54250710a45075e365c415832f95&o=	2026-09-29 02:08:16.753176+00
90a0df6e-8359-42b9-bcea-bc2033c763d5	afc1ef81-973a-4a82-a904-4e9fbf0688ba	Hotel Route-Inn Tokoname Ekimae	3	4.00	f	https://cf.bstatic.com/xdata/images/hotel/square500/677500991.jpg?k=c2c00772fc7035c3f251dd8c5f4d8818fb5068c58276dd7a01b6ac497a1f68dd&o=	2026-09-29 02:08:16.753176+00
81d86b26-a9a1-4c2e-be65-1e6fdc7bddf1	afc1ef81-973a-4a82-a904-4e9fbf0688ba	Nagashima Onsen Villa Kuwana ,Family & Group Stay with Private Onsen	5	2.00	t	https://cf.bstatic.com/xdata/images/hotel/square500/837411192.jpg?k=d22e562128882517469a1c9b3d86e7d5fbaa587038679e99bcbee4bfb7859f58&o=	2026-09-29 02:08:16.753176+00
54c42ccc-ad59-41ff-a696-6f1c76ce17b4	afc1ef81-973a-4a82-a904-4e9fbf0688ba	Sen no Yado Nagashima Nagoya	4	2.90	t	https://cf.bstatic.com/xdata/images/hotel/square500/790244455.jpg?k=cc5e931a03df4ff17f68711753c2fbd85ad6cfe177bd23522a105f5249734089&o=	2026-09-29 02:08:16.753176+00
84e7e79a-abec-4f0e-9def-f734b103cde9	afc1ef81-973a-4a82-a904-4e9fbf0688ba	ゲストハウス忍茶	3	1.90	f	https://cf.bstatic.com/xdata/images/hotel/square500/261778776.jpg?k=c794650e1217918b91f0a953367f49542d91dea1fc2e0fdfa7fa6c82c90ccd20&o=	2026-09-29 02:08:16.753176+00
b4d64b94-887b-4887-bb24-0e0661902e16	afc1ef81-973a-4a82-a904-4e9fbf0688ba	FRUOR Tokoname	5	0.90	t	https://cf.bstatic.com/xdata/images/hotel/square500/659554766.jpg?k=9cc00cbc32d96c125824961dd18dff9559fbfedeaa5d4db114fd446e4f8a546c&o=	2026-09-29 02:08:16.753176+00
9183c817-3456-4674-a59d-99528b5a202a	afc1ef81-973a-4a82-a904-4e9fbf0688ba	ぽんぽこハウス	5	2.70	t	https://cf.bstatic.com/xdata/images/hotel/square500/695396236.jpg?k=477aa378c17fa551afbb739324983ee4e6572c222d99e15084e25f28a3e5fea4&o=	2026-09-29 02:08:16.753176+00
5315df86-8c0c-45f8-a078-676ba7ee91f3	afc1ef81-973a-4a82-a904-4e9fbf0688ba	宿たぬきのねどこ	5	2.70	t	https://cf.bstatic.com/xdata/images/hotel/square500/645348307.jpg?k=55880a29e3a37c1df4b7a8d0e8da4df8ba7fd0bbc21e14ba237fc13bbce6b29b&o=	2026-09-29 02:08:16.753176+00
a1c53a21-1539-4c9a-aabb-bdca190eb868	afc1ef81-973a-4a82-a904-4e9fbf0688ba	HOTEL R9 The Yard Tokoname	3	1.90	f	https://cf.bstatic.com/xdata/images/hotel/square500/499859424.jpg?k=53aa61ef1ce0ba036fc43ba45d72a96f96c3d7b0f1b27b58f932566aa7b33277&o=	2026-09-29 02:08:16.753176+00
9f1b2899-bd0d-47dd-a9f5-2f7a0bc119f0	afc1ef81-973a-4a82-a904-4e9fbf0688ba	一棟貸し津インター車で7分駐車場3台最大9名出張グループ旅行に	4	2.30	t	https://cf.bstatic.com/xdata/images/hotel/square500/883070996.jpg?k=322c13b5116dfd03eb57ea4b509e49c211589ade5335a2b6415c3cc8a9374b8d&o=	2026-09-29 02:08:16.753176+00
7643cef4-e952-48d4-ab81-0c707a2d526e	afc1ef81-973a-4a82-a904-4e9fbf0688ba	HaterumaOrigin NECO	3	2.10	f	https://cf.bstatic.com/xdata/images/hotel/square500/898282482.jpg?k=05275d2061184f7b9a82c3b9bf83542bba8c84fbd09f332b455260d8825540ca&o=	2026-09-29 02:08:16.753176+00
c0175847-0df2-4b7f-91c3-06c53627f325	afc1ef81-973a-4a82-a904-4e9fbf0688ba	BBQ & Residence Tokoname - Vacation STAY 86709v	4	1.70	t	https://cf.bstatic.com/xdata/images/hotel/square500/515439873.jpg?k=aa6a0b8d540060540a38574dbef85da843058e260c2f87c23b99376cd90dd53d&o=	2026-09-29 02:08:16.753176+00
f2bac177-622f-46b9-8a49-3d85ea4fd1f2	66215536-b554-4028-90b0-be74b485f913	Radisson Blu Hotel Shanghai New World	5	29.40	t	https://cf.bstatic.com/xdata/images/hotel/square500/341074449.jpg?k=b20ff0d90fc89c336079c4ec188a5b3aed4cf3ac6a768ec347d44569edc5535e&o=	2026-09-29 02:08:44.30469+00
c2869f41-e3ee-4e9b-ac61-c564770e9385	66215536-b554-4028-90b0-be74b485f913	Radisson Collection Hyland Shanghai	4	28.90	t	https://cf.bstatic.com/xdata/images/hotel/square500/332055079.jpg?k=e3a3e6ddd4f00c06bfc2e33ae10ccf0fef5ed763de4bf55e369a242d577c2de6&o=	2026-09-29 02:08:44.30469+00
a7679771-c3f5-4146-ab06-c5254b9cac4d	66215536-b554-4028-90b0-be74b485f913	Pudong Shangri-La Shanghai	5	27.50	t	https://cf.bstatic.com/xdata/images/hotel/square500/677082763.jpg?k=1e0efd2d22e212697c98ff09502775672c39f4b38dc54b729c3a76f800173d12&o=	2026-09-29 02:08:44.30469+00
baf5de96-47c6-4efd-a04a-4bb5ac3d1486	66215536-b554-4028-90b0-be74b485f913	Shanghai Marriott Marquis City Centre	5	30.20	t	https://cf.bstatic.com/xdata/images/hotel/square500/697035493.jpg?k=4b4cca04d17cd1dd3ac15accb2b91eb0fb72b3422f97aebdce1f854df64fd452&o=	2026-09-29 02:08:44.30469+00
d66a37d1-0c8a-4d7a-8e1e-9f9d03b837f9	66215536-b554-4028-90b0-be74b485f913	Jing An Shangri-La, Shanghai	5	26.50	t	https://cf.bstatic.com/xdata/images/hotel/square500/33048216.jpg?k=4fa503da55248f788c9c06650bacd8b75ee9316e861e7fa44b7b3f75093e9e46&o=	2026-09-29 02:08:44.30469+00
9f4fe377-2af4-4990-b703-18964953bf99	66215536-b554-4028-90b0-be74b485f913	Crowne Plaza Shanghai Nanjing Road by IHG	5	30.40	t	https://cf.bstatic.com/xdata/images/hotel/square500/893152898.jpg?k=65680d9b4d5fde21b5203066a5f307e4711d1ddbc719be632b311836ae74dfaf&o=	2026-09-29 02:08:44.30469+00
32576f48-5d1a-4899-a841-693e1ea24aea	66215536-b554-4028-90b0-be74b485f913	Kerry Hotel Pudong, Shanghai	5	26.00	t	https://cf.bstatic.com/xdata/images/hotel/square500/209009291.jpg?k=d934cb47fa4089fd644148519f14dccd686af478cd05575691d3de351a50273c&o=	2026-09-29 02:08:44.30469+00
5f577aea-560f-4bd1-8dec-52e3bd05b4c6	66215536-b554-4028-90b0-be74b485f913	Conrad Shanghai	5	28.90	t	https://cf.bstatic.com/xdata/images/hotel/square500/857051133.jpg?k=5221d48a911dc045de122ea7031256fa7b668fba1126bdc73c20decee57019f8&o=	2026-09-29 02:08:44.30469+00
7b3cc1fd-f911-44a1-b547-e7084d552bd8	66215536-b554-4028-90b0-be74b485f913	The Langham, Shanghai, Xintiandi	5	29.30	t	https://cf.bstatic.com/xdata/images/hotel/square500/888133350.jpg?k=ffd7015990f6464b73f56cb5b83bb404b6687b5ec26e820084e82b31e5d48cab&o=	2026-09-29 02:08:44.30469+00
9d10fe1a-ed85-47ac-9306-a475121f643d	66215536-b554-4028-90b0-be74b485f913	Novotel Atlantis Shanghai	4	28.30	t	https://cf.bstatic.com/xdata/images/hotel/square500/814828644.jpg?k=da40c11423624c131bbda278424271b07cc293394257e1ab4fa7212654f515cd&o=	2026-09-29 02:08:44.30469+00
ba1b800f-ebbf-4af3-b86f-5cb16c3b41e5	66215536-b554-4028-90b0-be74b485f913	Grand Hyatt Shanghai	5	30.20	t	https://cf.bstatic.com/xdata/images/hotel/square500/606768682.jpg?k=a558b79cf36157bebf09a1f10d702cf907c5bd6d78b3ec8edeafeb327b72d032&o=	2026-09-29 02:08:44.30469+00
1a2b3b5e-d930-43fa-bfd7-b9926ad389cf	66215536-b554-4028-90b0-be74b485f913	IFC Residence	5	29.30	t	https://cf.bstatic.com/xdata/images/hotel/square500/188046236.jpg?k=c92af4a951760b0df472c914df0d409db54b5426602b10d1fc13d6501d359b0a&o=	2026-09-29 02:08:44.305689+00
4cd832f7-1bc5-418b-b3c8-b05fba0a7c4b	66215536-b554-4028-90b0-be74b485f913	Thompson Shanghai Expo, by Hyatt	5	29.10	t	https://cf.bstatic.com/xdata/images/hotel/square500/888093448.jpg?k=696abdbf753ac61661d521c60e6e09431e8685e6c2abddcebd9025b1731f2711&o=	2026-09-29 02:08:44.305689+00
2c7cce53-adc4-49da-8578-a3e9524ff1f7	66215536-b554-4028-90b0-be74b485f913	Hyatt on the Bund Shanghai - a Grand Hyatt hotel	5	27.90	t	https://cf.bstatic.com/xdata/images/hotel/square500/895293183.jpg?k=bc6d68c1ad9a701721e60f145007aec733c1945dd36aaa19a5a3c617b58f1642&o=	2026-09-29 02:08:44.305689+00
42b91315-1757-4d8a-a6a6-8c0e39223c7e	66215536-b554-4028-90b0-be74b485f913	Amara Shanghai	5	26.00	t	https://cf.bstatic.com/xdata/images/hotel/square500/129838510.jpg?k=8920e1a2d54437d15974859f9a53a946400c768b9cdf6bf0a69996cdb360330f&o=	2026-09-29 02:08:44.305689+00
3a657909-e5bd-4fca-a351-7961c150e391	66215536-b554-4028-90b0-be74b485f913	Golden Tulip New Asia Hotel The Bund Shanghai	4	30.30	t	https://cf.bstatic.com/xdata/images/hotel/square500/158602043.jpg?k=c445f25b301a5ae57b319221d2dec6e3b2ffbfc9fec4afcfb084a8a7aaccfd28&o=	2026-09-29 02:08:44.305689+00
03fa35ea-f11c-4e5d-97a1-cc85e0b07577	66215536-b554-4028-90b0-be74b485f913	The Kunlun Jing An	5	26.40	t	https://cf.bstatic.com/xdata/images/hotel/square500/706224658.jpg?k=3281f4f49318390daf7b50dd7d45925c7495825cb921feafc8bc9de9907b7750&o=	2026-09-29 02:08:44.305689+00
cf44b738-bc53-492e-88eb-e19272880e6e	66215536-b554-4028-90b0-be74b485f913	The St. Regis on the Bund, Shanghai	5	26.10	t	https://cf.bstatic.com/xdata/images/hotel/square500/813717791.jpg?k=6829173f66b857c9ecb3034a30858d145b212c979098d506a4fb818f8ecb82f6&o=	2026-09-29 02:08:44.305689+00
156438e3-d768-42e4-a901-3c645f07f5c4	66215536-b554-4028-90b0-be74b485f913	Magnificent International Hotel	3	25.80	f	https://cf.bstatic.com/xdata/images/hotel/square500/479720024.jpg?k=4c5559d6f3aa89674b347ee1918d3a0b402eebb5c21c45ed38aae1d377b97a60&o=	2026-09-29 02:08:44.305689+00
04e6d346-2267-49bc-a520-c5dc70a692aa	66215536-b554-4028-90b0-be74b485f913	Holiday Inn Express Shanghai Putuo by IHG	4	29.90	t	https://cf.bstatic.com/xdata/images/hotel/square500/789556572.jpg?k=98b94364a8408078fddad6cb1594bcf5fc6997dd875208117adfe601cac07826&o=	2026-09-29 02:08:44.305689+00
b2baf625-d977-4ff8-8017-de7fb3e87833	b1044436-1e90-4ea4-aa04-a6be47db01d2	Comfort Inn & Suites Downtown Brickell-Port of Miami	4	11.70	t	https://cf.bstatic.com/xdata/images/hotel/square500/320338030.jpg?k=9b97967b95da4aca1a2d2e697a67b6b7bb4691b92174acb606575dd521566e8f&o=	2026-09-29 02:09:14.045193+00
23dd7aad-921e-408e-ae6a-3083d692b6e3	b1044436-1e90-4ea4-aa04-a6be47db01d2	Clarion Inn & Suites Miami International Airport	3	10.50	f	https://cf.bstatic.com/xdata/images/hotel/square500/602835789.jpg?k=29848249311d1bb11d543e7b34470fddf0c014e140ea228b05da0f8a65719c38&o=	2026-09-29 02:09:14.045193+00
ae8b0299-c920-438c-95bd-6cc3a8aaf71c	b1044436-1e90-4ea4-aa04-a6be47db01d2	Luxury 2BR Downtown Miami Near Worldcenter	3	13.40	f	https://cf.bstatic.com/xdata/images/hotel/square500/904347073.jpg?k=b98341274c2d3e12977b5e681a88156a0e8af6f1eb6f3f2eda44b307cc61cd17&o=	2026-09-29 02:09:14.045193+00
cfb4235e-9f3e-48df-a1a3-1032ee9790e9	b1044436-1e90-4ea4-aa04-a6be47db01d2	Brickell 2BR Escape Stunning Water and City Views	3	11.50	f	https://cf.bstatic.com/xdata/images/hotel/square500/891954546.jpg?k=b9e44dfd03b52d5acecc5e425313cc6408c95406c070a84c8774fe0d91c4217b&o=	2026-09-29 02:09:14.045193+00
ddebe28d-61d2-4ca0-8404-00b08376d4a9	b1044436-1e90-4ea4-aa04-a6be47db01d2	Modern Downtown Studio with Skyline View	4	13.80	t	https://cf.bstatic.com/xdata/images/hotel/square500/872622510.jpg?k=4cd16af187898291855056b7af78aa7fc9e4179a53bd8dc1440317387f40c99b&o=	2026-09-29 02:09:14.045193+00
3c298fef-4e7c-42a6-81d4-7e0fc50f7573	b1044436-1e90-4ea4-aa04-a6be47db01d2	AC Hotel Miami Wynwood	4	10.70	t	https://cf.bstatic.com/xdata/images/hotel/square500/446538186.jpg?k=eb2af5b1e54fde8d5cb801a7cfc3d6591d90f0fc1ac3afb662f22e6db02f8de7&o=	2026-09-29 02:09:14.045193+00
eecf52f3-a147-47ef-b768-8f3a770e4503	b1044436-1e90-4ea4-aa04-a6be47db01d2	Vibras Wellness	4	11.10	t	https://cf.bstatic.com/xdata/images/hotel/square500/904167734.jpg?k=5fbc956d5ae97a79fbbed3436e666fdcdf04f41698d2d14fbd50611d6a896429&o=	2026-09-29 02:09:14.045193+00
2b465bad-61f7-4d0d-ae32-6052384d295b	b1044436-1e90-4ea4-aa04-a6be47db01d2	Quality Inn Miami Airport - Doral	3	14.00	f	https://cf.bstatic.com/xdata/images/hotel/square500/382114256.jpg?k=dc3d03d9bfe5ca5eae3bc25f356da23228a32dd3a8b5b03b088cd2cf97ff0a37&o=	2026-09-29 02:09:14.045193+00
8f9fb51f-863f-4ee2-a197-b00f501b01b7	b1044436-1e90-4ea4-aa04-a6be47db01d2	Days Inn by Wyndham Miami Airport North	2	13.30	f	https://cf.bstatic.com/xdata/images/hotel/square500/498616397.jpg?k=726428b7cecd8534d491b8ae0668fddb5e9c6db694abbb9b36b2c57409aadb36&o=	2026-09-29 02:09:14.045193+00
48384a21-360e-41af-8c18-cf7c4093a984	b1044436-1e90-4ea4-aa04-a6be47db01d2	La Quinta Inn by Wyndham Miami Airport North	3	12.10	f	https://cf.bstatic.com/xdata/images/hotel/square500/535627853.jpg?k=bc74244566cd84a507d0e758151f0333fe8fe59abe7032637463f065ab80ff7a&o=	2026-09-29 02:09:14.045193+00
c80133d0-69af-4daf-8332-fc09fb93fc15	b1044436-1e90-4ea4-aa04-a6be47db01d2	Nuvo Suites Hotel - Miami Doral	4	10.40	t	https://cf.bstatic.com/xdata/images/hotel/square500/452037458.jpg?k=66dd7f4d880d365c2023a805a11ab02fd9b4adfc426e644f98c4fc9d49d1af70&o=	2026-09-29 02:09:14.045193+00
58b42130-4c66-4e4e-b29b-db2c131d535a	b1044436-1e90-4ea4-aa04-a6be47db01d2	Kompose Boutique Miami Airport	4	10.70	t	https://cf.bstatic.com/xdata/images/hotel/square500/635312394.jpg?k=90ca144c2cb454d5f68c7461d0e5deb49743bdd88e3d3f99452bd86129ed11fb&o=	2026-09-29 02:09:14.045193+00
e0774256-f7ca-4af6-887b-c8058156afba	b1044436-1e90-4ea4-aa04-a6be47db01d2	Sleep Inn Miami Airport	3	9.70	f	https://cf.bstatic.com/xdata/images/hotel/square500/643163290.jpg?k=ab09350a74d0e88354391414d1da36a163918c0e990ea6ec8b40ecb176071b4e&o=	2026-09-29 02:09:14.045193+00
1583afee-518b-4de2-9c5e-96b7f1b325c1	b1044436-1e90-4ea4-aa04-a6be47db01d2	DoubleTree by Hilton Miami North I-95	4	11.50	t	https://cf.bstatic.com/xdata/images/hotel/square500/569252127.jpg?k=caa3a609cf88d43e4ca96cb99fa84e3c012db5239563645b9ddca91a7126812b&o=	2026-09-29 02:09:14.045193+00
450ae1d4-80fb-4d06-8c12-24d5219f305d	b1044436-1e90-4ea4-aa04-a6be47db01d2	Wyndham Garden Miami International Airport	4	11.60	t	https://cf.bstatic.com/xdata/images/hotel/square500/890733152.jpg?k=f61fa214c83be401faeaf8e2d1e22689e19b3c2550d124a43acd187d6cb1d15f&o=	2026-09-29 02:09:14.045193+00
c3ada705-8765-4228-9ee2-87dd7116a54c	b1044436-1e90-4ea4-aa04-a6be47db01d2	EAST Miami	5	13.70	t	https://cf.bstatic.com/xdata/images/hotel/square500/493547981.jpg?k=5a21d8a80124f6043460c8d093cdb69ace1cdb802e9e1861afc49a472aabb492&o=	2026-09-29 02:09:14.045193+00
9d059e99-f163-495d-9f9e-5f3c8ca18354	b1044436-1e90-4ea4-aa04-a6be47db01d2	Courtyard Miami Downtown Brickell Area	3	10.20	f	https://cf.bstatic.com/xdata/images/hotel/square500/643679263.jpg?k=3a579a0977cfa3bed2510c3beb590504fb57727b9e1e1c75d8ebb94da663d096&o=	2026-09-29 02:09:14.045193+00
e442513e-6515-493f-a035-cd61b2fce80e	b1044436-1e90-4ea4-aa04-a6be47db01d2	B&B Hotel Miami Airport	3	10.90	f	https://cf.bstatic.com/xdata/images/hotel/square500/827095601.jpg?k=6e58f8d57aed4dbf571bce377b38ba448bc47997240149328d210cf825151cb8&o=	2026-09-29 02:09:14.045193+00
17d53846-a881-4036-9ab5-c6478226e586	b1044436-1e90-4ea4-aa04-a6be47db01d2	Red Roof Inn PLUS Miami Airport	2	13.10	f	https://cf.bstatic.com/xdata/images/hotel/square500/491539039.jpg?k=c0ccfa4d2adab6fab0222a7caf9e61040a6d043baf39cf6cc2d6949e0bf9e994&o=	2026-09-29 02:09:14.045193+00
4df68c2c-daef-40ff-b67f-518a1bfc2f7b	b1044436-1e90-4ea4-aa04-a6be47db01d2	Wingate by Wyndham Miami Airport	3	11.10	f	https://cf.bstatic.com/xdata/images/hotel/square500/156653242.jpg?k=3feccf6d216e1f74eb92f84291ec5fd79f8dcf6faddf7ab9dbaea254cb20643a&o=	2026-09-29 02:09:14.045193+00
a70925c9-82f2-48a7-9f74-fa7886d833eb	36851257-396b-48fa-9539-219a07248dc0	LELUX Hotel	3	5.00	f	https://cf.bstatic.com/xdata/images/hotel/square500/95837639.jpg?k=fa3cafe1d16b1d842c060f596cbb3454eb9227efe00aa3fe060834214e4113d7&o=	2026-09-29 02:09:42.093942+00
2a02016a-9359-4b24-bab8-6065b4e5d253	36851257-396b-48fa-9539-219a07248dc0	Hotel les Suites Labelle	3	4.80	f	https://cf.bstatic.com/xdata/images/hotel/square500/495161366.jpg?k=16e150b11fe6097a00e647292bb1cd6086e8c5a5344697a9fcc4bef5964e4c17&o=	2026-09-29 02:09:42.093942+00
651cdabb-e67b-43d9-9422-e28f36bb63c6	36851257-396b-48fa-9539-219a07248dc0	Days Inn by Wyndham Montreal East	3	7.00	f	https://cf.bstatic.com/xdata/images/hotel/square500/210822554.jpg?k=deecf289ce8e706a4de7f4983ba2620237341600273b7f5d01ae34681eeb78c8&o=	2026-09-29 02:09:42.093942+00
280489a2-838b-46e5-81bc-3313ac3629b6	36851257-396b-48fa-9539-219a07248dc0	Hotel Newstar Montréal	3	7.80	f	https://cf.bstatic.com/xdata/images/hotel/square500/895118231.jpg?k=f78866e28d5011ebb1e0c7d9e0cfae2a7600b969f691a9421e5cefc025b0234f&o=	2026-09-29 02:09:42.093942+00
7958ecde-4971-4236-a1e1-89cea5368c18	36851257-396b-48fa-9539-219a07248dc0	Central Studio For 3 Guest With Parking	3	4.70	f	https://cf.bstatic.com/xdata/images/hotel/square500/920198565.jpg?k=2c6d881d9a879b71d6164f51ae72ae75349ff781a4e2e7d964755ae252135e65&o=	2026-09-29 02:09:42.093942+00
8c0033c7-d1a8-466b-9010-be3c3bc0720c	36851257-396b-48fa-9539-219a07248dc0	Holiday Inn Express Montreal Airport - St-Laurent by IHG	4	8.90	t	https://cf.bstatic.com/xdata/images/hotel/square500/731269446.jpg?k=a45519886f0adf98a480cfcfc262a084c6bbe00eb4ca333a92d3fc129fa76c42&o=	2026-09-29 02:09:42.093942+00
bb3efaff-e27e-421b-8c3d-d425bb939511	36851257-396b-48fa-9539-219a07248dc0	Hotel Chrome Montreal Centre-Ville	3	6.40	f	https://cf.bstatic.com/xdata/images/hotel/square500/89912519.jpg?k=9acd0b78ef542c7776c8a12fbdf5d1e7ecc07c66590cc2055a23ad2e5c170204&o=	2026-09-29 02:09:42.093942+00
07f70890-804f-49ec-b967-7a593d8fbac1	36851257-396b-48fa-9539-219a07248dc0	Staybridge Suites Montreal Airport - St-Laurent by IHG	4	6.70	t	https://cf.bstatic.com/xdata/images/hotel/square500/741372770.jpg?k=476ba19f11b5c077cec1bbbd4c3461a622c1f1d2c3532e6169066f9be17362bc&o=	2026-09-29 02:09:42.093942+00
7ce83da4-6ace-46f2-91a8-838bb7ce0448	36851257-396b-48fa-9539-219a07248dc0	Hotel Europa, BW Signature Collection	3	7.10	f	https://cf.bstatic.com/xdata/images/hotel/square500/894684061.jpg?k=7d5860ee61df7393aaee2edba5975e96e57eb8f9b0c07882a315b191cb4bacee&o=	2026-09-29 02:09:42.093942+00
3526498a-4e83-4d2c-9732-a4f1ef0ad9b6	36851257-396b-48fa-9539-219a07248dc0	Empire Suites	4	4.50	t	https://cf.bstatic.com/xdata/images/hotel/square500/443773979.jpg?k=45a9a9763ff18cab5f90fce8d8e49c3666a6ebcb999aee44ade97e0a99443690&o=	2026-09-29 02:09:42.093942+00
bc772722-749f-4c51-a215-e17dff4e92c6	36851257-396b-48fa-9539-219a07248dc0	Hyatt Centric Montreal	4	4.60	t	https://cf.bstatic.com/xdata/images/hotel/square500/860375930.jpg?k=d3341a56d4930b2cccdc7440578dcef8ad2aff62b49344439d13f25c5c0ffd06&o=	2026-09-29 02:09:42.093942+00
a92b3c20-adc9-43e5-a981-17f6efddc16f	36851257-396b-48fa-9539-219a07248dc0	Le Dauphin Montréal Centre-Ville	3	6.80	f	https://cf.bstatic.com/xdata/images/hotel/square500/87714355.jpg?k=376848e11f5adf64bebae0ee2177721848473189a983c60690e3040a53c06b19&o=	2026-09-29 02:09:42.093942+00
da8ff546-e2a3-4a1b-83bd-bf2506452d83	36851257-396b-48fa-9539-219a07248dc0	Ramada Plaza by Wyndham Montreal	3	6.30	f	https://cf.bstatic.com/xdata/images/hotel/square500/910596278.jpg?k=fe9b5f63297d289471e136c4db83ed0d70322e8ba4f9e5b9c2290c6163705f60&o=	2026-09-29 02:09:42.093942+00
16c7eef4-93ce-4062-94bb-bd732b44dc7f	36851257-396b-48fa-9539-219a07248dc0	Le Centre Sheraton Montreal Hotel	4	6.00	t	https://cf.bstatic.com/xdata/images/hotel/square500/491195241.jpg?k=efdc225425947453f6749408a00061b08942de96cb05cc435fb04a180fde77ca&o=	2026-09-29 02:09:42.093942+00
7681afa4-443a-4e88-86b3-dd2e1bc86aab	36851257-396b-48fa-9539-219a07248dc0	Travelodge by Wyndham Montreal Centre	3	8.10	f	https://cf.bstatic.com/xdata/images/hotel/square500/565701255.jpg?k=4a5a41ca1e60e294fff8927aaa86ffeb4375e41fc10ffc138efa55f4c885b710&o=	2026-09-29 02:09:42.093942+00
9af93e9d-bfd0-4a1d-a16b-efd8134be1e3	36851257-396b-48fa-9539-219a07248dc0	Le Nouvel Hotel	4	4.00	t	https://cf.bstatic.com/xdata/images/hotel/square500/80101904.jpg?k=a278ce767982afbc083808368186e0f0a5cfc881bb0db51a3a26ede3165e26ca&o=	2026-09-29 02:09:42.093942+00
0a674c37-7929-407e-8e82-fce5379408d8	36851257-396b-48fa-9539-219a07248dc0	Tru By Hilton Montréal centre-ville	3	4.60	f	https://cf.bstatic.com/xdata/images/hotel/square500/746538380.jpg?k=fb1b08439fec830eb1e7d9e2b789ab11945f56945d9f46c102b3a3968106039f&o=	2026-09-29 02:09:42.093942+00
819ef41a-30cf-4ad2-b461-ecaf9c432150	36851257-396b-48fa-9539-219a07248dc0	Hotel le Roberval	3	5.40	f	https://cf.bstatic.com/xdata/images/hotel/square500/489279866.jpg?k=c9e74ac9aba6d2ecf06f44a2969bac9d77afa5fce805ff0710783c294720ffa0&o=	2026-09-29 02:09:42.093942+00
72536edc-118a-49ec-97e9-20855b76fe21	36851257-396b-48fa-9539-219a07248dc0	Hyatt Place Montreal - Downtown	3	5.40	f	https://cf.bstatic.com/xdata/images/hotel/square500/380455510.jpg?k=9ca9a74478d4361396631a8d8f91ca2ce903624660361f45d0a0c686627edbb5&o=	2026-09-29 02:09:42.093942+00
9efdb11c-11cf-402e-b948-7c64ecff4a4e	36851257-396b-48fa-9539-219a07248dc0	Samesun Montreal Hotel & Hostel	3	8.30	f	https://cf.bstatic.com/xdata/images/hotel/square500/375214142.jpg?k=0c14f0bf7e426aae104f1e6c0c7007d39f26e63ccb3686c37658ba1f07cb3ddf&o=	2026-09-29 02:09:42.094949+00
43ed2e67-02ba-46a8-927a-49eed18d3750	4feae55b-e6e4-4d97-b62c-bc55a501af51	Fairmont Monte Carlo	4	0.80	t	https://cf.bstatic.com/xdata/images/hotel/square500/914961362.jpg?k=85caf51115ffe5867efd86b74a8653cfcee5e5277c1fb0976a5e03c72913b094&o=	2026-09-29 02:10:08.408592+00
f972242b-3df9-4b23-b2cc-d930d49c9d4f	4feae55b-e6e4-4d97-b62c-bc55a501af51	Le Méridien Beach Plaza	4	0.80	t	https://cf.bstatic.com/xdata/images/hotel/square500/708223901.jpg?k=be122b093e8a91aee4e12076b0111e7f4bc4c9c4c979458ace35fcacd6700b0c&o=	2026-09-29 02:10:08.408592+00
8b9a7372-75d6-4361-ac19-98aa4576c3e1	4feae55b-e6e4-4d97-b62c-bc55a501af51	Columbus Hotel Monte-Carlo, Curio Collection by Hilton	3	0.80	f	https://cf.bstatic.com/xdata/images/hotel/square500/510073439.jpg?k=02fc03a1cee93992a4d97a7fc4809fa96a615d89a5de4736710a4f64989a5ea4&o=	2026-09-29 02:10:08.408592+00
327ec801-d65d-4b5f-b4df-db6ba9fb7fa5	4feae55b-e6e4-4d97-b62c-bc55a501af51	Suite Apartment in MC Center, 5min walk to Casino & the Port and 1min from underground train station	4	1.60	t	https://cf.bstatic.com/xdata/images/hotel/square500/611891609.jpg?k=92faa54186b2adc1523975cde16a855259b03b95b39c8908ed53f65079e7f19b&o=	2026-09-29 02:10:08.408592+00
3f6cafac-5660-47c7-8c9c-96210086fbfe	4feae55b-e6e4-4d97-b62c-bc55a501af51	Monaco quartier Monte Carlo magnifique 2 pièces	4	0.80	t	https://cf.bstatic.com/xdata/images/hotel/square500/357581828.jpg?k=359cea4ee75bf8ccd1cfe0172b1464b9aec70296f69b9a09dcf72995a50b7f7b&o=	2026-09-29 02:10:08.408592+00
8981fd17-6372-4dff-b284-b43271a01e9e	4feae55b-e6e4-4d97-b62c-bc55a501af51	Princess Palace Monaco	4	0.90	t	https://cf.bstatic.com/xdata/images/hotel/square500/920327942.jpg?k=f4678d34ebc78179e75d06919a48d8d6e400fa575563aa9672811e14cb46b332&o=	2026-09-29 02:10:08.408592+00
99fdd9b9-efa5-44b3-935f-e3dc8c42d4f0	4feae55b-e6e4-4d97-b62c-bc55a501af51	Appartement Centre ville carré d'Or	5	0.80	t	https://cf.bstatic.com/xdata/images/hotel/square500/296448580.jpg?k=a2ac4bc4e0c37f793c2998be73a02c402e098cefb386d88581dab745ffd59095&o=	2026-09-29 02:10:08.408592+00
b2de0db1-c0cb-4651-9ac0-9163d1119eed	4feae55b-e6e4-4d97-b62c-bc55a501af51	La Victoire	4	0.80	t	https://cf.bstatic.com/xdata/images/hotel/square500/560270250.jpg?k=6cbb622b4df377c264ba1ab7d10ce34c3bf29da7cd34169707bfa394b93efd3d&o=	2026-09-29 02:10:08.408592+00
5d89b23f-5aed-4af6-85c3-2448f5ba783e	4feae55b-e6e4-4d97-b62c-bc55a501af51	Perle	3	0.80	f	https://cf.bstatic.com/xdata/images/hotel/square500/915433480.jpg?k=cdc76aa818b22064a73f953724e539ce6573994eb9eb139978b5c4aee6c4c5f2&o=	2026-09-29 02:10:08.408592+00
c0cfdaaa-de88-4c58-9949-de41725598b7	4feae55b-e6e4-4d97-b62c-bc55a501af51	Charming 2 Bedroom Haven Steps Away from Prince's Palace	5	2.00	t	https://cf.bstatic.com/xdata/images/hotel/square500/468009914.jpg?k=33f844b29e8c703de5fd0e5f0073cd5f5c17611bb96473a7ba7d413ec74d77d5&o=	2026-09-29 02:10:08.408592+00
d7060517-9523-428f-aa9d-3499c0b09a34	4feae55b-e6e4-4d97-b62c-bc55a501af51	Monaco Prestige Residence	4	0.80	t	https://cf.bstatic.com/xdata/images/hotel/square500/920333544.jpg?k=071e6b8bc68b317cb17030441580d5be94821a1f773108634713704e684d75c0&o=	2026-09-29 02:10:08.408592+00
1c9fb8ac-53c1-4de3-87f5-4808ecb5e944	4feae55b-e6e4-4d97-b62c-bc55a501af51	Hébergement avec parking et vue magnifique à Monaco	3	0.80	f	https://cf.bstatic.com/xdata/images/hotel/square500/921263997.jpg?k=e67917a3e91d0c932909fc0d7465151ed415602412c9202be478e399fdca7703&o=	2026-09-29 02:10:08.408592+00
cab02c01-4fc6-4109-8c1f-50eb19e61802	4feae55b-e6e4-4d97-b62c-bc55a501af51	Maison Blanc	5	0.80	t	https://cf.bstatic.com/xdata/images/hotel/square500/666236060.jpg?k=49b12212216ae228848fb7ff0406ce8c196a053fb6d63a9c12b5e4a0e8ef7cd6&o=	2026-09-29 02:10:08.408592+00
39067adb-f720-434a-9c95-b6858fdfa847	4feae55b-e6e4-4d97-b62c-bc55a501af51	The Monte Carlo Pearl	4	0.80	t	https://cf.bstatic.com/xdata/images/hotel/square500/816325241.jpg?k=1ff866236ff462731b9d2bbf267c898c4831a06dcb500e28a40acaba41538d5e&o=	2026-09-29 02:10:08.408592+00
85a3bc94-bfbd-48eb-8df7-635ff7bc2b7c	4feae55b-e6e4-4d97-b62c-bc55a501af51	Monaco Monte-Carlo Formula One	5	0.90	t	https://cf.bstatic.com/xdata/images/hotel/square500/829989330.jpg?k=ba838d5d58c9cee5f495dddffde6d81992b0810763e2ab64fafc90d46b74926d&o=	2026-09-29 02:10:08.408592+00
e251de01-56fb-46da-a16a-c21c53edc327	4feae55b-e6e4-4d97-b62c-bc55a501af51	Studio in Central Monaco	4	0.80	t	https://cf.bstatic.com/xdata/images/hotel/square500/913120693.jpg?k=53d88d11ebb9f01069d05de13235465b04145f24fa5c4cb5aa9e8c59b7200b04&o=	2026-09-29 02:10:08.408592+00
3e1d4211-1fdc-4d66-8277-e8bff55eacba	4feae55b-e6e4-4d97-b62c-bc55a501af51	Appartement Monaco	3	2.90	f	https://cf.bstatic.com/xdata/images/hotel/square500/822367788.jpg?k=ab44dca5c55660a466d0187fb245b862aee5a4dd871bb5c8d4b69aa68109f82f&o=	2026-09-29 02:10:08.408592+00
7b32ba3a-1d82-433a-87ff-629cc2fd970f	4feae55b-e6e4-4d97-b62c-bc55a501af51	Monaco Home just 200 mt from Casinò Monte Carlo	5	2.40	t	https://cf.bstatic.com/xdata/images/hotel/square500/452768021.jpg?k=e3d8c11d42bb80185f24e899323f8e06684b03af4e88f8a731e32b8996a7f9c5&o=	2026-09-29 02:10:08.408592+00
698f6a85-8c62-497d-833c-b6efa1b371c1	4feae55b-e6e4-4d97-b62c-bc55a501af51	MonteCarlo Seaview	1	0.80	f	https://cf.bstatic.com/xdata/images/hotel/square500/867233886.jpg?k=a4b840c4e3f0266ebaed64f9a7d24c33306eb71b12788ace1e2b9386ed78a77e&o=	2026-09-29 02:10:08.408592+00
972f3ce5-45f8-4ab7-b166-863449fc7b80	05e3a519-00e1-47a3-8c56-c3e6f5a06514	Jupiter Algarve Hotel - Beach & Spa	4	13.20	t	https://cf.bstatic.com/xdata/images/hotel/square500/566062448.jpg?k=f24aed29b4ef11999fea79c225bf97aca9064cd8fe41b20278e33f6a79cf0520&o=	2026-09-29 02:10:37.277645+00
67827982-bb75-4080-810d-44b08718fcb7	05e3a519-00e1-47a3-8c56-c3e6f5a06514	Flamingo Apartments	4	15.30	t	https://cf.bstatic.com/xdata/images/hotel/square500/348624175.jpg?k=76315ec7486cd718f319827059227ac761d45b778dd13b0b5d16bc3d240509c6&o=	2026-09-29 02:10:37.277645+00
29b12bef-75a3-4bec-a2b9-c86806f4dda0	05e3a519-00e1-47a3-8c56-c3e6f5a06514	Hotel Made Inn	2	13.90	f	https://cf.bstatic.com/xdata/images/hotel/square500/257858817.jpg?k=80f7de450fb631da2fcdb32442758fe54f4b644aeaf992805decc255fd8db92a&o=	2026-09-29 02:10:37.277645+00
f882742b-daab-47ad-b4a5-6970acfc0fda	05e3a519-00e1-47a3-8c56-c3e6f5a06514	Next Inn	4	13.90	t	https://cf.bstatic.com/xdata/images/hotel/square500/295098017.jpg?k=52aa3c88c037fae2d68d02b86f95fc44916b16bdeece5128a49a4ecf465ce9b8&o=	2026-09-29 02:10:37.277645+00
ec0f6e47-1013-4566-96a0-804bc019395d	05e3a519-00e1-47a3-8c56-c3e6f5a06514	Vista Marina Apartamentos Turisticos	4	15.00	t	https://cf.bstatic.com/xdata/images/hotel/square500/589084376.jpg?k=6fc480d0808f8470dc75078c077b2be0cada2902ec9e847b850c37c15314da86&o=	2026-09-29 02:10:37.277645+00
92ed5518-6e23-4844-bc38-103326866c78	05e3a519-00e1-47a3-8c56-c3e6f5a06514	Rocha Gardens Apartment	5	16.80	t	https://cf.bstatic.com/xdata/images/hotel/square500/890849378.jpg?k=18f11b9499eb39aa2681459374dde8079b2f47b8736e44b244bdea730f666397&o=	2026-09-29 02:10:37.277645+00
710fa1be-cf7d-455c-8ef3-7bcb71467d67	05e3a519-00e1-47a3-8c56-c3e6f5a06514	Apartment Rocha Sol	5	14.20	t	https://cf.bstatic.com/xdata/images/hotel/square500/335725767.jpg?k=866b8d54cd518650baebb08b105123663da6a43f5be32300b53662f4433806cd&o=	2026-09-29 02:10:37.277645+00
682bb9ed-988e-4bd2-b4af-f7b9bf63ca84	05e3a519-00e1-47a3-8c56-c3e6f5a06514	Residencial Campo-Mar by Umbral	3	14.30	f	https://cf.bstatic.com/xdata/images/hotel/square500/153786499.jpg?k=df54307bc94e7b4c9b9a823c8d402ab0684e17b960182602fa25a706067b21b5&o=	2026-09-29 02:10:37.278613+00
56a593aa-fb9b-4083-82d2-76a86f1ab16a	05e3a519-00e1-47a3-8c56-c3e6f5a06514	Fortaleza Sea-View w Balcony by LovelyStay	4	15.80	t	https://cf.bstatic.com/xdata/images/hotel/square500/362120180.jpg?k=78288df09ceee997dac5814d78cf0ecdee894f8f8cdd62ba63b4a01f3f191b49&o=	2026-09-29 02:10:37.278613+00
97c2366c-9446-4840-a745-9e9c154342fd	05e3a519-00e1-47a3-8c56-c3e6f5a06514	Jardins da Rocha BeachView by Encantos do Algarve 19A	4	13.80	t	https://cf.bstatic.com/xdata/images/hotel/square500/256799778.jpg?k=98495204d7157707a2b82935d26982594c590fbad17c2212ed6e902c34d4a983&o=	2026-09-29 02:10:37.278613+00
034c780e-92be-4d11-b515-99d6002468f3	05e3a519-00e1-47a3-8c56-c3e6f5a06514	Da Rocha Beach 50M, AMAZING Sunset SEA VIEW	5	12.70	t	https://cf.bstatic.com/xdata/images/hotel/square500/843486918.jpg?k=bba11a1fbcb7fc71553f64a0508544638a033e7ef85a0ed95f03920a5f857de8&o=	2026-09-29 02:10:37.278613+00
6e3fafe9-af5c-4d46-99dc-b5ff5441d958	05e3a519-00e1-47a3-8c56-c3e6f5a06514	Hotel Avenida Praia	3	15.00	f	https://cf.bstatic.com/xdata/images/hotel/square500/545723927.jpg?k=42c65f5f9de43d5fdf99fa929326df1b6aebfa197b235c74b209b42e2b845131&o=	2026-09-29 02:10:37.278613+00
57e59084-1668-4504-915d-2b86cdc03f9e	05e3a519-00e1-47a3-8c56-c3e6f5a06514	Apartamentos Primavera Praia e Piscina	4	13.40	t	https://cf.bstatic.com/xdata/images/hotel/square500/426753132.jpg?k=146cefcfba814495aa4c47c5d5c01cd4d70b50db0ba1cd4fcaadf2114ad97eec&o=	2026-09-29 02:10:37.278613+00
654e14df-bac6-4db5-96fb-cc81cca21630	05e3a519-00e1-47a3-8c56-c3e6f5a06514	Vista Marina Praia C by Urban Beach Rentals	5	16.50	t	https://cf.bstatic.com/xdata/images/hotel/square500/567304331.jpg?k=1427cafab558cd717eb956bbe714396c8c725565a704ddda9adeda835c01721f&o=	2026-09-29 02:10:37.278613+00
e3850100-b50e-4b5c-b505-340a5c606e83	05e3a519-00e1-47a3-8c56-c3e6f5a06514	Amazing Pool and Sun, Beach Apartment	4	15.20	t	https://cf.bstatic.com/xdata/images/hotel/square500/843541659.jpg?k=f7819f00094aaff2b46d9ed07915078f01ea5d88119f6a25b101bf985b3d0f41&o=	2026-09-29 02:10:37.278613+00
1951f164-f46e-477a-bf8c-7bfcf891c089	05e3a519-00e1-47a3-8c56-c3e6f5a06514	Panorama Family Apartment	5	15.80	t	https://cf.bstatic.com/xdata/images/hotel/square500/565558856.jpg?k=707efaa09eb76a8103ca8cfba02de1fb11f41540ddbf6d75db89e4bd77bdba74&o=	2026-09-29 02:10:37.278613+00
ec762ed0-31ff-4fd9-b93f-25d28147a250	05e3a519-00e1-47a3-8c56-c3e6f5a06514	Jupiter Marina Hotel - Couples & Spa	4	12.80	t	https://cf.bstatic.com/xdata/images/hotel/square500/613395820.jpg?k=cd34bd31003f8a30e8f095cbd34a77aa4a58b622950e47dc4b917ea968c7ee78&o=	2026-09-29 02:10:37.278613+00
618b0b47-6974-45b0-820d-fb35dc888ffe	05e3a519-00e1-47a3-8c56-c3e6f5a06514	T1 Club Praia Mar Piscina Praia e Por do Sol	5	13.40	t	https://cf.bstatic.com/xdata/images/hotel/square500/426560634.jpg?k=03481fa986197bbd058c07c2393a54f2cf10b052134d9623632a56a81392615e&o=	2026-09-29 02:10:37.278613+00
a86f2230-7db0-458b-a137-6cf0ee1829e0	05e3a519-00e1-47a3-8c56-c3e6f5a06514	Marina Sea View	5	14.30	t	https://cf.bstatic.com/xdata/images/hotel/square500/770603608.jpg?k=ba2faeff1e2e6ce38614b5a8c747ef041000e1f1f844a4c5dce2c7a658898679&o=	2026-09-29 02:10:37.278613+00
6939aec9-9698-4967-af77-493bd62c87de	05e3a519-00e1-47a3-8c56-c3e6f5a06514	Fortaleza Sea View Apartment	4	12.90	t	https://cf.bstatic.com/xdata/images/hotel/square500/572875462.jpg?k=8413527afafea9bb1dc9cfe38c4b778a19c49a30dec8d86605dff0ab598a7853&o=	2026-09-29 02:10:37.278613+00
3a34d79b-6af7-42b5-bb48-84ab6dc82d4d	909dfe29-dd7d-41ba-a580-545d1443b2b6	Suitehuts @ Silverstone	4	3.20	t	https://cf.bstatic.com/xdata/images/hotel/square500/690796118.jpg?k=1143c3186198887ea8a6331ee3f766a3435c0069b271d99f88b2271efb11c15c&o=	2026-09-29 02:11:06.47381+00
e485715d-795e-407a-8a88-83bc1ba098e5	909dfe29-dd7d-41ba-a580-545d1443b2b6	Silverstone Glamping and Pre-Pitched Camping with intentsGP	4	0.80	t	https://cf.bstatic.com/xdata/images/hotel/square500/856183106.jpg?k=1f2fad356285593a7af806e06fdd19f2b4b614db014f3d3eaad9540a2a1a8bfd&o=	2026-09-29 02:11:06.47381+00
60037839-14b5-4d8f-b0ae-ffd850f54f62	909dfe29-dd7d-41ba-a580-545d1443b2b6	Astwell Mill Luxury Shepherds Hut	5	0.80	t	https://cf.bstatic.com/xdata/images/hotel/square500/896075256.jpg?k=017132b15a90780ed27979a3dc46503fb6a606e7d75804566c444e04d6fbc08f&o=	2026-09-29 02:11:06.47381+00
899d1e2e-e7db-4339-ad00-e4bb46c70e30	909dfe29-dd7d-41ba-a580-545d1443b2b6	Astwell Mill Private B&B near Silverstone	5	2.90	t	https://cf.bstatic.com/xdata/images/hotel/square500/895438020.jpg?k=412bf70e2939a9ba0f4abf2372d0b1bfc308694c6d6c9d77c9e73a84199708c4&o=	2026-09-29 02:11:06.47381+00
74e79d04-ece7-4724-a436-f4219462ff59	909dfe29-dd7d-41ba-a580-545d1443b2b6	The Old Rectory	5	1.20	t	https://cf.bstatic.com/xdata/images/hotel/square500/679605275.jpg?k=d9310ba53a68fe0a5f25d5077e72fef43e706be2476a3ecffc6ddf188ab5136c&o=	2026-09-29 02:11:06.47381+00
8cdaf5b0-4772-4ac3-8e43-bd4a175dacd0	909dfe29-dd7d-41ba-a580-545d1443b2b6	Boho Bliss in Towcester	5	2.80	t	https://cf.bstatic.com/xdata/images/hotel/square500/677055067.jpg?k=f38b5c18a650ae1061b3f1fe19faad863a76aafe558a354c54e21c40b8150db6&o=	2026-09-29 02:11:06.47381+00
18195428-c7d5-4bab-b944-838717930dd9	909dfe29-dd7d-41ba-a580-545d1443b2b6	Belvilla at Brackley, near Silverstone Circuit	3	2.80	f	https://cf.bstatic.com/xdata/images/hotel/square500/893161520.jpg?k=3a013fff08e79cfb73d18bbadeb336c3069aa660b4574988a31bb37329eb05c8&o=	2026-09-29 02:11:06.47381+00
bf1bec9a-38d0-4e88-9652-f119f1d455a0	909dfe29-dd7d-41ba-a580-545d1443b2b6	Cottage on the Green	5	1.60	t	https://cf.bstatic.com/xdata/images/hotel/square500/903190987.jpg?k=3ad75eb5d30211156f3049fd0b5a976fa47bc09524588453edf3aa1d8afa97fd&o=	2026-09-29 02:11:06.47381+00
6fc1b1e5-93fb-46d0-b61f-d93894f5ed0d	909dfe29-dd7d-41ba-a580-545d1443b2b6	Hilton Northampton Hotel	4	0.80	t	https://cf.bstatic.com/xdata/images/hotel/square500/832770365.jpg?k=7ff28b198e7755cf63592d80b62e92e068e9ac83547061377e35c83d3c46c5a7&o=	2026-09-29 02:11:06.47381+00
cacd8fef-af50-45d3-b2fe-6b89dcdfca8a	909dfe29-dd7d-41ba-a580-545d1443b2b6	Stylish Countryside Loft near Silverstone-Bicester	3	0.80	f	https://cf.bstatic.com/xdata/images/hotel/square500/882390565.jpg?k=2c215a790eddf539b1b0ba090585eec3bdd720c75759641c99494a3d7980d549&o=	2026-09-29 02:11:06.47381+00
ec8c027e-684c-45d0-a6fd-48827dd7bd9e	909dfe29-dd7d-41ba-a580-545d1443b2b6	Kestral Cottage	3	0.80	f	https://cf.bstatic.com/xdata/images/hotel/square500/922901630.jpg?k=f09ee36d2de01a2b6297f4c93696c113f58b65104d4fdb92f40778d1f741343e&o=	2026-09-29 02:11:06.47381+00
8ffbb9f1-1768-4453-a90f-cf3dfd14632d	909dfe29-dd7d-41ba-a580-545d1443b2b6	Crossroads by Chef & Brewer Collection	3	0.80	f	https://cf.bstatic.com/xdata/images/hotel/square500/585366909.jpg?k=04eb0d259eba6f291aaedca02bf242bf4cb7d05fb1f5b9c23b8035da95e53ff6&o=	2026-09-29 02:11:06.47381+00
3c925b74-31b9-4469-b44f-814044db2b17	909dfe29-dd7d-41ba-a580-545d1443b2b6	Your Apartment I Milton Keynes	4	1.00	t	https://cf.bstatic.com/xdata/images/hotel/square500/405392491.jpg?k=a30c8a8b8ec3a69bd91d86bbf69423c1cd045fd28be488e0d8f54c672f8a98e7&o=	2026-09-29 02:11:06.47381+00
5f5687b2-4c65-4ca0-b6f1-eb42865bdbd3	909dfe29-dd7d-41ba-a580-545d1443b2b6	Cosy House- Sleeps 7 Centrally Located Free Parking, Fast WIFI Smart Tv with Sky and Netflix Business Travellers Relocators Leisure Welcome	4	0.90	t	https://cf.bstatic.com/xdata/images/hotel/square500/639994305.jpg?k=9e19856029f9dd92440966d22caf402e871add8c3bac380744b30680304a6efd&o=	2026-09-29 02:11:06.47381+00
cf1c91cb-c062-4e5b-8bc7-e7579933bb6e	909dfe29-dd7d-41ba-a580-545d1443b2b6	Spacious 3 Bed House in Northampton - Sleeps 6 - Driveway Parking - Fast WiFi	4	0.80	t	https://cf.bstatic.com/xdata/images/hotel/square500/896579845.jpg?k=b731a9251fa160c11adafd205dec40764439c2afd31dd4e6aaed2d233cc66caa&o=	2026-09-29 02:11:06.47381+00
454b527c-ec68-4bc2-81ec-7e345d47f072	909dfe29-dd7d-41ba-a580-545d1443b2b6	The Grafton Rooms	3	0.80	f	https://cf.bstatic.com/xdata/images/hotel/square500/40764890.jpg?k=816da416ea5f7ae1781f966097891287a4da52637233569950e5a1b823e2a0ad&o=	2026-09-29 02:11:06.47381+00
9b6687fe-9bfd-4103-af9b-a2aa474e41a8	909dfe29-dd7d-41ba-a580-545d1443b2b6	Brewers Bolt Cozy Unique Shepherds Hut - Hot Tub!	4	2.80	t	https://cf.bstatic.com/xdata/images/hotel/square500/556610867.jpg?k=18347dbd8359924246b427696c03d250f932e4c074dfb63b4a36d198ac18cca5&o=	2026-09-29 02:11:06.47381+00
77edc8ae-2fed-439d-b3ab-25f5305174b9	909dfe29-dd7d-41ba-a580-545d1443b2b6	Hub Retreat	4	2.40	t	https://cf.bstatic.com/xdata/images/hotel/square500/804353466.jpg?k=13816fbbd6ed67cf497fc6b7586693445e2ca3e95d3698bee2184fae1fc72751&o=	2026-09-29 02:11:06.47381+00
5b774c2c-cc54-4083-9359-8b934fbd6b39	909dfe29-dd7d-41ba-a580-545d1443b2b6	Sleek Modern City Apartment	4	3.80	t	https://cf.bstatic.com/xdata/images/hotel/square500/602767991.jpg?k=954ec47fb00fae6271a709a3acade24f2db4d0990b6e71971be116487d23b8e5&o=	2026-09-29 02:11:06.47481+00
e1fd4f6d-e8fa-43f5-bf00-b9b1fe73e1b9	909dfe29-dd7d-41ba-a580-545d1443b2b6	Everdon Hill House - B&B	5	1.50	t	https://cf.bstatic.com/xdata/images/hotel/square500/647970950.jpg?k=9806e65b6beb6ade0ae3d9fd1d3d37cd26225aca5972eb9cfe4a0024a580e326&o=	2026-09-29 02:11:06.47481+00
bde4debf-6e09-4c1e-8003-00f0964e852c	4feae55b-e6e4-4d97-b62c-bc55a501af51	Le crashe du Leclerc Monaco	4	2.50	t	https://cf.bstatic.com/xdata/images/hotel/square500/261526132.jpg?k=97383dcf48a589a01e9723e2967b5201ed72b5850b9e980bce03af3bae5a21c8&o=	2026-09-29 02:10:08.408592+00
\.


--
-- Data for Name: habitaciones_hotel; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.habitaciones_hotel (id_habitacion, id_hotel, tipo, precio_por_noche_usd, stock_disponible, created_at) FROM stdin;
9192f94e-6dc4-4faa-ab0f-ef4c2eb7fec0	f5b49a8e-ea69-48f2-b044-762eb74ff64e	Single	335.72	11	2026-09-29 02:03:04.075901+00
5dd7ad95-ef12-4f04-b96a-574e3a2ee9ba	f5b49a8e-ea69-48f2-b044-762eb74ff64e	Doble	453.22	4	2026-09-29 02:03:04.075901+00
823834c9-1c60-4cbd-b898-94331d976313	f5b49a8e-ea69-48f2-b044-762eb74ff64e	Suite	604.30	2	2026-09-29 02:03:04.075901+00
ce7f5d35-9217-40a1-85e4-a68505208f5a	ba096554-a5c2-4702-9bc4-b0f9418f6571	Single	335.31	13	2026-09-29 02:03:04.075901+00
9e1d930d-6b7d-4bd8-a961-b2c9295d24cf	ba096554-a5c2-4702-9bc4-b0f9418f6571	Doble	452.67	6	2026-09-29 02:03:04.075901+00
8d1221a4-8e79-4628-b50d-28bad834b3a2	ba096554-a5c2-4702-9bc4-b0f9418f6571	Suite	603.56	1	2026-09-29 02:03:04.075901+00
2fd89ffc-5809-46e7-af0a-739093a393d8	a468a251-c83f-4522-ab5e-34904109c003	Single	492.59	10	2026-09-29 02:03:04.075901+00
97190bd7-7bdc-4b37-9221-52d0d19eb6a6	a468a251-c83f-4522-ab5e-34904109c003	Doble	665.00	5	2026-09-29 02:03:04.075901+00
80c974a4-17e6-40fe-9754-67ae052a4dd1	a468a251-c83f-4522-ab5e-34904109c003	Suite	886.66	3	2026-09-29 02:03:04.075901+00
3882acd5-6bdc-491c-9d2f-5dc9644a377f	62d68a70-9c29-42f3-bb27-3e7177ca4c54	Single	230.26	14	2026-09-29 02:03:04.075901+00
0e236dfd-fec7-414e-b996-8b772a894744	62d68a70-9c29-42f3-bb27-3e7177ca4c54	Doble	310.85	5	2026-09-29 02:03:04.075901+00
b7798168-f57b-4556-acea-219a52745510	62d68a70-9c29-42f3-bb27-3e7177ca4c54	Suite	414.47	3	2026-09-29 02:03:04.075901+00
e8ad6ef0-acfd-42d7-b681-ef249c900ac1	40674b2d-904f-4a0c-9cb3-14886377a794	Single	641.63	8	2026-09-29 02:03:32.216547+00
7f54898f-2e38-4c95-94f9-365747d58f94	40674b2d-904f-4a0c-9cb3-14886377a794	Doble	866.20	3	2026-09-29 02:03:32.216547+00
d52f9930-0fb0-4575-b8e3-9741ec663799	40674b2d-904f-4a0c-9cb3-14886377a794	Suite	1154.93	1	2026-09-29 02:03:32.216547+00
2698d213-e481-4a8c-86ba-e738353925b2	2532b5d6-fd27-41bc-80db-49e519b13982	Single	572.73	12	2026-09-29 02:03:32.216547+00
2451af8f-8098-4c4e-ae96-c9b1608d909e	2532b5d6-fd27-41bc-80db-49e519b13982	Doble	773.19	3	2026-09-29 02:03:32.216547+00
7ae14cb7-d37d-4a3b-95a8-47ad268e5070	2532b5d6-fd27-41bc-80db-49e519b13982	Suite	1030.91	1	2026-09-29 02:03:32.216547+00
f3f39fc1-2b6d-4ac7-96d0-3acdf57b3409	70eafcbd-5a51-4f22-9440-39e6c626db91	Single	743.21	8	2026-09-29 02:03:32.216547+00
9e9f3f39-9623-426c-b04c-d45da75caac9	70eafcbd-5a51-4f22-9440-39e6c626db91	Doble	1003.33	3	2026-09-29 02:03:32.216547+00
26e2fd40-ff9e-4b3e-923b-16486506d1c2	70eafcbd-5a51-4f22-9440-39e6c626db91	Suite	1337.78	1	2026-09-29 02:03:32.216547+00
221b1daa-e02f-49d3-81aa-36313e591ce9	eafb17e8-0c9c-4938-8ef1-f16e6148e5ce	Single	533.88	9	2026-09-29 02:03:32.216547+00
ab093e52-2bd9-4946-b733-75465f4ff499	eafb17e8-0c9c-4938-8ef1-f16e6148e5ce	Doble	720.74	8	2026-09-29 02:03:32.216547+00
5158af13-1ef6-43ca-8a9f-7b2ac6fb3ec1	eafb17e8-0c9c-4938-8ef1-f16e6148e5ce	Suite	960.98	3	2026-09-29 02:03:32.216547+00
ff20be5f-0f59-4548-9789-17a42911f726	f3f8d722-5362-4b80-a1f6-3ba46f823cfd	Single	355.69	8	2026-09-29 02:03:32.216547+00
8b16ba96-e951-42a3-9bb5-ae54383401d5	f3f8d722-5362-4b80-a1f6-3ba46f823cfd	Doble	480.18	5	2026-09-29 02:03:32.216547+00
204b08b8-79ce-491d-826b-d2d6a6ce1d94	f3f8d722-5362-4b80-a1f6-3ba46f823cfd	Suite	640.24	3	2026-09-29 02:03:32.216547+00
24642967-a3d3-4d40-99d3-9f39b37527ef	a35710cc-afef-4eb0-a408-36f2edee39dc	Single	477.29	12	2026-09-29 02:03:32.216547+00
f58a7c51-9b63-45d9-8a38-b29d544eb926	a35710cc-afef-4eb0-a408-36f2edee39dc	Doble	644.34	5	2026-09-29 02:03:32.216547+00
4abe0294-c777-4c31-9a50-abf08135b82b	a35710cc-afef-4eb0-a408-36f2edee39dc	Suite	859.12	3	2026-09-29 02:03:32.216547+00
1f97695d-c5b4-471e-933a-d652682d695d	3c8f662f-2811-4991-9cef-55d8c0ec7928	Single	375.01	15	2026-09-29 02:03:32.216547+00
0a616ac1-f183-4623-b2c3-7b0cb6c489ee	3c8f662f-2811-4991-9cef-55d8c0ec7928	Doble	506.26	6	2026-09-29 02:03:32.216547+00
5bc9eed4-ed89-4459-873e-8257ec59fbb6	3c8f662f-2811-4991-9cef-55d8c0ec7928	Suite	675.02	1	2026-09-29 02:03:32.216547+00
97721c94-5ec6-43f8-a646-1c99d9e77e05	92acf17e-b401-4af5-badd-62c37b9b288c	Single	636.93	12	2026-09-29 02:03:32.216547+00
56749f0f-7ebf-4e48-a1d2-b63f083cecaf	92acf17e-b401-4af5-badd-62c37b9b288c	Doble	859.86	3	2026-09-29 02:03:32.216547+00
058554e9-9e46-4183-9eb7-885793b62774	16c8f035-58ed-4c20-b84e-13765aaa51ab	Single	561.52	9	2026-09-29 02:03:32.216547+00
3a2c3362-8c9c-45e1-9e56-ea8fa15ea809	16c8f035-58ed-4c20-b84e-13765aaa51ab	Doble	758.05	6	2026-09-29 02:03:32.216547+00
36050023-f04c-4430-8c6b-8ec0dd507836	16c8f035-58ed-4c20-b84e-13765aaa51ab	Suite	1010.74	1	2026-09-29 02:03:32.216547+00
1d8815cd-c80d-4ec7-bbab-b036ff3b0cef	d6d4bf35-d4f0-46e7-b37c-de8a30cfb80a	Single	532.21	15	2026-09-29 02:03:32.216547+00
303b9b8e-a494-493f-a7df-78d730065918	d6d4bf35-d4f0-46e7-b37c-de8a30cfb80a	Doble	718.48	6	2026-09-29 02:03:32.216547+00
aa35455a-85b9-4b35-96a4-080720ebf38f	ee898721-a242-413d-8e80-fc99a5a86d7b	Single	549.06	13	2026-09-29 02:03:32.216547+00
b1b4b8e8-e777-4a6f-b05f-1b4b85ba094d	ee898721-a242-413d-8e80-fc99a5a86d7b	Doble	741.23	8	2026-09-29 02:03:32.216547+00
ebf43670-15f8-49de-bd4b-dbaef48c44c8	bd9ba911-4912-4c12-9b1a-b31df0043684	Single	838.30	8	2026-09-29 02:03:32.216547+00
310ba9d3-7903-4318-b7c9-abb9cc6f8cc1	bd9ba911-4912-4c12-9b1a-b31df0043684	Doble	1131.71	5	2026-09-29 02:03:32.216547+00
428adcac-4859-41a1-9ef8-3dca056d1590	af96a565-6d0f-4f52-a6b6-80822d7e8b03	Single	512.29	12	2026-09-29 02:03:32.216547+00
0b335ec1-1361-466b-9ee5-b79147700d04	af96a565-6d0f-4f52-a6b6-80822d7e8b03	Doble	691.59	3	2026-09-29 02:03:32.216547+00
ab3730c6-1835-4781-ab34-1148efaca83d	ae668319-6201-4aca-b1c1-028c85d97002	Single	416.38	9	2026-09-29 02:03:32.216547+00
f223ed9a-de16-44e8-a983-f3ae45855816	ae668319-6201-4aca-b1c1-028c85d97002	Doble	562.11	6	2026-09-29 02:03:32.216547+00
90a674c4-de1f-4a6f-ba2f-2bc385998831	38cd94f7-b212-409c-918f-c895b4d00354	Single	416.38	12	2026-09-29 02:03:32.216547+00
160db3c3-c829-4e90-9ad3-436f610905d7	38cd94f7-b212-409c-918f-c895b4d00354	Doble	562.11	7	2026-09-29 02:03:32.216547+00
67170765-294e-4833-a203-7c6f9227df99	31da9b5f-4f9e-4702-883e-caf24c3cf117	Single	495.39	15	2026-09-29 02:03:32.217545+00
f2160f35-3d89-4ae3-997a-baf520fda0b1	31da9b5f-4f9e-4702-883e-caf24c3cf117	Doble	668.78	4	2026-09-29 02:03:32.217545+00
fc2e3067-6e97-4a6b-a672-7c2ec545598f	85d57c30-7098-4567-9a46-e062bed5787f	Single	416.38	15	2026-09-29 02:03:32.217545+00
bfb3ef7b-cb06-4deb-8404-46b65e1317f7	85d57c30-7098-4567-9a46-e062bed5787f	Doble	562.11	6	2026-09-29 02:03:32.217545+00
a0534395-fe0a-47dd-b3ff-82c0be5763bf	134b711e-576f-4dca-8a16-0cc56f5349e4	Single	416.38	8	2026-09-29 02:03:32.217545+00
945a87ec-356e-4143-b5d3-5ac47268f90d	134b711e-576f-4dca-8a16-0cc56f5349e4	Doble	562.11	5	2026-09-29 02:03:32.217545+00
7cbbac2f-b73d-484f-936e-d8ee173e9849	ba969c72-2dd5-47c0-af6d-a646ca71ccf2	Single	416.38	15	2026-09-29 02:03:32.217545+00
1af4393d-d8ee-4351-8b69-366201f8df9f	ba969c72-2dd5-47c0-af6d-a646ca71ccf2	Doble	562.11	4	2026-09-29 02:03:32.217545+00
58e93ec3-6035-4e84-8721-1eb73980b919	871dbcc5-c7e1-44e9-bdd6-627a8f7c9cf0	Single	1299.13	14	2026-09-29 02:03:32.217545+00
a08b947e-deb7-40ea-8d2c-9995d4656578	871dbcc5-c7e1-44e9-bdd6-627a8f7c9cf0	Doble	1753.83	7	2026-09-29 02:03:32.217545+00
833f34e9-49fb-4afb-a8bd-58ee934fefa3	65937d31-6caa-4a37-ad33-94310cb3c2a8	Single	775.66	11	2026-09-29 02:04:00.210126+00
3d6f19d6-6113-4241-a51c-a629ecee72ec	65937d31-6caa-4a37-ad33-94310cb3c2a8	Doble	1047.14	8	2026-09-29 02:04:00.210126+00
0168fb9f-ccb6-4a6e-a5c9-0da7749c3ac0	8e72166c-11a7-4da4-ac1a-28d39adce998	Single	799.66	9	2026-09-29 02:04:00.210126+00
ec89329a-4695-46af-ad4a-093d0169cacc	8e72166c-11a7-4da4-ac1a-28d39adce998	Doble	1079.54	8	2026-09-29 02:04:00.210126+00
e22fbc84-5c91-47f5-914f-f532cc9272ae	8e72166c-11a7-4da4-ac1a-28d39adce998	Suite	1439.39	3	2026-09-29 02:04:00.210126+00
6d0298d7-e75e-4b57-a8fa-08656bf4858d	f6be79da-5662-4475-89f8-e469ea1a963d	Single	628.33	8	2026-09-29 02:04:00.210126+00
cc7b205b-27f4-4100-9ff3-e65f9144dc43	f6be79da-5662-4475-89f8-e469ea1a963d	Doble	848.25	7	2026-09-29 02:04:00.210126+00
47974c3a-f065-4e6b-8549-cfb200e6a965	f6be79da-5662-4475-89f8-e469ea1a963d	Suite	1130.99	2	2026-09-29 02:04:00.210126+00
a6e31a5c-6b73-48c7-ae7c-0c8519528acf	848d9a5d-6e98-40df-90a0-8849414fadf2	Single	1566.36	10	2026-09-29 02:04:00.210126+00
48d0f544-73d4-442e-a5d5-eb3fc09c0e1b	848d9a5d-6e98-40df-90a0-8849414fadf2	Suite	2819.45	2	2026-09-29 02:04:00.210126+00
efe0addc-e801-4d2f-9f9f-c16cba472850	5e8e0393-be60-4528-9b78-b0d0d98a8ead	Single	697.13	9	2026-09-29 02:04:00.210126+00
176bb738-4935-4d09-8204-fbe93fc6beb2	5e8e0393-be60-4528-9b78-b0d0d98a8ead	Doble	941.13	4	2026-09-29 02:04:00.210126+00
b75be460-5de8-4d51-a32a-af488d3ffa1e	5e8e0393-be60-4528-9b78-b0d0d98a8ead	Suite	1254.83	2	2026-09-29 02:04:00.210126+00
2b5db683-141b-46aa-a48e-c5209e016ad1	48411365-d582-41f5-bcbf-a71c8846b5df	Single	737.38	15	2026-09-29 02:04:00.210126+00
48d24b56-481a-4702-a5e1-65a6c60757bb	48411365-d582-41f5-bcbf-a71c8846b5df	Doble	995.46	4	2026-09-29 02:04:00.210126+00
4987f63d-40a5-45ef-ad9a-71ad9ff47173	23f54b84-195b-4592-8835-91609773836e	Single	988.46	8	2026-09-29 02:04:00.210126+00
10e78a26-9dae-47d1-a96e-928a99bd78ce	23f54b84-195b-4592-8835-91609773836e	Doble	1334.42	7	2026-09-29 02:04:00.211126+00
e80f542c-b26e-425b-9cc9-d06e4a23c69c	23f54b84-195b-4592-8835-91609773836e	Suite	1779.23	2	2026-09-29 02:04:00.211126+00
1413a043-56f1-4a98-bd68-0ce116fbfa96	019d210b-3696-4b20-8f53-c431245877fd	Single	1263.50	15	2026-09-29 02:04:00.211126+00
83a31b1b-273f-412f-95fd-7dbbed0299b2	019d210b-3696-4b20-8f53-c431245877fd	Doble	1705.73	8	2026-09-29 02:04:00.211126+00
ed828b90-2a0a-409c-9a92-719473797562	05bd8e9e-dadd-473a-baa6-93444367559a	Single	384.57	9	2026-09-29 02:04:00.211126+00
e83eeef2-ad17-4e8c-ab4b-0c45269b4e72	05bd8e9e-dadd-473a-baa6-93444367559a	Doble	519.17	8	2026-09-29 02:04:00.211126+00
cbfa7426-8de6-41fd-b030-e5302195562f	43a46e25-c087-42ca-b5ec-83655c221d29	Single	438.87	9	2026-09-29 02:04:00.211126+00
cdc99cf3-1592-4c9c-8f7c-ff51c6bc4342	43a46e25-c087-42ca-b5ec-83655c221d29	Doble	592.47	8	2026-09-29 02:04:00.211126+00
19483b45-d8d9-4773-8344-70ef1b433686	970c9422-606a-4220-80af-7715a1030e7f	Single	616.49	14	2026-09-29 02:04:00.210126+00
8bc3f413-0a64-4913-b0b2-66453e8e5899	970c9422-606a-4220-80af-7715a1030e7f	Suite	1109.68	0	2026-09-29 02:04:00.210126+00
9b613c47-a586-4dac-98fb-2782ae789155	5ea20ea8-0bac-4608-90c7-a5743d0a8bf3	Single	637.85	9	2026-09-29 02:04:00.211126+00
d6e38fff-58a0-4288-83bd-100b68c079ab	5ea20ea8-0bac-4608-90c7-a5743d0a8bf3	Doble	861.10	8	2026-09-29 02:04:00.211126+00
6835b591-1799-4b2c-a418-1e6ba7114bc5	5ea20ea8-0bac-4608-90c7-a5743d0a8bf3	Suite	1148.13	3	2026-09-29 02:04:00.211126+00
d2e6c571-d311-453e-b869-108de6747b35	c4222f00-5dd9-4d9c-ad56-262e31cffb5f	Single	469.53	12	2026-09-29 02:04:00.211126+00
740f17e7-6fbe-497f-ba01-b4cc437c5c45	c4222f00-5dd9-4d9c-ad56-262e31cffb5f	Doble	633.87	3	2026-09-29 02:04:00.211126+00
ea16f6ab-8503-4796-a37e-61941a87cef7	c4222f00-5dd9-4d9c-ad56-262e31cffb5f	Suite	845.15	1	2026-09-29 02:04:00.211126+00
cb24f63c-5d0d-441b-8e1b-4fcc66547465	c97af7e7-6632-4e9a-8c65-15c02440d8b6	Single	424.59	12	2026-09-29 02:04:00.211126+00
253b7a8e-cd3e-4481-a1a3-50a4b5099e5a	c97af7e7-6632-4e9a-8c65-15c02440d8b6	Doble	573.20	3	2026-09-29 02:04:00.211126+00
19117a87-f661-49ca-84d8-5ce6bf916910	c3279017-5c3d-4dfb-b352-c637d43f4b16	Single	414.86	10	2026-09-29 02:04:00.211126+00
91b6aae4-dcbf-49d0-8874-657a7949ef5b	c3279017-5c3d-4dfb-b352-c637d43f4b16	Doble	560.06	5	2026-09-29 02:04:00.211126+00
1ea4049c-7f2f-4cac-9b3f-2343b98ba58e	72f04b0f-3855-4932-9cfb-54faeb3a0544	Single	604.89	9	2026-09-29 02:04:00.211126+00
70c84446-1951-4b05-be9b-376efc3c17f2	72f04b0f-3855-4932-9cfb-54faeb3a0544	Doble	816.60	8	2026-09-29 02:04:00.211126+00
752dece2-e5a1-40ea-bacb-403e2069555e	3e734932-f5e4-4f5c-a2d3-84bca27e73b2	Single	367.47	11	2026-09-29 02:04:00.211126+00
d4ae9160-105c-4a4b-af3b-a0d665a8cbf9	3e734932-f5e4-4f5c-a2d3-84bca27e73b2	Doble	496.08	8	2026-09-29 02:04:00.211126+00
f072ed4c-c538-447a-8c0d-873cde02d202	e78dfa85-df8a-4323-a2ff-20bfcf07a8e0	Single	725.43	15	2026-09-29 02:04:00.211126+00
e25048d3-97aa-40c3-b1bf-63c5f1278220	e78dfa85-df8a-4323-a2ff-20bfcf07a8e0	Doble	979.33	6	2026-09-29 02:04:00.211126+00
007f4281-3ff2-43aa-b96f-97c070242ea9	17214aa8-6489-4fb5-aadd-d9baab94221f	Single	687.00	15	2026-09-29 02:04:00.211126+00
8efee90d-ce3a-47c2-80da-da63423f2108	17214aa8-6489-4fb5-aadd-d9baab94221f	Doble	927.45	4	2026-09-29 02:04:00.211126+00
879632e1-dcee-4dc1-bb39-39f886dcfad4	17214aa8-6489-4fb5-aadd-d9baab94221f	Suite	1236.60	2	2026-09-29 02:04:00.211126+00
c25f2dc3-7b69-4979-83f3-6ee9e32d2660	49469d06-aa3e-4177-aff6-42f19a1c50fb	Single	1209.60	8	2026-09-29 02:04:00.211126+00
0d64296c-c860-4f51-b471-bdd781720ce5	49469d06-aa3e-4177-aff6-42f19a1c50fb	Doble	1632.96	3	2026-09-29 02:04:00.211126+00
7412f180-25b2-4b01-8dd0-01c1728f550a	65320c55-84e0-4807-8e2c-a5f9a3590f57	Single	633.35	8	2026-09-29 02:04:28.433639+00
7c0e0e7a-befa-4f61-8326-b9fd9007a663	65320c55-84e0-4807-8e2c-a5f9a3590f57	Doble	855.02	3	2026-09-29 02:04:28.433639+00
bcc06604-15e9-4653-9b70-2767085681ae	7fc93564-9495-4b8d-b868-bc8d80713d98	Single	2366.10	11	2026-09-29 02:04:28.433639+00
779f2c8b-6a79-4a70-9844-db868d9c833b	7fc93564-9495-4b8d-b868-bc8d80713d98	Doble	3194.24	4	2026-09-29 02:04:28.433639+00
4de1f920-f08b-4d0b-9674-5bb47225c844	8f44803a-3be9-4d49-83e3-f56fdb43b77c	Single	321.28	15	2026-09-29 02:02:45.73371+00
010e0d5b-0205-4ed1-89f6-86342b78d354	8f44803a-3be9-4d49-83e3-f56fdb43b77c	Doble	433.73	6	2026-09-29 02:02:45.73371+00
f78d7c95-c435-4e91-b05f-d1ed63295f28	ad6b305e-8f76-4f92-b8ba-6d96f552149e	Single	637.52	15	2026-09-29 02:02:45.73371+00
dbda6666-8b96-4c26-b613-2e759b6d4faa	ad6b305e-8f76-4f92-b8ba-6d96f552149e	Doble	860.65	6	2026-09-29 02:02:45.73371+00
2d7bf57e-4238-48f8-a0e1-c40f7f56ffb9	ad6b305e-8f76-4f92-b8ba-6d96f552149e	Suite	1147.54	1	2026-09-29 02:02:45.73371+00
82648e9c-5033-437b-beb9-3c0eea1684cf	d263b40b-25d1-4a3c-96ac-9f4856de2fb5	Single	363.65	8	2026-09-29 02:02:45.73371+00
01ec69bf-f5f0-4430-9df4-964d7a0fa9f7	d263b40b-25d1-4a3c-96ac-9f4856de2fb5	Doble	490.93	5	2026-09-29 02:02:45.73371+00
93a0c0ec-f964-4a60-ad56-2da367cd8386	a91da52f-1c35-4d60-b9a6-17804ddaf695	Single	447.64	10	2026-09-29 02:02:45.73371+00
2653d2cc-d650-4a99-a3ac-5103211ae3ee	a91da52f-1c35-4d60-b9a6-17804ddaf695	Doble	604.31	7	2026-09-29 02:02:45.73371+00
129b9428-912b-4c10-870c-33e12bbd8799	4e9f6641-969a-4601-84ce-05815c17a71f	Single	463.65	13	2026-09-29 02:02:45.73371+00
9690d5b8-1307-41ec-b1df-a3ef51b25b98	4e9f6641-969a-4601-84ce-05815c17a71f	Doble	625.93	4	2026-09-29 02:02:45.73371+00
c2d0ea5c-ffbf-45a2-be44-a567de729b41	4e9f6641-969a-4601-84ce-05815c17a71f	Suite	834.57	2	2026-09-29 02:02:45.73371+00
a9257812-6087-4e8e-b886-e01c91b0887a	204b0b0c-2207-4c41-96d8-e8a379b1a6c5	Single	674.85	15	2026-09-29 02:02:45.73371+00
9e527347-28dd-4294-bffa-576aebbd5aa6	204b0b0c-2207-4c41-96d8-e8a379b1a6c5	Doble	911.05	4	2026-09-29 02:02:45.73371+00
bbd3bb4c-71aa-4957-aa35-e90f6e0b5ade	204b0b0c-2207-4c41-96d8-e8a379b1a6c5	Suite	1214.73	2	2026-09-29 02:02:45.73371+00
524b8d7c-57b5-4e9a-9f56-5e6183e7ddac	92ec4af9-2024-42e4-ad81-e9a9f9991f2b	Single	1801.92	8	2026-09-29 02:02:45.73371+00
ab7b9379-e0dd-48eb-8381-06715669ac80	92ec4af9-2024-42e4-ad81-e9a9f9991f2b	Doble	2432.59	3	2026-09-29 02:02:45.73371+00
34f5bbe0-f2d2-488c-bfb7-1a3eab92b717	c7e667f6-594e-4053-9c44-cd10493dd952	Single	414.22	14	2026-09-29 02:02:45.734712+00
6c89efcc-d9f2-4da3-a5f2-4d843b939503	c7e667f6-594e-4053-9c44-cd10493dd952	Doble	559.20	5	2026-09-29 02:02:45.734712+00
d979ef43-8466-4f1d-878f-d02b57b21ab9	7ee294e6-c1bd-46a3-a008-b3f65c4d56d1	Single	385.52	10	2026-09-29 02:02:45.734712+00
2cf2b693-5038-4337-9eac-33370899a06f	7ee294e6-c1bd-46a3-a008-b3f65c4d56d1	Doble	520.45	5	2026-09-29 02:02:45.734712+00
4df736f3-c6ea-4f77-91c2-ee8b48732f01	32827f6e-ca8c-487a-a149-8a8d45b91106	Single	260.28	12	2026-09-29 02:02:45.734712+00
2c94d4ff-1015-4b35-b37a-52a7cd224c1f	32827f6e-ca8c-487a-a149-8a8d45b91106	Doble	351.38	7	2026-09-29 02:02:45.734712+00
e1c38f17-3bd1-4dba-8ae4-3863d253e274	e866632e-e3bf-48f5-b5a6-99063a569a3b	Single	386.19	12	2026-09-29 02:02:45.734712+00
47a236ec-d2cf-4a46-9e54-395813a59e10	e866632e-e3bf-48f5-b5a6-99063a569a3b	Doble	521.36	5	2026-09-29 02:02:45.734712+00
14d22e8a-4f54-4dd9-bb4d-744553b31e1a	e866632e-e3bf-48f5-b5a6-99063a569a3b	Suite	695.14	3	2026-09-29 02:02:45.734712+00
2a7e2fb7-bfbd-4b88-94da-2f6dd8e88e3a	95a9d72f-e942-4906-9d25-2c607adf3919	Single	306.83	10	2026-09-29 02:02:45.734712+00
98eda22b-5268-4d4d-b9ff-83fad25f025d	95a9d72f-e942-4906-9d25-2c607adf3919	Doble	414.22	5	2026-09-29 02:02:45.734712+00
ff47e719-5a52-40ab-9c81-b34639a7196e	6ba29dc1-e55a-4989-bc0f-036e7246c0ba	Single	53.95	13	2026-09-29 02:03:04.075901+00
60e15d56-218a-4054-8606-af99b28169ab	6ba29dc1-e55a-4989-bc0f-036e7246c0ba	Doble	72.83	6	2026-09-29 02:03:04.075901+00
719c5507-4720-4776-8686-2ce64cfd520e	3a684a93-2224-4876-a06a-5b28f38f551b	Single	122.47	10	2026-09-29 02:03:04.075901+00
07948afa-2b7c-49bf-9743-38c7f8d1dcac	3a684a93-2224-4876-a06a-5b28f38f551b	Doble	165.33	3	2026-09-29 02:03:04.075901+00
30a243e3-15bb-4121-aad3-d7b957a0c1cc	ce4a5471-cd50-4685-b122-441d0a39d05b	Suite	336.47	3	2026-09-29 02:03:04.075901+00
9f6153d6-8bdf-49ad-acc1-e7ad78f51a34	93aa02d9-3c14-4b94-9f1e-bbdd787506ba	Single	124.44	10	2026-09-29 02:03:04.075901+00
b04d0ab9-4397-4a25-a592-0d9e4ac61e5d	93aa02d9-3c14-4b94-9f1e-bbdd787506ba	Doble	167.99	3	2026-09-29 02:03:04.075901+00
1dfcc26a-0e54-40b5-8ea6-6a83651ed996	ac7009a1-e955-43f9-a195-dc45dca4124a	Single	246.55	11	2026-09-29 02:03:04.075901+00
9c2d0b62-bb7c-40c6-98a4-290b51263f3c	ac7009a1-e955-43f9-a195-dc45dca4124a	Doble	332.84	6	2026-09-29 02:03:04.075901+00
038f71f1-58b9-4762-8a78-91e9095f9515	ac7009a1-e955-43f9-a195-dc45dca4124a	Suite	443.79	1	2026-09-29 02:03:04.075901+00
4ab98f2e-66f9-4d4d-8920-ef885e7bedbf	c7c87aa6-cab0-480b-a6a1-c065434707b1	Single	161.14	10	2026-09-29 02:03:04.075901+00
da8cc84f-e348-4f64-b286-ec2fcbe00763	c7c87aa6-cab0-480b-a6a1-c065434707b1	Doble	217.54	7	2026-09-29 02:03:04.075901+00
bdbcf89b-3b15-4688-a605-be42884f3ba6	0e956598-7c40-46c9-9fce-cf349e9cd6eb	Suite	250.51	2	2026-09-29 02:03:04.075901+00
b1620672-4d2b-4759-8c48-1ab65b8904f3	88c6ffda-5bd8-43bb-ada4-4cdd8eac8e61	Single	174.18	10	2026-09-29 02:03:04.075901+00
ffc382f4-f917-4177-b0fe-a07131d2b8ea	88c6ffda-5bd8-43bb-ada4-4cdd8eac8e61	Doble	235.14	3	2026-09-29 02:03:04.075901+00
27191b82-6029-4741-91c7-78d4f144aad4	88c6ffda-5bd8-43bb-ada4-4cdd8eac8e61	Suite	313.52	1	2026-09-29 02:03:04.075901+00
d62662e2-24ab-4b5a-b562-043f72626cfc	987eff4c-8113-4e2d-b0c2-d13b2c59a9a8	Single	161.14	10	2026-09-29 02:03:04.075901+00
af81e030-1c1b-4f64-b584-01a17612c639	987eff4c-8113-4e2d-b0c2-d13b2c59a9a8	Doble	217.54	7	2026-09-29 02:03:04.075901+00
0c14f24a-cab8-4335-b8d6-e8fd04db3aaf	987eff4c-8113-4e2d-b0c2-d13b2c59a9a8	Suite	290.05	2	2026-09-29 02:03:04.075901+00
dc20b7ca-34c2-430b-a129-4957924a60a5	d88a7570-34a9-440a-8222-eec1c5408183	Single	225.54	14	2026-09-29 02:03:04.075901+00
7657291c-c5ec-4cef-98ed-05a3a29ec675	d88a7570-34a9-440a-8222-eec1c5408183	Doble	304.48	3	2026-09-29 02:03:04.075901+00
c42f2cf1-ffa6-47d4-bbc0-ae1b5f72959d	d88a7570-34a9-440a-8222-eec1c5408183	Suite	405.97	1	2026-09-29 02:03:04.075901+00
47643b15-08ef-4909-9015-07456fdc2e7c	a094db7f-aa76-4ec0-9145-afb330eacc23	Single	206.16	8	2026-09-29 02:03:04.075901+00
de53d7c6-e766-4dd6-8300-61446d3d3589	a094db7f-aa76-4ec0-9145-afb330eacc23	Doble	278.32	7	2026-09-29 02:03:04.075901+00
847901c4-3d81-415f-94e0-97e048cb8bef	a094db7f-aa76-4ec0-9145-afb330eacc23	Suite	371.09	2	2026-09-29 02:03:04.075901+00
a684acbc-0f3d-478c-a860-b8285fcd6caf	0e956598-7c40-46c9-9fce-cf349e9cd6eb	Single	130.81	15	2026-09-29 02:03:04.075901+00
55643929-1bce-4412-8fce-b763066461b0	0e956598-7c40-46c9-9fce-cf349e9cd6eb	Doble	176.59	4	2026-09-29 02:03:04.075901+00
33a600d2-649d-4a7e-990e-4bccce075e7a	0d3824a6-f991-48fd-81ab-c46f3631194d	Single	90.32	9	2026-09-29 02:03:04.075901+00
237a3335-644f-43d0-8e13-79cd97457a98	0d3824a6-f991-48fd-81ab-c46f3631194d	Doble	121.93	8	2026-09-29 02:03:04.075901+00
e689101d-d664-40d0-b8b6-0059c8c81fb4	ce4a5471-cd50-4685-b122-441d0a39d05b	Single	206.27	8	2026-09-29 02:03:04.075901+00
9f99c730-f80b-4bb5-8759-9d6cf3419245	ce4a5471-cd50-4685-b122-441d0a39d05b	Doble	278.46	5	2026-09-29 02:03:04.075901+00
2d849503-937c-4afc-838c-44933c0b7d1d	40c2c96a-c21e-48d6-a2dc-ec6fda6b77bf	Single	114.12	13	2026-09-29 02:03:04.075901+00
ccd327da-a624-4db1-9d43-0c83c987326a	40c2c96a-c21e-48d6-a2dc-ec6fda6b77bf	Doble	154.06	4	2026-09-29 02:03:04.075901+00
b44a8113-3f3b-4cc9-87bf-05cfd4ba0b8a	4d5ff7cc-e7d1-4eba-99d0-d1b93f2b873a	Single	421.28	9	2026-09-29 02:03:04.075901+00
5fccad97-4e20-4a34-b69a-9adc71269420	4d5ff7cc-e7d1-4eba-99d0-d1b93f2b873a	Doble	568.73	4	2026-09-29 02:03:04.075901+00
d0cd739d-1ba2-4299-a536-5a0661a4c739	7fc93564-9495-4b8d-b868-bc8d80713d98	Suite	4258.98	2	2026-09-29 02:04:28.433639+00
01ad63ff-9dbb-4363-bad9-7c761116ec0f	2437990d-cd6d-4a21-9812-d8d7f21dc2f0	Single	578.26	11	2026-09-29 02:04:28.433639+00
54afd398-ac90-4258-a5d4-1bbd8ba13c7f	2437990d-cd6d-4a21-9812-d8d7f21dc2f0	Doble	780.65	4	2026-09-29 02:04:28.433639+00
ecf821e5-e012-493f-b3ae-d8f06f710df6	b3164b8b-181e-42ab-9c2e-4ab56d2639fe	Single	324.84	11	2026-09-29 02:04:28.433639+00
c899c140-3c26-4420-a96f-7d4567d7ee04	b3164b8b-181e-42ab-9c2e-4ab56d2639fe	Doble	438.53	6	2026-09-29 02:04:28.433639+00
98837314-90e7-4253-b7b4-c1e78705c628	b3164b8b-181e-42ab-9c2e-4ab56d2639fe	Suite	584.71	1	2026-09-29 02:04:28.433639+00
adc3667c-00c3-425c-807a-2055a5c65b63	02bb2606-0127-4a1c-b0d6-77e00d8b896d	Single	281.10	12	2026-09-29 02:04:28.433639+00
a33796c6-29e3-427e-8f28-347f95ecf10d	02bb2606-0127-4a1c-b0d6-77e00d8b896d	Doble	379.49	3	2026-09-29 02:04:28.433639+00
1790849e-a78b-4061-88c3-e68ffc0b9e6e	85273c8a-daa4-4148-9329-1d63c0383347	Single	492.86	13	2026-09-29 02:04:28.433639+00
24e47e2e-3187-4a4d-bed9-26832748cea1	85273c8a-daa4-4148-9329-1d63c0383347	Doble	665.36	8	2026-09-29 02:04:28.433639+00
831bf1c0-40a9-4f85-aa0b-a394d08fb833	a9f9bb9e-d16d-400a-a2df-875634e12c54	Single	2988.59	11	2026-09-29 02:04:28.433639+00
fcdbe9da-a0d6-4819-bb0a-c6ef08ea85a5	a9f9bb9e-d16d-400a-a2df-875634e12c54	Doble	4034.60	4	2026-09-29 02:04:28.433639+00
d7b8c02c-db7c-402d-b629-fff12d04149b	a9f9bb9e-d16d-400a-a2df-875634e12c54	Suite	5379.46	2	2026-09-29 02:04:28.433639+00
8c82286b-0595-49e6-94d2-dfda687495d5	793d0cec-9257-4dab-b1c9-8573d896f0d3	Single	999.24	8	2026-09-29 02:04:28.433639+00
f8799bc8-066f-4ca3-8ac3-e3a22055ca9e	793d0cec-9257-4dab-b1c9-8573d896f0d3	Doble	1348.97	7	2026-09-29 02:04:28.433639+00
9f12df01-9218-459a-a00b-95f1367214ae	793d0cec-9257-4dab-b1c9-8573d896f0d3	Suite	1798.63	2	2026-09-29 02:04:28.433639+00
ba68f323-6a34-4189-8727-8cfab498f7ce	9a22fbdb-3ddf-4796-9063-b6789da4524e	Doble	1374.72	8	2026-09-29 02:04:28.433639+00
3df093d7-fb14-4565-8e21-d1acbf2bd2ac	9a22fbdb-3ddf-4796-9063-b6789da4524e	Suite	1832.96	3	2026-09-29 02:04:28.433639+00
1d755431-eaa8-4fe3-b693-38a224035c6e	a542b2fd-685a-49d0-93ad-ac38a3598d9e	Single	560.32	11	2026-09-29 02:04:28.433639+00
8690d9ae-bae7-43d6-9fe9-2d6623fa8042	a542b2fd-685a-49d0-93ad-ac38a3598d9e	Doble	756.43	4	2026-09-29 02:04:28.433639+00
cd8569c7-e462-4f7d-b7f3-975c9a111b6b	b4a97da4-acd4-4216-ad11-9c6acf128766	Single	3002.85	12	2026-09-29 02:04:28.433639+00
e1a19642-128b-44d1-b5f2-4e7701f7a2d1	b4a97da4-acd4-4216-ad11-9c6acf128766	Doble	4053.85	5	2026-09-29 02:04:28.433639+00
efca597e-f7cf-4b59-9031-63ea93b13ce6	b4a97da4-acd4-4216-ad11-9c6acf128766	Suite	5405.13	3	2026-09-29 02:04:28.433639+00
e96cd591-41b4-42ee-8c26-e6b89f073fae	127105a2-745e-438a-b147-c741249e8d0d	Single	467.77	15	2026-09-29 02:04:28.433639+00
b694c003-9ee9-4c1a-b5b3-841a433142af	127105a2-745e-438a-b147-c741249e8d0d	Doble	631.49	6	2026-09-29 02:04:28.433639+00
e1925214-b497-4d72-9180-d286fdb52014	127105a2-745e-438a-b147-c741249e8d0d	Suite	841.99	1	2026-09-29 02:04:28.433639+00
45f8502e-3bda-4c0a-981a-1e5ae74b3388	c344b67f-3e12-42c1-be46-ec03da7a7519	Single	498.27	9	2026-09-29 02:04:28.433639+00
a761c52d-ca2b-4d4f-b672-36805de9e6d3	c344b67f-3e12-42c1-be46-ec03da7a7519	Doble	672.66	8	2026-09-29 02:04:28.433639+00
30064b79-f91d-43bd-95fe-c7ee3a4d4124	c344b67f-3e12-42c1-be46-ec03da7a7519	Suite	896.89	3	2026-09-29 02:04:28.433639+00
28db43d4-2e48-43ec-84d9-f3a578708a90	9496a23d-d258-456c-9d4e-a5670da4c35f	Single	1139.09	15	2026-09-29 02:04:28.433639+00
d684486a-bd20-4c45-af92-efdcaaee6085	9496a23d-d258-456c-9d4e-a5670da4c35f	Doble	1537.77	4	2026-09-29 02:04:28.433639+00
6e0d5b31-e022-4f88-bc09-27f986de8cb9	364b2039-eaeb-493c-8e99-40d358c98f9c	Single	119.23	10	2026-09-29 02:04:28.433639+00
99b309ce-a249-43ae-8718-9eac830cc3d0	364b2039-eaeb-493c-8e99-40d358c98f9c	Doble	160.96	7	2026-09-29 02:04:28.433639+00
8344e7ec-4359-48f3-98ce-a7ac3cf22a3c	72f745f4-d4ea-4169-96eb-4f6b6be76b9a	Single	558.90	12	2026-09-29 02:04:28.433639+00
768c33bb-9bde-482c-a5b5-227f734e0312	72f745f4-d4ea-4169-96eb-4f6b6be76b9a	Doble	754.52	5	2026-09-29 02:04:28.433639+00
bb403aa7-fe02-4e03-b910-46285bab091b	72f745f4-d4ea-4169-96eb-4f6b6be76b9a	Suite	1006.02	3	2026-09-29 02:04:28.433639+00
af0bf75b-7efd-41c8-bb61-146c56471d2b	7d457fef-5ad1-4779-88a1-ee7a06d1a263	Single	669.28	13	2026-09-29 02:04:28.433639+00
e4a9287f-ba7f-45c3-b271-67638740cbfd	7d457fef-5ad1-4779-88a1-ee7a06d1a263	Doble	903.53	8	2026-09-29 02:04:28.433639+00
6a7c98d8-3220-499e-90c0-2bc69422f43f	145ad885-80aa-40c4-ad17-fbc7da1d2295	Single	936.99	12	2026-09-29 02:04:28.433639+00
1fc98b32-b80d-464b-8035-0cf8d8669b29	145ad885-80aa-40c4-ad17-fbc7da1d2295	Doble	1264.94	5	2026-09-29 02:04:28.433639+00
5a65f761-8323-4906-aaf3-f42a86271fd0	145ad885-80aa-40c4-ad17-fbc7da1d2295	Suite	1686.58	3	2026-09-29 02:04:28.433639+00
a83cf828-2640-4def-9615-b292113c4cd8	0bf295cc-51c3-43cf-a520-27d63e6e1f25	Single	5804.31	10	2026-09-29 02:04:28.433639+00
20774d47-d017-4f3d-a8a0-e663e9560cc3	0bf295cc-51c3-43cf-a520-27d63e6e1f25	Doble	7835.82	3	2026-09-29 02:04:28.433639+00
bc706087-0cc5-4812-9141-a3eb9c17ccec	0bf295cc-51c3-43cf-a520-27d63e6e1f25	Suite	10447.76	1	2026-09-29 02:04:28.433639+00
2e65dc18-be65-44bd-b6ce-9e49554e8af0	d40e94c4-38cb-4351-aa41-7ea38059368e	Single	750.96	14	2026-09-29 02:04:28.433639+00
d471dae8-9050-4d2c-9a96-a34d7de57116	d40e94c4-38cb-4351-aa41-7ea38059368e	Doble	1013.80	5	2026-09-29 02:04:28.433639+00
6041bdeb-33e9-4c77-ab84-f51df5ee72e1	d40e94c4-38cb-4351-aa41-7ea38059368e	Suite	1351.73	3	2026-09-29 02:04:28.433639+00
ad84a34e-67ff-4ee6-9fb5-f4746289489e	5adc4349-af3e-4602-9f32-eba7db897433	Single	694.88	9	2026-09-29 02:04:57.882243+00
a2939ee0-c09c-4b5b-a5aa-6888b6c3ed57	5adc4349-af3e-4602-9f32-eba7db897433	Doble	938.09	4	2026-09-29 02:04:57.882243+00
36131c9e-59dc-4bd4-8a83-8c102aa1a06a	58ba771a-0874-4350-9216-3a08852abf58	Single	206.92	9	2026-09-29 02:04:57.882243+00
e785f9c0-da94-4817-b7f2-6e099e2c5540	58ba771a-0874-4350-9216-3a08852abf58	Doble	279.34	8	2026-09-29 02:04:57.882243+00
341a74b2-6006-445c-951f-2e206db56566	bf42b867-7511-4d3c-b46d-f05113141ee0	Single	449.02	9	2026-09-29 02:04:57.882243+00
451fe3b7-8e99-43db-b951-104238951677	bf42b867-7511-4d3c-b46d-f05113141ee0	Doble	606.18	4	2026-09-29 02:04:57.882243+00
1a8800a8-0acd-4d87-a530-a4189027e724	b96bbebc-876e-46fe-821b-cb22e74b081c	Single	835.67	15	2026-09-29 02:04:57.882243+00
1844a908-b116-4b4c-a602-559eac2102a0	b96bbebc-876e-46fe-821b-cb22e74b081c	Doble	1128.15	4	2026-09-29 02:04:57.882243+00
9a738794-0e8d-4737-a622-c94fc8045e0f	5d6a7fca-0f76-4353-84d3-f1c804f80900	Single	484.32	9	2026-09-29 02:04:57.882243+00
75376ca5-5cf3-49ba-be4a-a7bdf327e760	5d6a7fca-0f76-4353-84d3-f1c804f80900	Doble	653.83	6	2026-09-29 02:04:57.882243+00
6171e83f-f31d-4db9-b9b4-c2a1852d13a2	f8e3f6c2-28ae-47e6-86ad-ef9f77d11ac4	Single	1081.99	10	2026-09-29 02:04:57.882243+00
6d7d3641-ef04-44f5-94b9-07c4d22990af	f8e3f6c2-28ae-47e6-86ad-ef9f77d11ac4	Doble	1460.69	7	2026-09-29 02:04:57.882243+00
f35052e5-9a6a-4dea-ac95-85062b131bd7	f77004a7-0545-49cc-ac86-7835943fca1f	Single	401.12	12	2026-09-29 02:04:57.882243+00
0c276b7b-61b3-46c0-b747-e8bd442a6e76	f77004a7-0545-49cc-ac86-7835943fca1f	Doble	541.51	5	2026-09-29 02:04:57.882243+00
be4f3cb0-e4c1-4c2e-8aad-99064a3ca70e	50cee535-7d90-4048-9cdb-fdacb5b50413	Single	501.92	15	2026-09-29 02:04:57.882243+00
e55f7cf8-f8ab-4de9-a13c-806dc8e0b02a	50cee535-7d90-4048-9cdb-fdacb5b50413	Doble	677.59	4	2026-09-29 02:04:57.882243+00
7c377674-79b0-4df1-ab8e-87b9d0746831	f4d00811-ad01-4b0b-9afe-d827e48cc711	Single	504.24	13	2026-09-29 02:04:57.882243+00
e4b39e13-cc89-4395-b1e2-74fe3c5eb959	f4d00811-ad01-4b0b-9afe-d827e48cc711	Doble	680.72	8	2026-09-29 02:04:57.882243+00
bb20c4e4-ce11-4f12-9f27-2cc2ee42f8d0	3fae4bd6-40f4-4d6d-beaa-5e2a8bcfda55	Single	1636.99	15	2026-09-29 02:04:57.882243+00
b41b92f3-8d98-492a-beb5-c8ed420fdb82	3fae4bd6-40f4-4d6d-beaa-5e2a8bcfda55	Doble	2209.94	8	2026-09-29 02:04:57.882243+00
ad8f5cd5-bf6a-4a7b-baea-d676be02a8ec	3fae4bd6-40f4-4d6d-beaa-5e2a8bcfda55	Suite	2946.58	3	2026-09-29 02:04:57.882243+00
6c1d0ce3-4856-41d4-83cf-d6fa4488d2da	6611c48a-2951-4da2-94dd-fcbafa2153b9	Single	804.91	12	2026-09-29 02:04:57.882243+00
16f9f844-6d11-4d62-bb73-7a257be3615f	6611c48a-2951-4da2-94dd-fcbafa2153b9	Doble	1086.63	7	2026-09-29 02:04:57.882243+00
e9d5f5d3-b47e-4cce-8f66-bf0d92d1b1b3	6611c48a-2951-4da2-94dd-fcbafa2153b9	Suite	1448.84	2	2026-09-29 02:04:57.882243+00
991a136f-2d86-4c74-ab5f-e9e33dd9cb7c	25ef5f59-6af2-42cb-8456-61d0a14e62fa	Single	2942.15	14	2026-09-29 02:04:57.882243+00
1c78f3bb-5f40-4932-9217-57803908d0d0	25ef5f59-6af2-42cb-8456-61d0a14e62fa	Doble	3971.90	5	2026-09-29 02:04:57.882243+00
b91fa493-35b5-4306-beab-5add560cc880	13a13baf-5faf-480c-8fc1-78728398a970	Single	390.50	12	2026-09-29 02:04:57.882243+00
0afbb7fd-c9ff-4d23-bb39-511e6520d882	13a13baf-5faf-480c-8fc1-78728398a970	Doble	527.18	7	2026-09-29 02:04:57.882243+00
79c9ff2d-53f1-4999-9886-fd199f8c5484	c84ad81a-57c7-4bc7-b712-b13ce7cb1e40	Single	324.56	14	2026-09-29 02:04:57.882243+00
f01aafbe-2ba3-447e-a01d-503b2f0d4b92	c84ad81a-57c7-4bc7-b712-b13ce7cb1e40	Doble	438.16	3	2026-09-29 02:04:57.882243+00
782032bc-4b2f-401f-88c2-c85ae58bdbe8	220ae0b4-f9b2-4247-ba2a-52df5cda73bd	Single	336.39	14	2026-09-29 02:04:57.882243+00
d267de7a-6a0b-4f6f-91e1-4413cd9c54a9	220ae0b4-f9b2-4247-ba2a-52df5cda73bd	Doble	454.13	5	2026-09-29 02:04:57.882243+00
4cdd2669-e480-4d08-a63d-78b31583388e	0e1c3fd1-976b-48dc-8dc6-3d45ae064633	Doble	1738.46	5	2026-09-29 02:04:57.882243+00
3d17e085-0ccd-4cf5-b3e4-cd9581035c3d	0e1c3fd1-976b-48dc-8dc6-3d45ae064633	Suite	2317.95	3	2026-09-29 02:04:57.882243+00
0827ecd8-3f69-4f39-a5f6-81aace6f7319	c1438c71-5373-4cb9-8f1b-165cc3c52f79	Single	175.50	12	2026-09-29 02:04:57.882243+00
b5f544c8-2f53-4993-a811-f45bafcc80c3	c1438c71-5373-4cb9-8f1b-165cc3c52f79	Doble	236.93	3	2026-09-29 02:04:57.882243+00
a69a4acd-4872-4937-afbd-dfccbd815386	9fbc5187-87e4-4d3d-b326-ddc4c7c29d6c	Single	466.76	11	2026-09-29 02:04:57.882243+00
a20922ba-9b2e-4f6a-98de-351b618b82e9	0e1c3fd1-976b-48dc-8dc6-3d45ae064633	Single	1287.75	6	2026-09-29 02:04:57.882243+00
99241875-8b82-4682-a1f9-509929bfb376	9fbc5187-87e4-4d3d-b326-ddc4c7c29d6c	Doble	630.13	4	2026-09-29 02:04:57.882243+00
e7af3400-4ada-4f85-8d7f-1216f3dae713	18cf0fcf-d720-470c-8b16-059a12ad6cdd	Single	302.72	12	2026-09-29 02:04:57.882243+00
97244749-5288-4c4a-b3b9-ea542aa05b50	18cf0fcf-d720-470c-8b16-059a12ad6cdd	Doble	408.67	5	2026-09-29 02:04:57.882243+00
3d05f96a-5825-4917-854f-179f5918a3bc	0cf660fc-b1ee-4632-a542-8c27c687232f	Single	390.51	15	2026-09-29 02:04:57.882243+00
cde3f517-a56d-46fd-bb9f-9efa31dccf14	0cf660fc-b1ee-4632-a542-8c27c687232f	Doble	527.19	6	2026-09-29 02:04:57.882243+00
fe93e601-2031-4f77-aa96-ec25acb543ff	0ab3cfc8-058d-4ccc-933b-fcb129147e71	Single	821.89	12	2026-09-29 02:05:25.265385+00
40aa4f2c-458b-40c4-982e-811b878162bf	0ab3cfc8-058d-4ccc-933b-fcb129147e71	Doble	1109.55	5	2026-09-29 02:05:25.265385+00
9f24ab8c-4d22-410d-aab4-9fbb25f65951	88a622a6-ea2a-4cdf-af60-78530c7b6fa1	Single	1321.78	13	2026-09-29 02:05:25.265385+00
4841d04d-5577-4cfa-810a-6c094ecd4309	88a622a6-ea2a-4cdf-af60-78530c7b6fa1	Doble	1784.40	6	2026-09-29 02:05:25.265385+00
7366d095-ac64-4fdc-b29a-5f017e1a94bc	88a622a6-ea2a-4cdf-af60-78530c7b6fa1	Suite	2379.20	1	2026-09-29 02:05:25.265385+00
b916af6f-787c-4715-aead-efdc68f67c4b	1bc6d559-937b-4df8-bf99-c480f4a91619	Single	2291.18	8	2026-09-29 02:05:25.265385+00
ec46ca3e-c323-4b19-8068-0858071106d3	1bc6d559-937b-4df8-bf99-c480f4a91619	Doble	3093.09	7	2026-09-29 02:05:25.265385+00
2a04e802-0d0b-4d44-ac30-f055d775dfe1	1bc6d559-937b-4df8-bf99-c480f4a91619	Suite	4124.12	2	2026-09-29 02:05:25.265385+00
edeca7d1-d7fa-4fbb-9eeb-20474ec2fec6	0639d19f-f282-4016-8ab3-2331f2773754	Single	910.89	13	2026-09-29 02:05:25.265385+00
9beab6d6-51a8-4a2f-b4b9-b8297c8b8ca5	0639d19f-f282-4016-8ab3-2331f2773754	Doble	1229.70	6	2026-09-29 02:05:25.265385+00
3736540a-431d-431d-8e4e-7a45b58830bc	25e927e8-edea-4268-a845-2cc1e1a99aa2	Single	922.23	13	2026-09-29 02:05:25.265385+00
0114341a-0c13-4b61-b494-de2eef2cbdd6	25e927e8-edea-4268-a845-2cc1e1a99aa2	Suite	1660.01	2	2026-09-29 02:05:25.265385+00
9e636b99-9226-4a36-a4cf-d74e04bfa6b4	e3360eb0-71c0-4f3e-9d8d-3e2f9e93bd7a	Single	1277.11	11	2026-09-29 02:05:25.265385+00
2fe99d08-e1fd-42f4-b8e7-73c7aed97344	e3360eb0-71c0-4f3e-9d8d-3e2f9e93bd7a	Doble	1724.10	8	2026-09-29 02:05:25.265385+00
578e363d-f308-4713-af07-bf489d937c2b	e3360eb0-71c0-4f3e-9d8d-3e2f9e93bd7a	Suite	2298.80	3	2026-09-29 02:05:25.265385+00
a041e51e-579b-4520-bc56-59d1c33adb95	b6747945-3f90-4b63-be31-8f3331ecc993	Single	2299.12	15	2026-09-29 02:05:25.265385+00
7ab9b41c-0bc2-4fbf-a745-2fa7a13ba27b	b6747945-3f90-4b63-be31-8f3331ecc993	Doble	3103.81	8	2026-09-29 02:05:25.265385+00
00bcc471-5017-43c3-826c-709fab9cd445	b6747945-3f90-4b63-be31-8f3331ecc993	Suite	4138.42	3	2026-09-29 02:05:25.265385+00
07de84aa-8cf8-4a67-9aa2-42d7678b5a97	4207ab65-d900-419c-99bb-fb9071e65f54	Single	357.10	10	2026-09-29 02:05:25.265385+00
a467b18d-d4bc-4a4a-9f3c-b5db8ea13dac	4207ab65-d900-419c-99bb-fb9071e65f54	Doble	482.09	3	2026-09-29 02:05:25.265385+00
076f458a-eb58-447e-8202-65ba7b14dc53	45ea820a-4fc4-497e-86c2-407b972ff4c5	Single	6588.72	14	2026-09-29 02:05:25.266408+00
fa535171-e4b7-433a-aa51-c8e2ff139daf	45ea820a-4fc4-497e-86c2-407b972ff4c5	Doble	8894.77	7	2026-09-29 02:05:25.266408+00
b4b3c556-16cc-4664-a1bd-c0139b9a6e25	45ea820a-4fc4-497e-86c2-407b972ff4c5	Suite	11859.70	2	2026-09-29 02:05:25.266408+00
c8dd7582-8282-4da1-822e-ffc9d9a3a4c7	bf78d917-8a2f-4308-8f37-4e445fca2deb	Single	3752.23	14	2026-09-29 02:05:25.266408+00
a520d185-ce3b-454f-ada2-96459477eece	bf78d917-8a2f-4308-8f37-4e445fca2deb	Doble	5065.51	3	2026-09-29 02:05:25.266408+00
129d142f-a811-4824-881b-c90b137567e2	bf78d917-8a2f-4308-8f37-4e445fca2deb	Suite	6754.01	1	2026-09-29 02:05:25.266408+00
3eb2f5c7-7859-402c-8a3f-b52c835f9916	9401e1cb-db51-4ec9-8c2d-c27d17be6cf1	Single	2830.88	15	2026-09-29 02:05:25.266408+00
76272647-3c29-43a7-b52a-a2f7da04e33e	9401e1cb-db51-4ec9-8c2d-c27d17be6cf1	Doble	3821.69	4	2026-09-29 02:05:25.266408+00
fbbbb95b-1219-4479-a268-13270a729388	9401e1cb-db51-4ec9-8c2d-c27d17be6cf1	Suite	5095.58	2	2026-09-29 02:05:25.266408+00
5065a834-af4a-423d-92a1-5c0c1734d978	53b9d733-b81a-4ab9-b0e2-0b6b99c21454	Single	4331.01	9	2026-09-29 02:05:25.266408+00
05b1c969-258d-4e59-ae7a-836ce553a1ad	53b9d733-b81a-4ab9-b0e2-0b6b99c21454	Doble	5846.86	8	2026-09-29 02:05:25.266408+00
4cf26269-3689-477f-ba40-0505df2ed36e	53b9d733-b81a-4ab9-b0e2-0b6b99c21454	Suite	7795.82	3	2026-09-29 02:05:25.266408+00
82c8d5b2-8466-4e0f-a12a-ba81bf30da0e	29b6261e-8afa-4308-a103-e7a4794ea7aa	Single	6609.09	9	2026-09-29 02:05:25.266408+00
f81ff48f-1bb6-42b4-b287-48c86e58ddbf	29b6261e-8afa-4308-a103-e7a4794ea7aa	Doble	8922.27	8	2026-09-29 02:05:25.266408+00
9d1b6c24-d11a-4192-bbca-2d14113ca2a2	29b6261e-8afa-4308-a103-e7a4794ea7aa	Suite	11896.36	3	2026-09-29 02:05:25.266408+00
dd37052a-6f47-4f45-b0bc-6478b2e5748e	6525990f-fa7f-4877-948f-fc29f5858607	Single	474.71	15	2026-09-29 02:05:25.266408+00
72c59426-3c21-4068-bcc3-e3c0c0e9c513	6525990f-fa7f-4877-948f-fc29f5858607	Doble	640.86	8	2026-09-29 02:05:25.266408+00
9297fb3e-387b-4169-8ffa-53c9546140d5	ef6280f5-94d8-4e62-ad84-ce175fc34f54	Single	2610.47	14	2026-09-29 02:05:25.266408+00
f8eacd18-1af6-4893-90de-49d35f3a553b	ef6280f5-94d8-4e62-ad84-ce175fc34f54	Doble	3524.13	3	2026-09-29 02:05:25.266408+00
ce84284c-cb68-441c-bfc5-f6fa342e7821	ef6280f5-94d8-4e62-ad84-ce175fc34f54	Suite	4698.85	1	2026-09-29 02:05:25.266408+00
2405fa42-6cab-4ceb-99f6-e560e06ad370	4e4c33b8-eef0-4326-a321-a6c045d5436c	Single	619.24	10	2026-09-29 02:05:25.266408+00
5bea3182-1151-4749-9348-b95a7921ec24	4e4c33b8-eef0-4326-a321-a6c045d5436c	Doble	835.97	5	2026-09-29 02:05:25.266408+00
059cab0c-fd2a-4a88-b50d-a4f5d6a71211	4e4c33b8-eef0-4326-a321-a6c045d5436c	Suite	1114.63	3	2026-09-29 02:05:25.266408+00
f3fd7a05-1132-4732-91ab-34dc1f82a2af	f87a1a46-55df-4a3e-9283-2416ccfcafa1	Single	3157.00	8	2026-09-29 02:05:25.266408+00
9d1b35b8-9d4f-4366-9d02-64e0b0bea919	f87a1a46-55df-4a3e-9283-2416ccfcafa1	Doble	4261.95	3	2026-09-29 02:05:25.266408+00
1139f4ef-ad70-4b88-8b14-27fa0079c86f	f87a1a46-55df-4a3e-9283-2416ccfcafa1	Suite	5682.60	1	2026-09-29 02:05:25.266408+00
02c395c8-7282-4a5d-a6c9-66f7e25b6cb0	c3cd6928-d874-45c7-9a27-9c66857aa5f6	Single	1087.54	9	2026-09-29 02:05:25.266408+00
af111fc8-e1ac-4171-b2a8-77ff586c598c	c3cd6928-d874-45c7-9a27-9c66857aa5f6	Doble	1468.18	4	2026-09-29 02:05:25.266408+00
cf3f4ad8-aca9-404a-bf38-836bc25372d1	c3cd6928-d874-45c7-9a27-9c66857aa5f6	Suite	1957.57	2	2026-09-29 02:05:25.266408+00
81410010-b2ee-4241-a23d-e26ba815b508	218d1c02-7041-41bf-b02d-d9310866e37f	Single	1008.63	11	2026-09-29 02:05:25.266408+00
5a066a23-f65d-43b6-b34a-4c2afebe7940	218d1c02-7041-41bf-b02d-d9310866e37f	Doble	1361.65	8	2026-09-29 02:05:25.266408+00
74f0694d-38b4-45a9-8856-3588bed0c817	218d1c02-7041-41bf-b02d-d9310866e37f	Suite	1815.53	3	2026-09-29 02:05:25.266408+00
dc839678-a80f-4611-ab86-2d8658d12257	72c43d3f-7fbc-44b8-bf53-7bad8e33ee6f	Single	489.79	10	2026-09-29 02:05:25.266408+00
f4b8d696-6ff8-47cd-9015-398aa3133d24	72c43d3f-7fbc-44b8-bf53-7bad8e33ee6f	Doble	661.22	7	2026-09-29 02:05:25.267433+00
39c3bc62-2a51-4cf2-b927-cf350efa2b32	19c95e6d-6fa0-442c-8fa4-774abfdcef6d	Single	1365.65	14	2026-09-29 02:05:54.148655+00
097e7421-e642-40e3-85b5-13105639cfe2	19c95e6d-6fa0-442c-8fa4-774abfdcef6d	Doble	1843.63	7	2026-09-29 02:05:54.148655+00
0cbc5e83-ca73-4a0c-8102-dadf15cbc850	04c5d060-d269-4706-a157-d83286bec93a	Single	137.83	13	2026-09-29 02:05:54.148655+00
847a9aa3-2d07-44d0-8115-89dc1a0f4f6b	04c5d060-d269-4706-a157-d83286bec93a	Doble	186.07	8	2026-09-29 02:05:54.148655+00
29d4cf30-ffc4-4983-96d6-f75527be245b	04c5d060-d269-4706-a157-d83286bec93a	Suite	248.09	3	2026-09-29 02:05:54.148655+00
26d26a15-231d-426e-af9c-1fad4746ecfd	873dc5d6-aa48-45f0-a586-1b8be14b3a03	Single	281.29	10	2026-09-29 02:05:54.148655+00
ee35bf2e-7e7a-437e-ba55-1799c13233a0	873dc5d6-aa48-45f0-a586-1b8be14b3a03	Doble	379.74	7	2026-09-29 02:05:54.148655+00
1a1291ca-b936-45a6-9d18-8dfc4b0c13fe	873dc5d6-aa48-45f0-a586-1b8be14b3a03	Suite	506.32	2	2026-09-29 02:05:54.148655+00
ee55c9a3-e985-4952-80b7-6c8833ebd93b	a762a581-9b48-46e0-b659-39998e309510	Single	248.09	13	2026-09-29 02:05:54.148655+00
f7407d35-59cc-422c-ade8-737956e6fa9d	a762a581-9b48-46e0-b659-39998e309510	Doble	334.92	4	2026-09-29 02:05:54.148655+00
59c82acb-fb2f-4b1e-89af-b50d55d7271c	a762a581-9b48-46e0-b659-39998e309510	Suite	446.56	2	2026-09-29 02:05:54.148655+00
d8563bf4-df13-4846-83e6-a2afe2475083	2f29e3c1-7bd8-44a2-a0aa-437c9331be0f	Single	153.10	11	2026-09-29 02:05:54.148655+00
d2133611-8baa-4785-be55-5b264978831e	2f29e3c1-7bd8-44a2-a0aa-437c9331be0f	Doble	206.69	8	2026-09-29 02:05:54.148655+00
6c74785f-83ed-4502-92f3-b157974d761a	6d6f0e9a-ba85-4923-8b1b-d2b15ada8774	Single	100.59	15	2026-09-29 02:05:54.148655+00
f1a0fafc-84f4-437c-9bc1-9834e8969973	6d6f0e9a-ba85-4923-8b1b-d2b15ada8774	Doble	135.80	4	2026-09-29 02:05:54.148655+00
135f2490-0cfa-4e73-89cc-4688bfde8caa	b801349c-d063-4e80-a7bd-cece9e39a1fa	Suite	441.05	3	2026-09-29 02:05:54.148655+00
7d71a82f-ee24-4d83-ad5c-f904d218d0d7	1d692a30-1b77-4cac-ad14-7e9236e1f424	Single	173.27	12	2026-09-29 02:05:54.148655+00
78e71d48-ab81-4351-a052-11dbe5c7323d	1d692a30-1b77-4cac-ad14-7e9236e1f424	Doble	233.91	3	2026-09-29 02:05:54.148655+00
f5776891-25bf-443f-bb97-50bf96e9b55d	ebb763a0-3e6b-4bb3-a263-b23b53dacdac	Single	688.41	13	2026-09-29 02:05:54.148655+00
fd8277ba-26a0-4d6f-a038-2c3fce7f4def	ebb763a0-3e6b-4bb3-a263-b23b53dacdac	Doble	929.35	4	2026-09-29 02:05:54.148655+00
2b5f7de4-d15a-4e65-bd41-7d560ed55ec3	65b5482e-9880-4fba-b083-c124cd5acf06	Single	713.00	8	2026-09-29 02:05:54.148655+00
0ee70acf-30c9-4960-861f-f4833c8b468a	65b5482e-9880-4fba-b083-c124cd5acf06	Doble	962.55	5	2026-09-29 02:05:54.148655+00
f420d666-9f2e-4713-bee1-a4963b6ce4a4	b37e53c5-327c-4c0d-9b86-57a28ce998f4	Single	1816.24	12	2026-09-29 02:05:54.148655+00
e45e45bb-68de-46fe-8716-a128224d5c8d	b37e53c5-327c-4c0d-9b86-57a28ce998f4	Doble	2451.92	3	2026-09-29 02:05:54.148655+00
d9ca7313-b925-4b55-a089-5410c20bc018	ecbc2fee-448e-400c-a328-beaf509a29bc	Single	876.95	13	2026-09-29 02:05:54.148655+00
f8c406c3-3510-49ab-a9dc-2afb05d7d40a	ecbc2fee-448e-400c-a328-beaf509a29bc	Doble	1183.88	8	2026-09-29 02:05:54.148655+00
be8a06cd-51c0-4950-b17e-7fc37041cf41	25e927e8-edea-4268-a845-2cc1e1a99aa2	Doble	1245.01	3	2026-09-29 02:05:25.265385+00
1488ebcb-eac4-4351-b2ff-d462ba18b4d0	f3d3c119-7f5f-4a1b-b3fd-43e6b0715c00	Single	199.29	14	2026-09-29 02:05:54.148655+00
18716b2a-3c32-439c-91c0-86b7987692aa	f3d3c119-7f5f-4a1b-b3fd-43e6b0715c00	Doble	269.04	7	2026-09-29 02:05:54.148655+00
711d5cda-a9bd-46cc-96ca-025591a7a0d6	f3d3c119-7f5f-4a1b-b3fd-43e6b0715c00	Suite	358.72	2	2026-09-29 02:05:54.148655+00
1e3f5fdb-0b75-448d-89ae-743d9483af73	8260cd8e-8751-40d1-8f0f-c6e4958e34a8	Single	94.51	11	2026-09-29 02:05:54.148655+00
478af8f1-f136-4ab0-ae75-cc60c0c12e10	8260cd8e-8751-40d1-8f0f-c6e4958e34a8	Doble	127.59	6	2026-09-29 02:05:54.148655+00
f2a84a93-b027-4454-b10e-2ef6125b4254	f2149b40-10a4-4d65-a967-8e00abfbf1d8	Single	61.63	10	2026-09-29 02:05:54.148655+00
dd9af2ed-ddba-4d08-bb15-857934de8bce	f2149b40-10a4-4d65-a967-8e00abfbf1d8	Doble	83.20	7	2026-09-29 02:05:54.148655+00
c7ea93ec-824e-4de4-a7e0-874fb326d6b4	b99d35f4-631d-4d20-bdc2-ac87576b2a7f	Single	262.53	13	2026-09-29 02:05:54.148655+00
c07b935e-6d82-46dd-8a63-53b849475309	b99d35f4-631d-4d20-bdc2-ac87576b2a7f	Doble	354.42	6	2026-09-29 02:05:54.148655+00
b2aa4c54-9c1a-4003-92c0-5e1b566e689d	417fdee4-b94e-434c-a415-0e09d17d63ee	Single	737.58	9	2026-09-29 02:05:54.149625+00
4430e1c7-7dec-4b46-a5e9-f6faa0e354c8	417fdee4-b94e-434c-a415-0e09d17d63ee	Doble	995.73	4	2026-09-29 02:05:54.149625+00
c13997b9-6375-4251-b6d8-a0eaddcad034	417fdee4-b94e-434c-a415-0e09d17d63ee	Suite	1327.64	2	2026-09-29 02:05:54.149625+00
54f355e2-003d-438e-bd44-49f82cf78b66	978fd5aa-b126-462a-a851-6b76f114bb9d	Single	467.14	10	2026-09-29 02:05:54.149625+00
4a25c749-8c28-4a64-833c-89a1dee5833b	978fd5aa-b126-462a-a851-6b76f114bb9d	Doble	630.64	3	2026-09-29 02:05:54.149625+00
cf56d71f-65ca-4321-b40b-a95cf47215b8	3e00f280-4530-43e8-b16c-138ae2147afb	Single	1721.02	14	2026-09-29 02:05:54.149625+00
7d72b0e4-27d7-4c19-9819-d2fea88bc577	3e00f280-4530-43e8-b16c-138ae2147afb	Doble	2323.38	7	2026-09-29 02:05:54.149625+00
f58b1bc5-3cf0-464c-bbd3-d7f485c2c884	b934a99b-7406-4670-b012-bd036479a411	Single	2964.09	10	2026-09-29 02:06:20.177678+00
8451e557-fdcc-454a-a296-bec22e030d04	b934a99b-7406-4670-b012-bd036479a411	Doble	4001.52	3	2026-09-29 02:06:20.177678+00
ed94919e-9783-42a2-9074-76cf985518b2	a5be09e6-4fac-4626-9f73-0fa7df7741e2	Single	3857.11	12	2026-09-29 02:06:20.178679+00
abedfdb8-93ff-4395-96f2-ac90c2892823	a5be09e6-4fac-4626-9f73-0fa7df7741e2	Doble	5207.10	3	2026-09-29 02:06:20.178679+00
d15238b8-1d2d-4930-aef6-6620f525d471	a5be09e6-4fac-4626-9f73-0fa7df7741e2	Suite	6942.80	1	2026-09-29 02:06:20.178679+00
8c26bc84-6263-4050-b5d2-b31ca89752a7	d409f711-b6d2-4d9a-98d7-6e28a0b66a5a	Single	2165.15	14	2026-09-29 02:06:20.178679+00
54fbcd59-f410-4b87-b306-c22856999d71	d409f711-b6d2-4d9a-98d7-6e28a0b66a5a	Doble	2922.95	3	2026-09-29 02:06:20.178679+00
3f02683c-26aa-4c4a-968a-878ee8b4c5de	8464fec9-52e8-4429-9810-6d33109d0a33	Single	4080.46	15	2026-09-29 02:06:20.178679+00
6928758e-6e89-4ec8-b73c-12da997ea641	8464fec9-52e8-4429-9810-6d33109d0a33	Doble	5508.62	8	2026-09-29 02:06:20.178679+00
0385c613-3b3c-4419-88ce-43db9ff7c9dd	8464fec9-52e8-4429-9810-6d33109d0a33	Suite	7344.83	3	2026-09-29 02:06:20.178679+00
f1954532-3e9b-437b-8032-bf4231588cba	86b377d1-cad4-4cb2-aa95-df5053338cc8	Single	3253.27	8	2026-09-29 02:06:20.178679+00
69549b50-3461-4964-965b-3f877041eb71	86b377d1-cad4-4cb2-aa95-df5053338cc8	Doble	4391.91	7	2026-09-29 02:06:20.178679+00
05d1a7cb-32af-4df9-82cd-d37c375958a2	86b377d1-cad4-4cb2-aa95-df5053338cc8	Suite	5855.89	2	2026-09-29 02:06:20.178679+00
d3238aea-31aa-4ed3-8ed1-f350284ddd2a	65318c86-1ee1-4023-b6b2-50a8f3556e7d	Doble	26328.82	5	2026-09-29 02:06:20.178679+00
34ac6b59-d910-4779-a15f-f2acc3becb6d	65318c86-1ee1-4023-b6b2-50a8f3556e7d	Suite	35105.09	3	2026-09-29 02:06:20.178679+00
0ceb6046-284c-428d-b6db-35c5cf549353	8b887429-f0ed-450f-841e-c5d97d82ba7e	Single	2808.52	8	2026-09-29 02:06:20.178679+00
9b67f3b3-9847-46c1-8c00-dc6184004419	8b887429-f0ed-450f-841e-c5d97d82ba7e	Doble	3791.50	3	2026-09-29 02:06:20.178679+00
7d409391-01f1-4a03-ad72-1795565bafe6	8b887429-f0ed-450f-841e-c5d97d82ba7e	Suite	5055.34	1	2026-09-29 02:06:20.178679+00
f6a51770-b644-4bd5-9a74-802ca6405a04	e8525d04-bdfd-4515-92d3-4d393f21f4da	Single	1646.70	13	2026-09-29 02:06:20.179723+00
d4bc9977-4dba-4c59-a59b-55bf61538942	e8525d04-bdfd-4515-92d3-4d393f21f4da	Doble	2223.05	4	2026-09-29 02:06:20.179723+00
2e03b4f8-0362-4301-a08b-e6c25ed03f8c	e8525d04-bdfd-4515-92d3-4d393f21f4da	Suite	2964.06	2	2026-09-29 02:06:20.179723+00
fc18e9af-396a-480c-8143-7b97c0ceb3c7	570e476b-784e-40dd-9125-12903cbafd0f	Single	1029.19	14	2026-09-29 02:06:20.179723+00
e3295b3c-7f84-48ff-a46a-6f9ab2415898	570e476b-784e-40dd-9125-12903cbafd0f	Doble	1389.41	3	2026-09-29 02:06:20.179723+00
7eb17cd2-6b64-4fa2-bc5b-a9600d76e1d3	570e476b-784e-40dd-9125-12903cbafd0f	Suite	1852.54	1	2026-09-29 02:06:20.179723+00
b2a8c2c1-5974-4adb-ad0b-b77c0263ccd9	b24c0cd9-7a1c-4720-988b-6bc730779492	Single	1029.19	12	2026-09-29 02:06:20.179723+00
d24a5dbd-02e2-4630-884e-5a1a108a785e	b24c0cd9-7a1c-4720-988b-6bc730779492	Doble	1389.41	7	2026-09-29 02:06:20.179723+00
1c001f8d-096d-4295-b2c8-af06b628ede8	b24c0cd9-7a1c-4720-988b-6bc730779492	Suite	1852.54	2	2026-09-29 02:06:20.179723+00
cd74d470-3684-49fe-a025-baf4bd4eec6b	f3f921da-6552-4ab0-b8db-891d8c4f8f9f	Single	1326.96	9	2026-09-29 02:06:20.179723+00
35ce4882-13ef-4a19-a460-79e40115dc85	f3f921da-6552-4ab0-b8db-891d8c4f8f9f	Doble	1791.40	8	2026-09-29 02:06:20.179723+00
db14873a-7dc4-425f-9db6-1dc4fb93b2d0	5aacc534-893f-41bc-94cc-26cbc636dccb	Single	1936.83	12	2026-09-29 02:06:20.179723+00
d9d2ca4a-8410-4148-a32e-1c63dd7bcb41	5aacc534-893f-41bc-94cc-26cbc636dccb	Doble	2614.72	3	2026-09-29 02:06:20.179723+00
93e0395c-1931-4061-87b0-be72ba9913af	5c9db053-701a-4791-bcc1-5385b9b0aaa7	Single	3192.03	13	2026-09-29 02:06:20.179723+00
24407d41-adeb-4820-9f5e-eab66e57bc1c	5c9db053-701a-4791-bcc1-5385b9b0aaa7	Doble	4309.24	8	2026-09-29 02:06:20.179723+00
66723c13-3f4c-475f-ace0-a6a1689f8f09	5c9db053-701a-4791-bcc1-5385b9b0aaa7	Suite	5745.65	3	2026-09-29 02:06:20.179723+00
a0f3f7bf-2a84-48f0-a339-4d83b82a63ce	7eefc6ef-d40f-496f-b7a3-84688681e577	Single	1815.78	11	2026-09-29 02:06:20.179723+00
a50dd4ff-03e6-4c47-9304-66077ff0041e	7eefc6ef-d40f-496f-b7a3-84688681e577	Doble	2451.30	4	2026-09-29 02:06:20.180723+00
e60638e1-f696-45b1-8a6d-437f33d3cb61	7eefc6ef-d40f-496f-b7a3-84688681e577	Suite	3268.40	2	2026-09-29 02:06:20.180723+00
9759bd72-58d1-4b48-9674-0fc16516dcdb	08480428-38e7-42c3-b3da-c12436539b9f	Single	2622.79	11	2026-09-29 02:06:20.180723+00
f204cca3-1a1f-4eaa-87f7-41abb52a8cca	08480428-38e7-42c3-b3da-c12436539b9f	Doble	3540.77	6	2026-09-29 02:06:20.180723+00
ce2e89bc-ee92-4cb8-8e95-0ffed4493663	08480428-38e7-42c3-b3da-c12436539b9f	Suite	4721.02	1	2026-09-29 02:06:20.180723+00
8a1bfdd2-2837-4d79-a8cb-284ea931b243	13f8326d-bb13-47a7-98cb-5f3b18bd48b9	Single	2690.05	11	2026-09-29 02:06:20.180723+00
da5b75f9-7f81-4bba-b5e2-20bd54d4e2f6	13f8326d-bb13-47a7-98cb-5f3b18bd48b9	Doble	3631.57	4	2026-09-29 02:06:20.180723+00
00b7e41c-fb24-4703-a07d-cf890c6f51a9	13f8326d-bb13-47a7-98cb-5f3b18bd48b9	Suite	4842.09	2	2026-09-29 02:06:20.180723+00
89a54644-f453-4862-9ced-8b23fbcee18a	348bd841-d65f-4a05-b309-85c0471e63d0	Single	1218.72	8	2026-09-29 02:06:20.180723+00
ca730b77-fed3-4fa9-908c-543bde6468e9	348bd841-d65f-4a05-b309-85c0471e63d0	Doble	1645.27	5	2026-09-29 02:06:20.180723+00
33c52634-6037-4676-b40e-5fa4594c3494	348bd841-d65f-4a05-b309-85c0471e63d0	Suite	2193.70	3	2026-09-29 02:06:20.180723+00
12b53c30-92b5-4bce-a9b9-a366c2047aa5	96094c2e-2984-4f2d-9c74-956106475b34	Single	10524.80	9	2026-09-29 02:06:20.180723+00
f469d852-9ecc-4587-a34c-7927f4b5d84e	96094c2e-2984-4f2d-9c74-956106475b34	Doble	14208.48	8	2026-09-29 02:06:20.180723+00
058753a1-559c-4264-b57b-d595e4bb068e	96094c2e-2984-4f2d-9c74-956106475b34	Suite	18944.64	3	2026-09-29 02:06:20.180723+00
5bcb6f6b-1ec7-4f7d-a2f2-a05bf22dc4db	10dab050-b237-4173-aef8-e29cf4ed4eb5	Single	817.32	10	2026-09-29 02:06:20.180723+00
f92911d0-e0b8-4284-acc3-f5cf4115297d	10dab050-b237-4173-aef8-e29cf4ed4eb5	Doble	1103.38	5	2026-09-29 02:06:20.180723+00
a7379ae8-6ba9-4c39-81b4-7d36fcaea087	d55858fd-c8d1-452d-bee3-0ba494e8985c	Single	596.16	9	2026-09-29 02:06:20.181723+00
19bbbb22-dbdf-4c5f-9d34-6091cd9db4a6	d55858fd-c8d1-452d-bee3-0ba494e8985c	Doble	804.82	8	2026-09-29 02:06:20.181723+00
7156af1d-f80b-463b-a41e-6c442f65d488	d55858fd-c8d1-452d-bee3-0ba494e8985c	Suite	1073.09	3	2026-09-29 02:06:20.181723+00
715d520c-fdb4-4620-abd3-69e8b64a3a3e	ecb3bcbd-b7b9-432f-b27c-565b9c5704e4	Single	5817.98	10	2026-09-29 02:06:49.749091+00
716f4232-f2df-4ac1-8756-e4afb7176cda	ecb3bcbd-b7b9-432f-b27c-565b9c5704e4	Doble	7854.27	3	2026-09-29 02:06:49.749091+00
0ed30081-0af5-4ac1-89a9-8a92583c3066	ecb3bcbd-b7b9-432f-b27c-565b9c5704e4	Suite	10472.36	1	2026-09-29 02:06:49.749091+00
485ed38f-d139-4615-adb1-6efdf1a2f367	781ebdbf-d0b5-4349-8681-d9bd10c29a6a	Doble	14406.01	3	2026-09-29 02:06:49.749091+00
56b728fa-a09c-469a-88bf-b8e9f2012f5b	781ebdbf-d0b5-4349-8681-d9bd10c29a6a	Suite	19208.02	1	2026-09-29 02:06:49.749091+00
2fd24e54-120a-4990-b3ad-ae70d6371003	e1829759-42d8-4d2f-ab9b-33aae089f211	Single	163.72	15	2026-09-29 02:06:49.749091+00
4bc380b0-249f-4f9f-9ee8-1c86e9482320	e1829759-42d8-4d2f-ab9b-33aae089f211	Doble	221.02	4	2026-09-29 02:06:49.749091+00
88052420-e9a7-4e6e-8e97-12961a523a6a	81215592-9e60-4bb0-8aef-046436edf44c	Single	19840.85	8	2026-09-29 02:06:49.749091+00
d12bcf9c-df30-4d44-b975-c2fd60eed173	81215592-9e60-4bb0-8aef-046436edf44c	Doble	26785.15	5	2026-09-29 02:06:49.749091+00
1715ed55-ba46-4a81-9a6f-41b7519a8007	27c2fa17-5b73-4481-a6c5-1eebe9e2db8c	Single	2083.99	10	2026-09-29 02:06:49.749091+00
eb20e90c-2324-45c4-984f-1c3f117fffed	27c2fa17-5b73-4481-a6c5-1eebe9e2db8c	Doble	2813.39	7	2026-09-29 02:06:49.749091+00
de33028d-516b-402f-8ae8-03d1b5e3e709	6e2016be-902c-477a-b839-e99099e3fadc	Single	576.18	9	2026-09-29 02:06:49.749091+00
948a5e21-19f6-4166-ad97-3c8d24a4f172	6e2016be-902c-477a-b839-e99099e3fadc	Doble	777.84	6	2026-09-29 02:06:49.749091+00
0d5cff16-7532-4fa5-b6d2-272c0fee2ffe	9e54e5a6-6349-4f8f-90c3-4fd93086b9eb	Single	1180.82	14	2026-09-29 02:06:49.749091+00
08c4682c-d6dc-4445-9284-b22914d988e8	9e54e5a6-6349-4f8f-90c3-4fd93086b9eb	Doble	1594.11	7	2026-09-29 02:06:49.749091+00
6b466f3d-cbf0-4603-ad4e-b16e20786569	9e54e5a6-6349-4f8f-90c3-4fd93086b9eb	Suite	2125.48	2	2026-09-29 02:06:49.749091+00
39a7fcdf-0fbf-4e5a-ab1f-5404efa7cac2	65318c86-1ee1-4023-b6b2-50a8f3556e7d	Single	19502.83	7	2026-09-29 02:06:20.178679+00
0d9cb080-d008-4f70-a7a4-8953eebdf49d	8da2e8c5-9f55-4638-a460-904dc1c1504d	Single	2056.02	12	2026-09-29 02:06:49.749091+00
fce7cf56-8bbd-4072-b9c3-3906d20f0229	8da2e8c5-9f55-4638-a460-904dc1c1504d	Doble	2775.63	3	2026-09-29 02:06:49.749091+00
8e7b103b-bfb0-4c9b-9c97-eb054ba624e1	8da2e8c5-9f55-4638-a460-904dc1c1504d	Suite	3700.84	1	2026-09-29 02:06:49.749091+00
7e05c5dd-ef5f-4126-ae33-b24a7a8c5fbf	c8ac722d-dca0-427a-95b4-dc84e99c6389	Single	3161.26	13	2026-09-29 02:06:49.749091+00
87a00623-0dcf-4686-a735-5e0dce53fb24	c8ac722d-dca0-427a-95b4-dc84e99c6389	Doble	4267.70	8	2026-09-29 02:06:49.749091+00
9c053df2-ee24-4602-8f0f-11172d138384	c8ac722d-dca0-427a-95b4-dc84e99c6389	Suite	5690.27	3	2026-09-29 02:06:49.749091+00
4ac28059-ad4a-4f31-ad59-31da5b5ad900	971e0f14-a4a9-45f7-bcbd-8ccb3ce10c57	Single	159.15	14	2026-09-29 02:06:49.749091+00
bc877b32-6121-473a-9726-9997fb0201be	971e0f14-a4a9-45f7-bcbd-8ccb3ce10c57	Doble	214.85	3	2026-09-29 02:06:49.749091+00
f75e1272-baca-47d1-b740-9ba50b9769b2	72c82374-5f9f-43d2-b352-40901567aadc	Single	1288.93	12	2026-09-29 02:06:49.749091+00
746a9fea-3b42-4181-a8d9-72e276bb88e2	72c82374-5f9f-43d2-b352-40901567aadc	Doble	1740.06	3	2026-09-29 02:06:49.749091+00
b658c302-a8f6-418d-bc64-9f9e47d0d293	72c82374-5f9f-43d2-b352-40901567aadc	Suite	2320.07	1	2026-09-29 02:06:49.749091+00
f7634ab4-5584-4238-b3ff-2fb505ed1975	9a5340e0-8fc8-4904-b4c2-0d851cc42c19	Single	564.41	11	2026-09-29 02:06:49.749091+00
889bdfa1-3c2e-43f5-a96a-cf09e30ac641	9a5340e0-8fc8-4904-b4c2-0d851cc42c19	Doble	761.95	4	2026-09-29 02:06:49.749091+00
ee29fee1-eda1-45ab-8352-4643f63588c2	9a5340e0-8fc8-4904-b4c2-0d851cc42c19	Suite	1015.94	2	2026-09-29 02:06:49.749091+00
e649de26-5930-4d2e-847d-1cdfdd62599c	ff13d6fa-7108-4e41-a316-093ec5c337c3	Single	355.86	11	2026-09-29 02:06:49.749091+00
078b063d-b03e-42cc-a6d0-d7ddb4905dbd	ff13d6fa-7108-4e41-a316-093ec5c337c3	Doble	480.41	6	2026-09-29 02:06:49.749091+00
29be20e7-0aa6-4e8f-8ac6-e9ad928a0b58	3aefba7d-a5eb-438d-9ffb-c663a95845c7	Single	507.61	9	2026-09-29 02:06:49.749091+00
2418b1c6-3afb-479a-8e2a-5dfc5261c905	3aefba7d-a5eb-438d-9ffb-c663a95845c7	Doble	685.27	6	2026-09-29 02:06:49.749091+00
2336a050-536a-461f-875b-902869dee704	3aefba7d-a5eb-438d-9ffb-c663a95845c7	Suite	913.70	1	2026-09-29 02:06:49.749091+00
29c0d3df-fb0f-4fea-b769-c31951c6d208	329008f5-f113-4347-b050-c32aacc2098f	Single	1166.58	9	2026-09-29 02:06:49.749091+00
12a38458-4836-4640-a309-9b318818de49	329008f5-f113-4347-b050-c32aacc2098f	Doble	1574.88	6	2026-09-29 02:06:49.749091+00
407c7cdd-f02a-46b3-b4c5-adad8fca940f	329008f5-f113-4347-b050-c32aacc2098f	Suite	2099.84	1	2026-09-29 02:06:49.749091+00
93070949-18b4-48a1-bf15-18697df0f998	144d90ea-b23b-4dc8-972a-365fd942f7b0	Single	411.25	12	2026-09-29 02:06:49.749091+00
3764937f-3c31-4a20-b4af-272c2ce771a9	144d90ea-b23b-4dc8-972a-365fd942f7b0	Doble	555.19	7	2026-09-29 02:06:49.749091+00
f818db9d-8997-4b8f-90b8-fa6aa0684893	144d90ea-b23b-4dc8-972a-365fd942f7b0	Suite	740.25	2	2026-09-29 02:06:49.749091+00
324cc4b7-40fb-4dae-b91f-db09305b2489	b3efafdb-c00d-49f6-a1a4-28fc0b54fd4a	Single	688.68	14	2026-09-29 02:06:49.749091+00
c597cf49-c989-4f80-acfd-7331ca6dae94	b3efafdb-c00d-49f6-a1a4-28fc0b54fd4a	Doble	929.72	5	2026-09-29 02:06:49.749091+00
f08091ec-41c0-40b0-84c1-09524e3089b4	b3efafdb-c00d-49f6-a1a4-28fc0b54fd4a	Suite	1239.62	3	2026-09-29 02:06:49.749091+00
fc4ab6f6-f222-43d0-9356-357b0f1a3984	59d8698e-2c46-4ef5-9c65-8596ca779844	Doble	624.86	5	2026-09-29 02:06:49.749091+00
1a64d7f4-fc12-45a3-9491-8c2b7d81bd74	59d8698e-2c46-4ef5-9c65-8596ca779844	Suite	833.15	3	2026-09-29 02:06:49.749091+00
00d71478-5992-4a52-b901-ca281111801d	c72b540d-c2ed-413b-8af7-c25c2dcbd032	Single	535.70	8	2026-09-29 02:06:49.749091+00
30435966-418c-418c-911b-4c8cb15d4658	c72b540d-c2ed-413b-8af7-c25c2dcbd032	Doble	723.20	5	2026-09-29 02:06:49.749091+00
a196fbdb-c467-4519-89e4-ada8bd04ed86	c72b540d-c2ed-413b-8af7-c25c2dcbd032	Suite	964.26	3	2026-09-29 02:06:49.749091+00
6fe0eea9-3fe8-42a3-8b26-e99ea6e588e0	ca09dfd2-b1ec-4ae3-a9a5-1f45b8d9e99e	Single	707.33	11	2026-09-29 02:06:49.749091+00
335cbfc1-c5cf-42f0-8971-2a9b286afb6c	ca09dfd2-b1ec-4ae3-a9a5-1f45b8d9e99e	Doble	954.90	8	2026-09-29 02:06:49.749091+00
b2256601-a153-47d4-aa7f-d0aa500447a8	ca09dfd2-b1ec-4ae3-a9a5-1f45b8d9e99e	Suite	1273.19	3	2026-09-29 02:06:49.749091+00
06bca75a-90e9-4fce-b12c-5b060042725f	928c33f7-e930-469e-ad1e-74d3b7a7723e	Single	901.39	13	2026-09-29 02:07:18.480406+00
52cb0fa3-944f-47a8-a6c1-d55f4a6c0a68	928c33f7-e930-469e-ad1e-74d3b7a7723e	Doble	1216.88	4	2026-09-29 02:07:18.480406+00
9c05e4b1-c148-4021-ad3c-3084a91a3150	6e5e84ba-9bb8-41d3-9e83-a49a2117fe63	Single	523.92	9	2026-09-29 02:07:18.480406+00
04453445-3ced-4c4e-929a-58fb9a3eb008	6e5e84ba-9bb8-41d3-9e83-a49a2117fe63	Doble	707.29	4	2026-09-29 02:07:18.480406+00
9d75ee71-4c25-4cfc-9265-b68d947c0aa0	6e5e84ba-9bb8-41d3-9e83-a49a2117fe63	Suite	943.06	2	2026-09-29 02:07:18.480406+00
728d909b-d360-4ee2-a86f-cfc0ebb72bf3	63b4c8ea-8a37-4a81-8049-17b41193ef12	Single	1014.16	12	2026-09-29 02:07:18.480406+00
9829a5de-9440-4bd5-a717-e9cdf5892f5f	63b4c8ea-8a37-4a81-8049-17b41193ef12	Doble	1369.12	5	2026-09-29 02:07:18.480406+00
cff77b5c-bff2-4ae9-84bc-571e5b3be2dd	63b4c8ea-8a37-4a81-8049-17b41193ef12	Suite	1825.49	3	2026-09-29 02:07:18.481405+00
45f9e4b6-6c6f-4f14-a5d0-2b78680887b4	f9cdbfc3-a768-438b-8bc6-bdb72d77c807	Single	1398.43	8	2026-09-29 02:07:18.481405+00
ab1c6701-64d4-4bca-b6a4-4f3aea4f89cb	f9cdbfc3-a768-438b-8bc6-bdb72d77c807	Doble	1887.88	5	2026-09-29 02:07:18.481405+00
10665eba-50d4-4ebd-8370-a9f9aaf4d36f	f9cdbfc3-a768-438b-8bc6-bdb72d77c807	Suite	2517.17	3	2026-09-29 02:07:18.481405+00
eed41e8d-83f3-4f99-a308-c4ac02c3f2e4	49b31771-22d8-44f4-ba60-7cb6665d14ba	Single	479.32	13	2026-09-29 02:07:18.481405+00
37090c15-f9c6-491d-97f6-cbe31a3b648d	49b31771-22d8-44f4-ba60-7cb6665d14ba	Doble	647.08	6	2026-09-29 02:07:18.481405+00
1a5f079f-e19a-4409-9b12-f4fa4047374b	49b31771-22d8-44f4-ba60-7cb6665d14ba	Suite	862.78	1	2026-09-29 02:07:18.481405+00
3c6e05d2-1964-4ad5-898c-3e49d5b74648	a3f5dc3b-54d1-4ee1-aaf9-fec4b6934b38	Single	149.17	10	2026-09-29 02:07:18.482399+00
acc8bbd3-ce68-49e2-adce-c75cc3b8f074	a3f5dc3b-54d1-4ee1-aaf9-fec4b6934b38	Doble	201.38	5	2026-09-29 02:07:18.482399+00
e4462af9-a07a-4a75-afca-54b5cb513f69	a8de75aa-4d83-4d21-9bd5-634d4aa50fd2	Single	1064.41	11	2026-09-29 02:07:18.482399+00
b815752a-c88e-4e3c-8fbe-3c88a40edbf1	a8de75aa-4d83-4d21-9bd5-634d4aa50fd2	Doble	1436.95	6	2026-09-29 02:07:18.482399+00
a88f1c0a-f23b-4c99-a4c0-1f5b2f1e9e93	b46f9dca-2d23-4aae-8c0b-f025976c0988	Single	390.61	14	2026-09-29 02:07:18.482399+00
1ce1fcb2-899b-413a-a821-9b96fadf6c06	b46f9dca-2d23-4aae-8c0b-f025976c0988	Doble	527.32	3	2026-09-29 02:07:18.482399+00
0a7361b8-97f3-4643-aa96-489e38129732	f09a3b18-0037-4e2b-a389-47fc67271541	Single	245.06	9	2026-09-29 02:07:18.482399+00
84a01c8b-4355-46b4-9b6f-302d6612c4f9	f09a3b18-0037-4e2b-a389-47fc67271541	Doble	330.83	4	2026-09-29 02:07:18.482399+00
8278a6fd-bf95-437c-a529-fe923d899527	f09a3b18-0037-4e2b-a389-47fc67271541	Suite	441.11	2	2026-09-29 02:07:18.482399+00
8c06c767-cce9-47ac-a243-bd6ae2824079	df74c60c-0187-43c1-b1ef-9e0801c97929	Single	362.26	8	2026-09-29 02:07:18.482399+00
4def940f-754f-4359-a0bd-aab199ced407	df74c60c-0187-43c1-b1ef-9e0801c97929	Doble	489.05	3	2026-09-29 02:07:18.482399+00
e4a3a01c-fe4c-4891-8ed7-550a3dffb659	fe424b4d-1a41-4ac0-baec-7379e8561793	Single	335.62	15	2026-09-29 02:07:18.482399+00
34fab7ac-9bb8-4131-a9c9-6f41cffe648c	fe424b4d-1a41-4ac0-baec-7379e8561793	Doble	453.09	4	2026-09-29 02:07:18.482399+00
93ec9d42-8b27-4a7f-8152-a51e85ea2af4	fe424b4d-1a41-4ac0-baec-7379e8561793	Suite	604.12	2	2026-09-29 02:07:18.482399+00
778904d2-d327-48da-8484-dc93d2bbe315	826774eb-d295-4cc3-8c57-de622c4a72e4	Single	348.20	10	2026-09-29 02:07:18.482399+00
786b0f44-50fb-4bcb-a680-ca2c60126d5c	826774eb-d295-4cc3-8c57-de622c4a72e4	Doble	470.07	5	2026-09-29 02:07:18.482399+00
aa8718a2-7af3-445e-b3e8-4899e629807d	826774eb-d295-4cc3-8c57-de622c4a72e4	Suite	626.76	3	2026-09-29 02:07:18.482399+00
dab2ba56-b96f-4e83-8d88-a79ae2542ef5	4a0a1afd-700f-4d9a-8486-3dc740b61e13	Single	474.00	13	2026-09-29 02:07:18.482399+00
5bd384e6-5ed8-46c1-8683-5127d4080889	4a0a1afd-700f-4d9a-8486-3dc740b61e13	Doble	639.90	6	2026-09-29 02:07:18.482399+00
3653709a-70d7-49ea-88a6-d4248aa92a1a	4a0a1afd-700f-4d9a-8486-3dc740b61e13	Suite	853.20	1	2026-09-29 02:07:18.482399+00
fadbd6ea-eca2-45b8-860a-1e281d724fe2	70aab926-48e0-4a8f-af59-65f45be5379a	Single	225.45	15	2026-09-29 02:07:18.482399+00
40ab988a-d4ea-40e5-b0ee-75f75a06bf6e	70aab926-48e0-4a8f-af59-65f45be5379a	Doble	304.36	4	2026-09-29 02:07:18.483393+00
5cb613c7-6f17-4f61-aa2d-3a2e206ea207	70aab926-48e0-4a8f-af59-65f45be5379a	Suite	405.81	2	2026-09-29 02:07:18.483393+00
0a0ec145-a414-4aeb-aef4-a004862ad3a1	090bba9d-2e25-491f-815c-02896066e21a	Single	187.81	14	2026-09-29 02:07:18.483393+00
b60f4768-e0c7-4c1d-b3ac-381dc3b1b9f4	090bba9d-2e25-491f-815c-02896066e21a	Suite	338.06	2	2026-09-29 02:07:18.483393+00
daaabb2d-bf89-4554-8dd2-da7eec0c1630	e9abd547-7de4-4f14-addf-2aad0a97c2ad	Single	312.98	14	2026-09-29 02:07:18.483393+00
074cf53d-4e10-461d-8c94-9d8277af13ea	e9abd547-7de4-4f14-addf-2aad0a97c2ad	Doble	422.52	7	2026-09-29 02:07:18.483393+00
145afff9-f75e-4e77-9364-fa31cc07b6fc	e9abd547-7de4-4f14-addf-2aad0a97c2ad	Suite	563.36	2	2026-09-29 02:07:18.483393+00
a8c28e22-314c-49ff-91f2-e6acd8d4f470	8144a2d1-1861-4d04-9cc1-8c47709facc2	Single	479.46	9	2026-09-29 02:07:18.483393+00
7e0c4d72-388c-46ad-a4ed-8c76d7f497af	8144a2d1-1861-4d04-9cc1-8c47709facc2	Doble	647.27	6	2026-09-29 02:07:18.483393+00
37d95207-3c32-4a56-8ffa-5046f82d6ea2	8144a2d1-1861-4d04-9cc1-8c47709facc2	Suite	863.03	1	2026-09-29 02:07:18.483393+00
65717c72-1673-47a3-8ea1-2ac3625b0cc1	4fc6db99-78be-434d-a38f-d91e49b25875	Single	450.70	14	2026-09-29 02:07:18.483393+00
3736bf96-af93-4a1f-8211-52825f2b8e47	4fc6db99-78be-434d-a38f-d91e49b25875	Doble	608.45	3	2026-09-29 02:07:18.483393+00
5f45e373-d6e5-40d8-b1ad-1ec3ddb78f12	4fc6db99-78be-434d-a38f-d91e49b25875	Suite	811.26	1	2026-09-29 02:07:18.483393+00
a8e097fc-ece9-4c6b-a9f8-8e4af2b053b4	b7ada0ec-69e6-47ca-82a3-15ec9d926140	Single	312.98	8	2026-09-29 02:07:18.483393+00
5adbea22-b3e7-482e-89d3-7e1b4557d658	090bba9d-2e25-491f-815c-02896066e21a	Doble	253.54	5	2026-09-29 02:07:18.483393+00
a70bcb6e-1276-4f44-8d31-d765705a53d6	b7ada0ec-69e6-47ca-82a3-15ec9d926140	Doble	422.52	3	2026-09-29 02:07:18.483393+00
dfa3a2d2-05f6-4710-9bea-65d13b9fe42a	b7ada0ec-69e6-47ca-82a3-15ec9d926140	Suite	563.36	1	2026-09-29 02:07:18.483393+00
0f2930da-5f12-4946-979a-efb01085172f	e4f7010b-c53f-4d6b-8d29-e3ee30d9416c	Single	405.27	13	2026-09-29 02:07:18.483393+00
7e423c00-ddc0-4ebb-b90f-5b840b0c59f4	e4f7010b-c53f-4d6b-8d29-e3ee30d9416c	Doble	547.11	6	2026-09-29 02:07:18.483393+00
d1b7ed2a-5901-48af-8c86-9a43bd6da079	e4f7010b-c53f-4d6b-8d29-e3ee30d9416c	Suite	729.49	1	2026-09-29 02:07:18.483393+00
7cab1155-ba76-4d88-ba82-16490671b9d1	111ea045-68b2-4807-b823-9f2287d7d584	Single	3717.53	10	2026-09-29 02:07:47.924292+00
fca7ba4f-940c-40b8-a380-32a7fd52fc5b	111ea045-68b2-4807-b823-9f2287d7d584	Doble	5018.67	3	2026-09-29 02:07:47.924292+00
9bfd8d87-e0de-4555-8c49-02e7391d72a9	111ea045-68b2-4807-b823-9f2287d7d584	Suite	6691.55	1	2026-09-29 02:07:47.924292+00
2637e776-9156-4b8f-800f-2887dc831d4b	23281ed3-f095-455d-8e4f-dc818123c4c6	Single	2481.39	12	2026-09-29 02:07:47.924292+00
c12d106c-5736-4b99-ba2d-a0e48a3a5d8e	23281ed3-f095-455d-8e4f-dc818123c4c6	Doble	3349.88	7	2026-09-29 02:07:47.924292+00
4b287f9b-b398-4651-91ff-74dbaf3e5029	23281ed3-f095-455d-8e4f-dc818123c4c6	Suite	4466.50	2	2026-09-29 02:07:47.924292+00
80a3d18a-350c-4336-a1e0-f288321b2686	90426cae-0f58-4fbc-8b87-c1be182a21ce	Single	1645.62	9	2026-09-29 02:07:47.924292+00
4e97c306-7046-49dd-b81d-7f34f0bf7cb7	90426cae-0f58-4fbc-8b87-c1be182a21ce	Doble	2221.59	6	2026-09-29 02:07:47.924292+00
713fa09c-8588-4197-bb9b-edd1dc2f7d90	90426cae-0f58-4fbc-8b87-c1be182a21ce	Suite	2962.12	1	2026-09-29 02:07:47.924292+00
8c744260-c578-457d-b5c6-de4fa1677787	a42fc447-8bf1-4147-b836-b8f6b37b3fe7	Single	1027.65	9	2026-09-29 02:07:47.924292+00
19914a9f-16a0-423e-94d3-f13be34bb588	a42fc447-8bf1-4147-b836-b8f6b37b3fe7	Doble	1387.33	8	2026-09-29 02:07:47.924292+00
84145712-f019-4686-b9ab-f9ffd9a36fe5	00f05fc8-db6b-4492-a308-d157b4af1b0c	Single	2019.09	12	2026-09-29 02:07:47.924292+00
9210e71e-e275-481d-a714-4adad4c670d1	00f05fc8-db6b-4492-a308-d157b4af1b0c	Doble	2725.77	3	2026-09-29 02:07:47.924292+00
56c3f297-7753-456a-9c68-50774e9c000a	00f05fc8-db6b-4492-a308-d157b4af1b0c	Suite	3634.36	1	2026-09-29 02:07:47.924292+00
a0fc4aeb-8246-40a8-a52f-b18628cd1f8f	d2ce6b47-5fd6-4349-95ba-ee56b4d85d0f	Single	642.99	15	2026-09-29 02:07:47.924292+00
379175fa-64f4-4166-be4b-65566efab82c	d2ce6b47-5fd6-4349-95ba-ee56b4d85d0f	Doble	868.04	4	2026-09-29 02:07:47.924292+00
525546f0-f583-45c3-8a74-9201722a4942	d2ce6b47-5fd6-4349-95ba-ee56b4d85d0f	Suite	1157.38	2	2026-09-29 02:07:47.924292+00
f00bf40c-a321-466f-8ef4-5b9f2830334c	240b3e48-7ce4-4428-958b-76f139b3a5a6	Single	932.19	15	2026-09-29 02:07:47.924292+00
5a884957-f9e9-48cf-a66a-0c3173fc0f9b	240b3e48-7ce4-4428-958b-76f139b3a5a6	Doble	1258.46	8	2026-09-29 02:07:47.924292+00
0f3539bf-b870-4863-9f5b-893ba62e9254	240b3e48-7ce4-4428-958b-76f139b3a5a6	Suite	1677.94	3	2026-09-29 02:07:47.924292+00
c241adf1-48e7-4c6b-9040-dfd565699acb	0ff707e4-c063-4561-9570-1041971b81a2	Single	2605.55	11	2026-09-29 02:07:47.924292+00
ba62a796-25b9-4982-8549-2d4511770796	0ff707e4-c063-4561-9570-1041971b81a2	Doble	3517.49	8	2026-09-29 02:07:47.924292+00
758811fc-c93c-4db8-90b2-3325eeadefc2	0ff707e4-c063-4561-9570-1041971b81a2	Suite	4689.99	3	2026-09-29 02:07:47.924292+00
af1db668-f975-43ea-bfcb-bfee34db6f53	b2e576ae-c2a3-4989-a94e-10f5ab69a875	Single	1667.83	11	2026-09-29 02:07:47.924292+00
3ea54232-d030-4d5b-a6f6-73e5dcccd951	b2e576ae-c2a3-4989-a94e-10f5ab69a875	Doble	2251.57	4	2026-09-29 02:07:47.924292+00
9adb07b7-7b95-485e-b537-68a52a26972f	b2e576ae-c2a3-4989-a94e-10f5ab69a875	Suite	3002.09	2	2026-09-29 02:07:47.924292+00
6de82599-277e-4433-997b-0fc9e317ce40	ff4aa9a9-2571-417c-adab-6748c81169ee	Single	2271.79	14	2026-09-29 02:07:47.924292+00
2d0fbd7b-9770-4ebe-9958-4a334359c147	ff4aa9a9-2571-417c-adab-6748c81169ee	Doble	3066.92	5	2026-09-29 02:07:47.924292+00
f24a98d4-0e7c-4cbe-a766-093224ad6cd9	ff4aa9a9-2571-417c-adab-6748c81169ee	Suite	4089.22	3	2026-09-29 02:07:47.924292+00
b20e8eb0-dd75-4e54-b64d-1afa837050dc	f3ec8a5b-1cdc-4894-af9a-aab132bde771	Single	2906.07	9	2026-09-29 02:07:47.924292+00
7ba4ec69-0787-45bb-b186-b36ffafad0c3	f3ec8a5b-1cdc-4894-af9a-aab132bde771	Doble	3923.19	8	2026-09-29 02:07:47.924292+00
b7d33fb1-80e7-4565-9b9f-5282c8a50a2e	f3ec8a5b-1cdc-4894-af9a-aab132bde771	Suite	5230.93	3	2026-09-29 02:07:47.924292+00
01485906-090d-4259-8bed-fda9bb6b6beb	6face019-d73f-4b00-a2dd-ecbbca9ce7bf	Single	1035.38	13	2026-09-29 02:07:47.924292+00
8211c430-6cba-4e5f-9792-04103868ade3	6face019-d73f-4b00-a2dd-ecbbca9ce7bf	Doble	1397.76	6	2026-09-29 02:07:47.924292+00
a3406ff3-c4a1-40ba-973a-d668d9da76e9	6face019-d73f-4b00-a2dd-ecbbca9ce7bf	Suite	1863.68	1	2026-09-29 02:07:47.924292+00
1c9ea0fd-d564-49fa-9fb9-b58c5213a27a	8cebf864-2c18-4e47-8cff-a163b303272b	Single	1516.21	13	2026-09-29 02:07:47.924292+00
a6f4e34d-188b-466a-abcd-df3e7c466c5a	8cebf864-2c18-4e47-8cff-a163b303272b	Doble	2046.88	8	2026-09-29 02:07:47.924292+00
2719e54d-fc10-41ae-a638-79f1885f6e31	1e59c617-385d-4c69-a1ec-86cb0f98a2df	Single	3147.54	11	2026-09-29 02:07:47.924292+00
41074481-f788-4133-b861-f07b919878d4	1e59c617-385d-4c69-a1ec-86cb0f98a2df	Doble	4249.18	8	2026-09-29 02:07:47.924292+00
bfee798f-2fc6-4134-81a4-4749f6240ea9	1e59c617-385d-4c69-a1ec-86cb0f98a2df	Suite	5665.57	3	2026-09-29 02:07:47.924292+00
0795db8e-3502-424f-b7e5-b6f55485f47c	969cbab7-2f0b-4420-978c-ecd22fe21a45	Single	3338.47	8	2026-09-29 02:07:47.924292+00
fd4ae352-c223-477f-867b-551ddd39ed24	969cbab7-2f0b-4420-978c-ecd22fe21a45	Doble	4506.93	5	2026-09-29 02:07:47.924292+00
7551e48c-f665-46db-900d-c766f0d83c0e	969cbab7-2f0b-4420-978c-ecd22fe21a45	Suite	6009.25	3	2026-09-29 02:07:47.924292+00
5ab9dc9f-c4b5-4e27-ba53-3052856f7a82	47b7f42e-fd4e-47ed-b69c-ffa6e0ab467d	Single	1203.01	14	2026-09-29 02:07:47.924292+00
f6e4794f-cbd4-412f-aa39-03907292fe1a	47b7f42e-fd4e-47ed-b69c-ffa6e0ab467d	Doble	1624.06	5	2026-09-29 02:07:47.924292+00
6b7bbf31-b1c5-4e51-ad67-53ae43d5c8bb	42605f58-beff-4f65-9f02-0dd94ebad2ee	Single	4043.23	11	2026-09-29 02:07:47.924292+00
23ae9ae0-172b-4ea2-a809-726bd91a03c9	42605f58-beff-4f65-9f02-0dd94ebad2ee	Doble	5458.36	8	2026-09-29 02:07:47.924292+00
3501fae8-dd1b-4a91-ab23-f978c31b0ab5	42605f58-beff-4f65-9f02-0dd94ebad2ee	Suite	7277.81	3	2026-09-29 02:07:47.924292+00
a21b4066-5f16-44f1-a9bb-dafa81fd2cd9	59d7a719-f929-48f2-b812-c61e07798bb2	Single	3159.06	13	2026-09-29 02:07:47.924292+00
5d0da26d-9c3a-46d5-9f0c-ea83c15fc27f	59d7a719-f929-48f2-b812-c61e07798bb2	Doble	4264.73	8	2026-09-29 02:07:47.924292+00
ce8f5b58-4f13-483c-84f0-7ba495d02571	59d7a719-f929-48f2-b812-c61e07798bb2	Suite	5686.31	3	2026-09-29 02:07:47.924292+00
7c3b01ca-49b7-46ad-89f0-bc353e22aa31	c2f0f646-3f26-48ae-8822-62dfa7210b83	Single	2627.40	11	2026-09-29 02:07:47.924292+00
feeb938c-840d-4620-8e44-47fc5ea1653d	c2f0f646-3f26-48ae-8822-62dfa7210b83	Doble	3546.99	6	2026-09-29 02:07:47.924292+00
623c7f36-fdfe-407d-926c-4119bf28bd59	c2f0f646-3f26-48ae-8822-62dfa7210b83	Suite	4729.32	1	2026-09-29 02:07:47.924292+00
6cdd1c9d-cb40-4809-b777-144b2ab4bfeb	7a42e996-1eab-4460-a0a4-5f21c8da65d3	Single	4201.87	13	2026-09-29 02:07:47.924292+00
faf37c8f-2039-4ded-9e1d-96f7b088d030	7a42e996-1eab-4460-a0a4-5f21c8da65d3	Doble	5672.52	8	2026-09-29 02:07:47.924292+00
95575ab2-7523-459e-9dce-5dd0c4b464df	7a42e996-1eab-4460-a0a4-5f21c8da65d3	Suite	7563.37	3	2026-09-29 02:07:47.924292+00
9faf77d5-35c3-450e-87b1-a7ffd87e05d2	0e55b966-62be-48cd-bfe9-25a927c36b58	Single	6194.86	12	2026-09-29 02:08:16.753176+00
42dac049-d67c-49f7-8ab7-b78d6839f3a2	0e55b966-62be-48cd-bfe9-25a927c36b58	Doble	8363.06	3	2026-09-29 02:08:16.753176+00
bd9e7f1e-c3b6-4400-9f8a-58ccc22a04e1	7dfffb3c-298d-4d4b-8e20-adb5a4b1ec4f	Single	4379.56	10	2026-09-29 02:08:16.753176+00
c3ccf929-b360-4230-9f02-764c314bf506	7dfffb3c-298d-4d4b-8e20-adb5a4b1ec4f	Doble	5912.41	5	2026-09-29 02:08:16.753176+00
3cb56244-a6d9-4246-90f8-f242aea6e691	7dfffb3c-298d-4d4b-8e20-adb5a4b1ec4f	Suite	7883.21	3	2026-09-29 02:08:16.753176+00
6d85474f-be92-42df-9a87-33f98d29afd6	647ada86-1fcb-4616-b6e7-2d1306dedc1a	Single	902.44	12	2026-09-29 02:08:16.753176+00
178ca0a4-0bbf-4e7a-8ad9-749ff45d262e	647ada86-1fcb-4616-b6e7-2d1306dedc1a	Doble	1218.29	7	2026-09-29 02:08:16.753176+00
7d14ef1e-37a2-4256-834f-3591244db1b7	647ada86-1fcb-4616-b6e7-2d1306dedc1a	Suite	1624.39	2	2026-09-29 02:08:16.753176+00
344d5ce2-aa9e-447f-b319-772a32bf066d	b054da43-9086-48ef-8f46-b80e2e44a69f	Single	2907.01	15	2026-09-29 02:08:16.753176+00
0422006e-2aa4-4b39-a7d8-ef1d828d1252	b054da43-9086-48ef-8f46-b80e2e44a69f	Doble	3924.46	6	2026-09-29 02:08:16.753176+00
fc7ef024-e280-442c-b9f4-5eb19cf82370	b054da43-9086-48ef-8f46-b80e2e44a69f	Suite	5232.62	1	2026-09-29 02:08:16.753176+00
e614cc22-1af1-4671-ac33-a078f39279df	2b1494db-8526-4ebe-9336-b0ee425bbb73	Single	280.01	10	2026-09-29 02:08:16.753176+00
46d25815-7559-43a8-a882-348bfe15117b	2b1494db-8526-4ebe-9336-b0ee425bbb73	Doble	378.01	7	2026-09-29 02:08:16.753176+00
947b5f7a-1b6a-4660-bca0-9ecc15b087c8	70785d5c-b193-4bb1-996a-aa33421f8e0d	Single	280.01	15	2026-09-29 02:08:16.753176+00
ce0cc47e-c3b3-4fc8-98e3-8d4b46297bfc	70785d5c-b193-4bb1-996a-aa33421f8e0d	Doble	378.01	4	2026-09-29 02:08:16.753176+00
2fafc730-9f1a-4688-9e17-fc6b20b3b16f	fe271e6e-e8e0-47b9-9c33-aeb8a6b7bdca	Single	522.28	15	2026-09-29 02:08:16.753176+00
f52535f2-0178-46bc-b59f-2224f657d8fa	fe271e6e-e8e0-47b9-9c33-aeb8a6b7bdca	Doble	705.08	8	2026-09-29 02:08:16.753176+00
778ca2c8-8002-473b-9916-4cd2ef773540	d32fb4d3-e502-428d-8db7-924500c1232d	Doble	736.91	3	2026-09-29 02:08:16.753176+00
7f972bae-c59c-4115-af07-91c808d1079e	d32fb4d3-e502-428d-8db7-924500c1232d	Suite	982.55	1	2026-09-29 02:08:16.753176+00
2aa7a126-7c89-473f-b2c1-2db707c7fc84	90a0df6e-8359-42b9-bcea-bc2033c763d5	Single	452.55	11	2026-09-29 02:08:16.753176+00
9df91a21-0c5b-4d79-8f12-92be70b9aa85	90a0df6e-8359-42b9-bcea-bc2033c763d5	Doble	610.94	6	2026-09-29 02:08:16.753176+00
b19af376-ec07-4cfc-bfad-25d43b713c44	81d86b26-a9a1-4c2e-be65-1e6fdc7bddf1	Single	10409.39	13	2026-09-29 02:08:16.753176+00
c87634c9-52e6-4b1f-9c26-13eaf8d69582	81d86b26-a9a1-4c2e-be65-1e6fdc7bddf1	Suite	18736.90	2	2026-09-29 02:08:16.753176+00
60fa3ada-f77b-4a01-b01a-0f06db0ef1f1	54c42ccc-ad59-41ff-a696-6f1c76ce17b4	Single	3454.05	14	2026-09-29 02:08:16.753176+00
6b47be11-8c8c-458f-a6d2-81f63748321a	54c42ccc-ad59-41ff-a696-6f1c76ce17b4	Doble	4662.97	7	2026-09-29 02:08:16.753176+00
f25444b7-d630-4c29-b768-4588b5c74a01	54c42ccc-ad59-41ff-a696-6f1c76ce17b4	Suite	6217.29	2	2026-09-29 02:08:16.753176+00
75303987-ee5e-4f34-8889-ddf835f5e7ab	84e7e79a-abec-4f0e-9def-f734b103cde9	Single	174.17	14	2026-09-29 02:08:16.753176+00
52ae155d-c9ed-4859-b6dc-940d94dd5726	84e7e79a-abec-4f0e-9def-f734b103cde9	Doble	235.13	5	2026-09-29 02:08:16.753176+00
95c3863b-56b8-4f04-bc85-31fad7afeb0b	b4d64b94-887b-4887-bb24-0e0661902e16	Single	1081.56	14	2026-09-29 02:08:16.753176+00
513bcc68-3b2f-4d69-a5ed-e845de183213	b4d64b94-887b-4887-bb24-0e0661902e16	Doble	1460.11	3	2026-09-29 02:08:16.753176+00
019c1418-68c1-4c74-a014-1d5b48a945e5	b4d64b94-887b-4887-bb24-0e0661902e16	Suite	1946.81	1	2026-09-29 02:08:16.753176+00
76cf3c26-180b-4437-8412-0458a2b43b51	9183c817-3456-4674-a59d-99528b5a202a	Single	878.45	10	2026-09-29 02:08:16.753176+00
8461ce04-2945-40ce-b2c9-2e5812e0aaea	9183c817-3456-4674-a59d-99528b5a202a	Doble	1185.91	5	2026-09-29 02:08:16.753176+00
1803b65f-74be-4273-9566-3029923fb84e	9183c817-3456-4674-a59d-99528b5a202a	Suite	1581.21	3	2026-09-29 02:08:16.753176+00
d95114fa-6aef-4788-88fb-c8177cb6b466	5315df86-8c0c-45f8-a078-676ba7ee91f3	Single	433.51	14	2026-09-29 02:08:16.753176+00
9c6f1dc4-49ae-49f2-8cdf-86c1fa799074	5315df86-8c0c-45f8-a078-676ba7ee91f3	Doble	585.24	7	2026-09-29 02:08:16.753176+00
e16b48a6-158b-4716-913d-3c8b60862e0d	5315df86-8c0c-45f8-a078-676ba7ee91f3	Suite	780.32	2	2026-09-29 02:08:16.753176+00
32808563-696b-4464-9b87-d9ff527a84d9	a1c53a21-1539-4c9a-aabb-bdca190eb868	Single	550.68	12	2026-09-29 02:08:16.753176+00
a8dccb80-4a3d-4520-a4c2-71a094437fa1	a1c53a21-1539-4c9a-aabb-bdca190eb868	Doble	743.42	7	2026-09-29 02:08:16.753176+00
ef1e7ee9-8ad8-460c-a8c4-9aedfb55aa54	9f1b2899-bd0d-47dd-a9f5-2f7a0bc119f0	Single	3149.00	8	2026-09-29 02:08:16.753176+00
7c71d1d9-85df-4978-b143-0d82a0818595	9f1b2899-bd0d-47dd-a9f5-2f7a0bc119f0	Doble	4251.15	7	2026-09-29 02:08:16.753176+00
401e85dc-c541-4f02-bd7e-b9f3d37c597b	9f1b2899-bd0d-47dd-a9f5-2f7a0bc119f0	Suite	5668.20	2	2026-09-29 02:08:16.753176+00
5e5876ab-d71d-4161-9a0b-47050cdecf50	7643cef4-e952-48d4-ab81-0c707a2d526e	Single	4387.18	12	2026-09-29 02:08:16.753176+00
3c70b4e4-4252-495f-8598-19efd488005d	7643cef4-e952-48d4-ab81-0c707a2d526e	Doble	5922.69	7	2026-09-29 02:08:16.753176+00
4c76366a-3e84-4e63-9ffe-91d84f814ecd	c0175847-0df2-4b7f-91c3-06c53627f325	Single	2904.60	14	2026-09-29 02:08:16.753176+00
9add1ac1-a612-4fb4-a8e6-f416bda9fe31	c0175847-0df2-4b7f-91c3-06c53627f325	Doble	3921.21	7	2026-09-29 02:08:16.753176+00
5616bd6e-946b-40c5-8073-f50a91f523fe	c0175847-0df2-4b7f-91c3-06c53627f325	Suite	5228.28	2	2026-09-29 02:08:16.753176+00
78cee784-c4a0-4562-88f7-488d1ba74809	f2bac177-622f-46b9-8a49-3d85ea4fd1f2	Single	878.93	13	2026-09-29 02:08:44.30469+00
e0154d0d-922d-4947-b991-3bc4f76b4ef7	f2bac177-622f-46b9-8a49-3d85ea4fd1f2	Doble	1186.56	6	2026-09-29 02:08:44.30469+00
0d4c6c4f-4b62-4847-ac5b-67ea18aedf4f	f2bac177-622f-46b9-8a49-3d85ea4fd1f2	Suite	1582.07	1	2026-09-29 02:08:44.30469+00
6cff3008-9265-42ea-8f9b-46ddfb6fbcad	c2869f41-e3ee-4e9b-ac61-c564770e9385	Single	769.21	10	2026-09-29 02:08:44.30469+00
0dfb7c86-aade-4979-845b-a2394e06f328	c2869f41-e3ee-4e9b-ac61-c564770e9385	Doble	1038.43	3	2026-09-29 02:08:44.30469+00
3c988e90-8f6d-4eef-b2ba-f24d67858c7a	c2869f41-e3ee-4e9b-ac61-c564770e9385	Suite	1384.58	1	2026-09-29 02:08:44.30469+00
c64ae4a0-3e4d-4993-baac-1511f5e87325	a7679771-c3f5-4146-ab06-c5254b9cac4d	Single	863.81	10	2026-09-29 02:08:44.30469+00
277c5e47-d12e-465a-b5e7-604de839d73c	a7679771-c3f5-4146-ab06-c5254b9cac4d	Doble	1166.14	7	2026-09-29 02:08:44.30469+00
3ab1e953-6f69-45b4-a9c0-399a25c4dae4	a7679771-c3f5-4146-ab06-c5254b9cac4d	Suite	1554.86	2	2026-09-29 02:08:44.30469+00
b2400632-af17-4e7e-9550-e8adf862728c	baf5de96-47c6-4efd-a04a-4bb5ac3d1486	Single	1107.86	11	2026-09-29 02:08:44.30469+00
80c1488f-9e6f-4466-ac44-0bc86f951d81	baf5de96-47c6-4efd-a04a-4bb5ac3d1486	Doble	1495.61	6	2026-09-29 02:08:44.30469+00
2c885b66-6ea1-4f24-b3ab-ffa8cb1a6175	baf5de96-47c6-4efd-a04a-4bb5ac3d1486	Suite	1994.15	1	2026-09-29 02:08:44.30469+00
0cd15067-84f1-470c-9054-9c132dbaf5b7	d66a37d1-0c8a-4d7a-8e1e-9f9d03b837f9	Single	1693.93	8	2026-09-29 02:08:44.30469+00
9a5cdf31-78aa-486c-bd0e-5c6fb273cd70	d66a37d1-0c8a-4d7a-8e1e-9f9d03b837f9	Doble	2286.81	5	2026-09-29 02:08:44.30469+00
8c26f9fc-6a8c-42eb-a111-4f261f5b4d1c	d66a37d1-0c8a-4d7a-8e1e-9f9d03b837f9	Suite	3049.07	3	2026-09-29 02:08:44.30469+00
0ad2fc61-01e3-480c-999b-51a51a6cedb0	9f4fe377-2af4-4990-b703-18964953bf99	Single	736.49	13	2026-09-29 02:08:44.30469+00
f926d8c2-68f3-4cb1-ac9f-fa7e8ac4d258	9f4fe377-2af4-4990-b703-18964953bf99	Doble	994.26	6	2026-09-29 02:08:44.30469+00
916993ff-6cd8-4f8f-b585-67e6e1252833	9f4fe377-2af4-4990-b703-18964953bf99	Suite	1325.68	1	2026-09-29 02:08:44.30469+00
b7c94799-5bed-480d-955f-b2db778a0553	32576f48-5d1a-4899-a841-693e1ea24aea	Single	1399.16	13	2026-09-29 02:08:44.30469+00
0bf25991-497b-4cc0-a510-a32ed2d1deb4	32576f48-5d1a-4899-a841-693e1ea24aea	Doble	1888.87	6	2026-09-29 02:08:44.30469+00
442f21c8-5a62-4d8d-b9ae-54d7ac03d60f	32576f48-5d1a-4899-a841-693e1ea24aea	Suite	2518.49	1	2026-09-29 02:08:44.30469+00
97163080-2a40-4319-b55e-2e7ff11547be	5f577aea-560f-4bd1-8dec-52e3bd05b4c6	Single	1339.26	8	2026-09-29 02:08:44.30469+00
b7a1cd65-3111-4e4e-bfd9-2e4451aa0030	5f577aea-560f-4bd1-8dec-52e3bd05b4c6	Doble	1808.00	5	2026-09-29 02:08:44.30469+00
c8757e06-188d-4188-a024-6754fbb3602c	5f577aea-560f-4bd1-8dec-52e3bd05b4c6	Suite	2410.67	3	2026-09-29 02:08:44.30469+00
5f9b4900-8140-4a79-93f9-49b991b34fd2	7b3cc1fd-f911-44a1-b547-e7084d552bd8	Single	1893.34	10	2026-09-29 02:08:44.30469+00
aa6eceb8-edc5-4281-8e7f-60cd1fc7ab88	7b3cc1fd-f911-44a1-b547-e7084d552bd8	Doble	2556.01	5	2026-09-29 02:08:44.30469+00
31d2a0b5-f8a3-4f7a-ac3b-29df562aacdb	7b3cc1fd-f911-44a1-b547-e7084d552bd8	Suite	3408.01	3	2026-09-29 02:08:44.30469+00
74c55b1e-9fbe-4734-94e3-dd2d5a826d7d	9d10fe1a-ed85-47ac-9306-a475121f643d	Single	364.77	12	2026-09-29 02:08:44.30469+00
c47839a4-84d0-4c3a-8299-4bbc869186a5	9d10fe1a-ed85-47ac-9306-a475121f643d	Doble	492.44	3	2026-09-29 02:08:44.30469+00
a787d905-2fae-4133-a05d-3d2666186432	9d10fe1a-ed85-47ac-9306-a475121f643d	Suite	656.59	1	2026-09-29 02:08:44.30469+00
c39ebcee-6c6e-4d81-80e1-021e98a94fbf	ba1b800f-ebbf-4af3-b86f-5cb16c3b41e5	Single	921.31	15	2026-09-29 02:08:44.305689+00
d110b7d1-fd30-4a87-91d4-ac98daa0192c	ba1b800f-ebbf-4af3-b86f-5cb16c3b41e5	Doble	1243.77	4	2026-09-29 02:08:44.305689+00
cc3c9765-1e62-4f91-ad1c-d12e25285692	ba1b800f-ebbf-4af3-b86f-5cb16c3b41e5	Suite	1658.36	2	2026-09-29 02:08:44.305689+00
f77cebc8-2346-454f-a89c-1b9c6d1a12c7	1a2b3b5e-d930-43fa-bfd7-b9926ad389cf	Single	946.48	12	2026-09-29 02:08:44.305689+00
1aea292d-e8be-491d-95f9-721892de14bb	1a2b3b5e-d930-43fa-bfd7-b9926ad389cf	Doble	1277.75	7	2026-09-29 02:08:44.305689+00
e2898a03-fe4c-4326-b701-cf096000f595	1a2b3b5e-d930-43fa-bfd7-b9926ad389cf	Suite	1703.66	2	2026-09-29 02:08:44.305689+00
349977c3-679d-44cd-ac61-4432784b57e7	4cd832f7-1bc5-418b-b3c8-b05fba0a7c4b	Single	1076.94	14	2026-09-29 02:08:44.305689+00
a41cf4a8-5d92-44e3-a79b-3a4d2bd47b57	4cd832f7-1bc5-418b-b3c8-b05fba0a7c4b	Doble	1453.87	5	2026-09-29 02:08:44.305689+00
1194a640-c7e7-42f3-ac2e-891b1fea220a	4cd832f7-1bc5-418b-b3c8-b05fba0a7c4b	Suite	1938.49	3	2026-09-29 02:08:44.305689+00
0e9c492d-e9d3-44dc-9ecb-e7ebd4c748d7	2c7cce53-adc4-49da-8578-a3e9524ff1f7	Single	849.22	8	2026-09-29 02:08:44.305689+00
10e4f29b-2322-435f-957c-b599b832a35c	2c7cce53-adc4-49da-8578-a3e9524ff1f7	Doble	1146.45	7	2026-09-29 02:08:44.305689+00
87d3c9f9-2589-49df-be41-89b05786b044	2c7cce53-adc4-49da-8578-a3e9524ff1f7	Suite	1528.60	2	2026-09-29 02:08:44.305689+00
32bcd227-3011-4c89-bf6e-3707838dc5fc	42b91315-1757-4d8a-a6a6-8c0e39223c7e	Single	494.00	15	2026-09-29 02:08:44.305689+00
817dfd6c-33f1-49ef-b2e5-72f1b793ff9e	42b91315-1757-4d8a-a6a6-8c0e39223c7e	Doble	666.90	8	2026-09-29 02:08:44.305689+00
e9c1578f-a8c7-4367-ab38-a809930979cd	3a657909-e5bd-4fca-a351-7961c150e391	Single	460.65	14	2026-09-29 02:08:44.305689+00
efb35bce-ef56-44f5-a2d6-8244eca6d61e	3a657909-e5bd-4fca-a351-7961c150e391	Doble	621.88	7	2026-09-29 02:08:44.305689+00
df7f09f9-e72f-4b28-a7d2-63f175a84c0e	3a657909-e5bd-4fca-a351-7961c150e391	Suite	829.17	2	2026-09-29 02:08:44.305689+00
58dc7cac-54f5-4f33-95c7-542a3a4e5716	03fa35ea-f11c-4e5d-97a1-cc85e0b07577	Single	465.82	13	2026-09-29 02:08:44.305689+00
ee5db595-a8b9-43c4-8f96-84d2b6f1132b	03fa35ea-f11c-4e5d-97a1-cc85e0b07577	Doble	628.86	4	2026-09-29 02:08:44.305689+00
05fbc1e0-6445-4105-bc09-da9caccc012d	03fa35ea-f11c-4e5d-97a1-cc85e0b07577	Suite	838.48	2	2026-09-29 02:08:44.305689+00
bdbba8a2-d3aa-4f67-8349-b9a2a38255f8	cf44b738-bc53-492e-88eb-e19272880e6e	Single	1771.75	12	2026-09-29 02:08:44.305689+00
7714894e-d46b-4220-86c6-dd8d788bea6d	cf44b738-bc53-492e-88eb-e19272880e6e	Doble	2391.86	7	2026-09-29 02:08:44.305689+00
1fceea39-a111-47b0-9293-b5dfadb923b8	cf44b738-bc53-492e-88eb-e19272880e6e	Suite	3189.15	2	2026-09-29 02:08:44.305689+00
6196908c-19ad-4de6-a547-809285a30909	156438e3-d768-42e4-a901-3c645f07f5c4	Doble	463.37	4	2026-09-29 02:08:44.305689+00
3c9c32f4-f8de-4ac7-8ce6-9fc2f4162200	04e6d346-2267-49bc-a520-c5dc70a692aa	Single	327.72	12	2026-09-29 02:08:44.305689+00
2fd17eed-2343-4901-983f-ab7f8aa31f32	04e6d346-2267-49bc-a520-c5dc70a692aa	Doble	442.42	5	2026-09-29 02:08:44.305689+00
e195bf0a-2815-4204-9580-ab7b9b2415d5	04e6d346-2267-49bc-a520-c5dc70a692aa	Suite	589.90	3	2026-09-29 02:08:44.305689+00
4abe7096-0636-4c11-9609-1cc4b086db40	b2baf625-d977-4ff8-8017-de7fb3e87833	Single	1391.89	14	2026-09-29 02:09:14.045193+00
09b07fd7-8bb8-471f-9fb6-eddfe242643c	b2baf625-d977-4ff8-8017-de7fb3e87833	Doble	1879.05	3	2026-09-29 02:09:14.045193+00
dffd1b5b-4ee5-4796-9bd3-c4dea9aa9ab4	b2baf625-d977-4ff8-8017-de7fb3e87833	Suite	2505.40	1	2026-09-29 02:09:14.045193+00
53025d3e-40ea-48ba-9cd6-608144e71bbd	23dd7aad-921e-408e-ae6a-3083d692b6e3	Single	563.50	8	2026-09-29 02:09:14.045193+00
8050dad4-96ae-4c30-ab25-10424f4f94e2	23dd7aad-921e-408e-ae6a-3083d692b6e3	Doble	760.73	5	2026-09-29 02:09:14.045193+00
d0443ea4-faf8-4dfd-a813-680f87795e7d	ae8b0299-c920-438c-95bd-6cc3a8aaf71c	Single	6239.79	9	2026-09-29 02:09:14.045193+00
ca8e2ce4-caa4-4f4a-8f99-8b98722fd7f6	ae8b0299-c920-438c-95bd-6cc3a8aaf71c	Doble	8423.72	8	2026-09-29 02:09:14.045193+00
5d5fb845-f3e2-4ec5-8b49-92f2d58f7efe	cfb4235e-9f3e-48df-a1a3-1032ee9790e9	Single	9710.80	8	2026-09-29 02:09:14.045193+00
cae848a5-307f-43c3-9b22-c5594ca5fd3f	cfb4235e-9f3e-48df-a1a3-1032ee9790e9	Doble	13109.58	3	2026-09-29 02:09:14.045193+00
cd4a5ced-d98d-46f8-8d32-e31506c06cb4	ddebe28d-61d2-4ca0-8404-00b08376d4a9	Single	8877.19	13	2026-09-29 02:09:14.045193+00
eadfc6a7-ce10-407e-b6d8-e631158e9d80	ddebe28d-61d2-4ca0-8404-00b08376d4a9	Doble	11984.21	6	2026-09-29 02:09:14.045193+00
38c81fa4-beb0-4240-bb7a-39fdf7b3b95e	ddebe28d-61d2-4ca0-8404-00b08376d4a9	Suite	15978.94	1	2026-09-29 02:09:14.045193+00
78d7613b-c80f-44c5-90dd-911d98484022	3c298fef-4e7c-42a6-81d4-7e0fc50f7573	Single	1641.34	8	2026-09-29 02:09:14.045193+00
3b2f20c3-1e9b-4f67-b495-be3476dc229e	3c298fef-4e7c-42a6-81d4-7e0fc50f7573	Doble	2215.81	5	2026-09-29 02:09:14.045193+00
717723e6-0cb8-4929-972e-d870db8178e4	3c298fef-4e7c-42a6-81d4-7e0fc50f7573	Suite	2954.41	3	2026-09-29 02:09:14.045193+00
ab2c2193-f0ff-4a4e-8284-c7ea4acbf61e	eecf52f3-a147-47ef-b768-8f3a770e4503	Single	1119.01	8	2026-09-29 02:09:14.045193+00
8a69a19d-aa1f-446a-abe5-e8467c8688fd	eecf52f3-a147-47ef-b768-8f3a770e4503	Doble	1510.66	7	2026-09-29 02:09:14.045193+00
31e133ad-0dff-469d-a2fb-5329bc483be4	eecf52f3-a147-47ef-b768-8f3a770e4503	Suite	2014.22	2	2026-09-29 02:09:14.045193+00
4bb409d0-cd4a-4422-9c1d-dba97fddf22a	2b465bad-61f7-4d0d-ae32-6052384d295b	Single	491.63	11	2026-09-29 02:09:14.045193+00
19a872ed-37f3-4dc2-ae59-17faada83ae7	2b465bad-61f7-4d0d-ae32-6052384d295b	Doble	663.70	6	2026-09-29 02:09:14.045193+00
493b46e6-4475-4bf7-a257-92e9e76282e9	8f9fb51f-863f-4ee2-a197-b00f501b01b7	Single	551.53	12	2026-09-29 02:09:14.045193+00
44a07275-47f9-437a-81d9-1b3e2e9ebecf	8f9fb51f-863f-4ee2-a197-b00f501b01b7	Doble	744.57	7	2026-09-29 02:09:14.045193+00
ef49d621-a946-4e21-aae4-2332cf76b09e	48384a21-360e-41af-8c18-cf7c4093a984	Single	574.61	10	2026-09-29 02:09:14.045193+00
35d69515-8444-41a4-a7fc-dae20c5cb846	48384a21-360e-41af-8c18-cf7c4093a984	Doble	775.72	7	2026-09-29 02:09:14.045193+00
57acecd9-e4bf-4e6d-bc90-41127d8596e5	c80133d0-69af-4daf-8332-fc09fb93fc15	Single	783.77	9	2026-09-29 02:09:14.045193+00
2f8c6f07-c18a-4fc5-af5c-c3db47f6aace	c80133d0-69af-4daf-8332-fc09fb93fc15	Doble	1058.09	4	2026-09-29 02:09:14.045193+00
8db56fb8-058b-441d-9b60-4d7bd834346c	c80133d0-69af-4daf-8332-fc09fb93fc15	Suite	1410.79	2	2026-09-29 02:09:14.045193+00
1bb12453-187e-4d3c-8b51-19519e011e47	58b42130-4c66-4e4e-b29b-db2c131d535a	Single	810.44	14	2026-09-29 02:09:14.045193+00
5a6d3f0a-eb6c-4039-8730-87e8cf36b621	58b42130-4c66-4e4e-b29b-db2c131d535a	Doble	1094.09	5	2026-09-29 02:09:14.045193+00
40755d63-e36c-49cf-b2ec-33d9d89fc126	58b42130-4c66-4e4e-b29b-db2c131d535a	Suite	1458.79	3	2026-09-29 02:09:14.045193+00
e6659df3-8b2f-4b1a-8a2c-e618ef27ec35	e0774256-f7ca-4af6-887b-c8058156afba	Doble	793.26	3	2026-09-29 02:09:14.045193+00
6f979ab6-124e-45d9-9243-93a72f53a05b	1583afee-518b-4de2-9c5e-96b7f1b325c1	Single	1075.96	10	2026-09-29 02:09:14.045193+00
9d944c1d-ec2f-4a77-8d6c-c5bc0952473f	1583afee-518b-4de2-9c5e-96b7f1b325c1	Doble	1452.55	3	2026-09-29 02:09:14.045193+00
eef3893c-18c9-4127-85b1-fca90fd6f5c4	1583afee-518b-4de2-9c5e-96b7f1b325c1	Suite	1936.73	1	2026-09-29 02:09:14.045193+00
354f99aa-8570-439c-af41-5fd9b0216dbf	450ae1d4-80fb-4d06-8c12-24d5219f305d	Single	889.42	13	2026-09-29 02:09:14.045193+00
c401bbc1-78c8-46fd-b000-bc1e3335336b	450ae1d4-80fb-4d06-8c12-24d5219f305d	Doble	1200.72	4	2026-09-29 02:09:14.045193+00
6382c1c7-087b-48dc-9b24-38570779b9d7	450ae1d4-80fb-4d06-8c12-24d5219f305d	Suite	1600.96	2	2026-09-29 02:09:14.045193+00
eb5cc8e3-a3c6-4ad3-aba8-ab227b4ae149	c3ada705-8765-4228-9ee2-87dd7116a54c	Single	4357.28	10	2026-09-29 02:09:14.045193+00
46019f36-4f93-4f5e-a140-2f6863db0d32	c3ada705-8765-4228-9ee2-87dd7116a54c	Doble	5882.33	7	2026-09-29 02:09:14.045193+00
81944285-91d6-437c-bcc7-4361f5319112	c3ada705-8765-4228-9ee2-87dd7116a54c	Suite	7843.10	2	2026-09-29 02:09:14.045193+00
ba56a17e-8d00-43f3-98e3-8f2b20986eb1	9d059e99-f163-495d-9f9e-5f3c8ca18354	Single	1562.17	15	2026-09-29 02:09:14.045193+00
ff394f2e-f868-46ff-8689-c46f8656629b	9d059e99-f163-495d-9f9e-5f3c8ca18354	Doble	2108.93	4	2026-09-29 02:09:14.045193+00
c52b3f36-22b3-4995-b97d-19a1a292162d	e442513e-6515-493f-a035-cd61b2fce80e	Single	799.97	14	2026-09-29 02:09:14.045193+00
d86ff7bf-e9c2-4795-9512-89c63c4802cb	e442513e-6515-493f-a035-cd61b2fce80e	Doble	1079.96	3	2026-09-29 02:09:14.045193+00
72d587f2-b166-49e7-8cd1-2d52adb527e0	17d53846-a881-4036-9ab5-c6478226e586	Single	565.45	10	2026-09-29 02:09:14.045193+00
222c81a3-22fa-4ad7-9f63-b124bb4aae93	17d53846-a881-4036-9ab5-c6478226e586	Doble	763.36	7	2026-09-29 02:09:14.045193+00
1d548f5d-39a9-43af-b227-91951619ce54	4df68c2c-daef-40ff-b67f-518a1bfc2f7b	Single	628.70	8	2026-09-29 02:09:14.045193+00
4e30168c-0ea3-468e-abe1-7bed46db8335	4df68c2c-daef-40ff-b67f-518a1bfc2f7b	Doble	848.75	5	2026-09-29 02:09:14.045193+00
7c56d84f-e31b-44e3-b3ca-b7ea8899f841	a70925c9-82f2-48a7-9f74-fa7886d833eb	Single	2626.57	14	2026-09-29 02:09:42.093942+00
25b33228-db95-4685-86d6-cf4bc10dd0cc	a70925c9-82f2-48a7-9f74-fa7886d833eb	Doble	3545.87	3	2026-09-29 02:09:42.093942+00
9ebca96d-289e-4539-8949-96bf4c91407b	2a02016a-9359-4b24-bab8-6065b4e5d253	Single	1699.68	14	2026-09-29 02:09:42.093942+00
22f43627-1665-4069-a2ef-c5b6a8763b49	2a02016a-9359-4b24-bab8-6065b4e5d253	Doble	2294.57	3	2026-09-29 02:09:42.093942+00
37d7ee6d-34a6-429e-9f20-79e329e71ad9	651cdabb-e67b-43d9-9422-e28f36bb63c6	Single	1301.15	14	2026-09-29 02:09:42.093942+00
20b9246a-d421-45ab-b1de-d75bc4e43334	651cdabb-e67b-43d9-9422-e28f36bb63c6	Doble	1756.55	5	2026-09-29 02:09:42.093942+00
9c6454f3-c8ea-49a4-a001-a8e8bba221da	280489a2-838b-46e5-81bc-3313ac3629b6	Single	2333.50	12	2026-09-29 02:09:42.093942+00
ebc50274-6a90-4e0e-8764-bafd393306bc	280489a2-838b-46e5-81bc-3313ac3629b6	Doble	3150.23	3	2026-09-29 02:09:42.093942+00
611a56be-7c58-43d5-8a7e-eb169cc43fb7	7958ecde-4971-4236-a1e1-89cea5368c18	Single	2706.99	9	2026-09-29 02:09:42.093942+00
bfbd0e35-4b47-49a2-9960-c14981dd453a	7958ecde-4971-4236-a1e1-89cea5368c18	Doble	3654.44	8	2026-09-29 02:09:42.093942+00
b0293de4-907f-43d9-acd2-e51435aac870	8c0033c7-d1a8-466b-9010-be3c3bc0720c	Single	1368.23	9	2026-09-29 02:09:42.093942+00
4f7fa584-6776-4dc6-b2b9-411315d3f321	8c0033c7-d1a8-466b-9010-be3c3bc0720c	Doble	1847.11	6	2026-09-29 02:09:42.093942+00
f9da9985-b69e-4fa9-910e-b92de7b3bad4	8c0033c7-d1a8-466b-9010-be3c3bc0720c	Suite	2462.81	1	2026-09-29 02:09:42.093942+00
b2d6646d-e8d9-40a5-8a6e-14ab943a0cf3	bb3efaff-e27e-421b-8c3d-d425bb939511	Single	2331.33	8	2026-09-29 02:09:42.093942+00
6e11a51d-e07c-4b66-a55f-9179dd461793	bb3efaff-e27e-421b-8c3d-d425bb939511	Doble	3147.30	7	2026-09-29 02:09:42.093942+00
e7e3615b-6f9e-4eb8-bac8-9215ce8fa977	07f70890-804f-49ec-b967-7a593d8fbac1	Single	1424.75	15	2026-09-29 02:09:42.093942+00
d907742d-756b-4209-a81a-8f084bd3cbfc	07f70890-804f-49ec-b967-7a593d8fbac1	Doble	1923.41	6	2026-09-29 02:09:42.093942+00
61426d41-de7c-43c7-9d7e-eb29a1f646ac	07f70890-804f-49ec-b967-7a593d8fbac1	Suite	2564.55	1	2026-09-29 02:09:42.093942+00
ff79a46f-97b8-42a0-8898-ecd09767c874	7ce83da4-6ace-46f2-91a8-838bb7ce0448	Single	5131.41	11	2026-09-29 02:09:42.093942+00
6f5f516f-42d1-40e1-887e-76d000a7071c	7ce83da4-6ace-46f2-91a8-838bb7ce0448	Doble	6927.40	4	2026-09-29 02:09:42.093942+00
91c91fe4-e721-483e-8788-7365ab4aebd0	3526498a-4e83-4d2c-9732-a4f1ef0ad9b6	Single	2505.89	15	2026-09-29 02:09:42.093942+00
372de631-854d-4887-b997-de188a8a352a	3526498a-4e83-4d2c-9732-a4f1ef0ad9b6	Doble	3382.95	6	2026-09-29 02:09:42.093942+00
cd3b0075-e808-43bd-9751-ada3c0bb1f23	3526498a-4e83-4d2c-9732-a4f1ef0ad9b6	Suite	4510.60	1	2026-09-29 02:09:42.093942+00
c91204c9-9a82-4347-9792-ede297a75ca3	bc772722-749f-4c51-a215-e17dff4e92c6	Single	3461.21	14	2026-09-29 02:09:42.093942+00
d652546c-51e6-4023-94fa-5138f0a5ad29	bc772722-749f-4c51-a215-e17dff4e92c6	Doble	4672.63	3	2026-09-29 02:09:42.093942+00
d99d91a0-27c4-43b0-8947-cff9b1cb022e	bc772722-749f-4c51-a215-e17dff4e92c6	Suite	6230.18	1	2026-09-29 02:09:42.093942+00
ad8a2f9e-3ede-4d54-91b6-2ba6d8a6af69	a92b3c20-adc9-43e5-a981-17f6efddc16f	Single	2751.93	12	2026-09-29 02:09:42.093942+00
93eb36c3-6090-4d13-81c1-8aeb7d12a20b	a92b3c20-adc9-43e5-a981-17f6efddc16f	Doble	3715.11	7	2026-09-29 02:09:42.093942+00
2b6e4380-2d28-4440-a640-8adc2eae4d5b	da8ff546-e2a3-4a1b-83bd-bf2506452d83	Single	2117.05	15	2026-09-29 02:09:42.093942+00
dacd1ccf-609c-44bb-9680-da30d6b3bf4b	da8ff546-e2a3-4a1b-83bd-bf2506452d83	Doble	2858.02	6	2026-09-29 02:09:42.093942+00
bb8802f2-6f29-4e1e-81a8-b6953fd4a1f2	16c7eef4-93ce-4062-94bb-bd732b44dc7f	Single	3964.92	8	2026-09-29 02:09:42.093942+00
a1285333-33fd-49f6-a7ea-d9099226a42d	16c7eef4-93ce-4062-94bb-bd732b44dc7f	Doble	5352.64	7	2026-09-29 02:09:42.093942+00
7f2a18c5-596e-4331-9ee9-2af62cc65f2c	16c7eef4-93ce-4062-94bb-bd732b44dc7f	Suite	7136.86	2	2026-09-29 02:09:42.093942+00
86bc71c4-8893-4ffc-8162-6edfcdd0e55e	7681afa4-443a-4e88-86b3-dd2e1bc86aab	Single	3693.08	11	2026-09-29 02:09:42.093942+00
ad0c8d71-a202-456e-8a2f-7fb7f9abd053	7681afa4-443a-4e88-86b3-dd2e1bc86aab	Doble	4985.66	4	2026-09-29 02:09:42.093942+00
87dc4a91-c0a5-4a82-b82c-54a44740e5ef	9af93e9d-bfd0-4a1d-a16b-efd8134be1e3	Doble	3681.09	3	2026-09-29 02:09:42.093942+00
2799a950-009f-467e-af29-b9b69b34d4fa	9af93e9d-bfd0-4a1d-a16b-efd8134be1e3	Suite	4908.11	1	2026-09-29 02:09:42.093942+00
31543014-a8a1-4cd5-9924-1926f2c2916e	0a674c37-7929-407e-8e82-fce5379408d8	Single	2886.58	10	2026-09-29 02:09:42.093942+00
6ff77a9e-44fb-43aa-ab3a-0371ba7c671e	0a674c37-7929-407e-8e82-fce5379408d8	Doble	3896.88	7	2026-09-29 02:09:42.093942+00
fbcda1e7-a347-430b-9f3f-78cc59a2f47f	819ef41a-30cf-4ad2-b461-ecaf9c432150	Single	2021.75	14	2026-09-29 02:09:42.093942+00
1d7472aa-1ef0-45e4-8be9-4740d7ed96e4	819ef41a-30cf-4ad2-b461-ecaf9c432150	Doble	2729.36	5	2026-09-29 02:09:42.093942+00
202d0f6e-a1c6-459c-94b1-8dec609298a1	72536edc-118a-49ec-97e9-20855b76fe21	Single	3409.39	8	2026-09-29 02:09:42.093942+00
bd9b1a68-781d-4be4-9e01-9d1e6e532ae0	72536edc-118a-49ec-97e9-20855b76fe21	Doble	4602.68	7	2026-09-29 02:09:42.093942+00
7d0474bc-9b25-4043-a3de-fbe88d5996fe	9efdb11c-11cf-402e-b948-7c64ecff4a4e	Single	1757.18	11	2026-09-29 02:09:42.094949+00
413b3403-c1ef-4f03-8b56-3d5e506ed8c0	9efdb11c-11cf-402e-b948-7c64ecff4a4e	Doble	2372.19	6	2026-09-29 02:09:42.094949+00
5b3b1b23-51cd-492e-a602-e960e00463b8	43ed2e67-02ba-46a8-927a-49eed18d3750	Single	32122.62	8	2026-09-29 02:10:08.408592+00
ad978f8e-f4f4-4059-a55c-c09deb476cdb	43ed2e67-02ba-46a8-927a-49eed18d3750	Doble	43365.54	5	2026-09-29 02:10:08.408592+00
05f9527f-eada-47af-8353-b74d2f9df911	43ed2e67-02ba-46a8-927a-49eed18d3750	Suite	57820.72	3	2026-09-29 02:10:08.408592+00
0e1ba023-9ee1-4eda-b894-df8fceeca1fd	f972242b-3df9-4b23-b2cc-d930d49c9d4f	Single	17432.38	9	2026-09-29 02:10:08.408592+00
1a5b5637-483c-40cd-bc8b-f642f68d2613	f972242b-3df9-4b23-b2cc-d930d49c9d4f	Doble	23533.71	6	2026-09-29 02:10:08.408592+00
2222e863-dbc4-4bfc-b108-11bcef785640	f972242b-3df9-4b23-b2cc-d930d49c9d4f	Suite	31378.28	1	2026-09-29 02:10:08.408592+00
a697468e-a7c6-432e-bea5-01a99b85f97a	8b9a7372-75d6-4361-ac19-98aa4576c3e1	Single	35028.39	8	2026-09-29 02:10:08.408592+00
20dc7db3-e10d-4bc5-8f3c-454cddb0934e	8b9a7372-75d6-4361-ac19-98aa4576c3e1	Doble	47288.33	5	2026-09-29 02:10:08.408592+00
9b468d00-d492-4f09-95bd-8aba602ee4a8	327ec801-d65d-4b5f-b4df-db6ba9fb7fa5	Single	11475.06	13	2026-09-29 02:10:08.408592+00
f887665f-6742-468a-99f0-b757743e438b	327ec801-d65d-4b5f-b4df-db6ba9fb7fa5	Doble	15491.33	8	2026-09-29 02:10:08.408592+00
e4831e7b-7e94-49db-96e6-c67e84e1dac9	327ec801-d65d-4b5f-b4df-db6ba9fb7fa5	Suite	20655.11	3	2026-09-29 02:10:08.408592+00
1a5fbfac-07ec-4a39-a706-2cf8099fe055	3f6cafac-5660-47c7-8c9c-96210086fbfe	Single	16023.24	10	2026-09-29 02:10:08.408592+00
2cc09dcd-76dd-49e8-affd-33639045af07	3f6cafac-5660-47c7-8c9c-96210086fbfe	Doble	21631.37	3	2026-09-29 02:10:08.408592+00
53a873e6-7da2-4e1a-90a3-c13a4056769f	3f6cafac-5660-47c7-8c9c-96210086fbfe	Suite	28841.83	1	2026-09-29 02:10:08.408592+00
7ead683f-b758-463e-a61d-0649080139b9	8981fd17-6372-4dff-b284-b43271a01e9e	Single	13069.15	10	2026-09-29 02:10:08.408592+00
8f31ab20-a5f2-4585-852e-5f8e0c80d5f5	8981fd17-6372-4dff-b284-b43271a01e9e	Doble	17643.35	5	2026-09-29 02:10:08.408592+00
847847e4-3248-4c79-8d32-75ac1552ef3e	8981fd17-6372-4dff-b284-b43271a01e9e	Suite	23524.47	3	2026-09-29 02:10:08.408592+00
94b59393-884b-4860-9979-39112368c346	99fdd9b9-efa5-44b3-935f-e3dc8c42d4f0	Doble	22429.13	8	2026-09-29 02:10:08.408592+00
c39eb9bb-d037-4f61-9c3f-5759da7947a0	b2de0db1-c0cb-4651-9ac0-9163d1119eed	Single	16332.34	12	2026-09-29 02:10:08.408592+00
54ad414f-fbb6-47ac-9961-718378b1a97f	b2de0db1-c0cb-4651-9ac0-9163d1119eed	Doble	22048.66	5	2026-09-29 02:10:08.408592+00
8c68182b-a31c-4d2b-828a-b4d8091a6c9f	b2de0db1-c0cb-4651-9ac0-9163d1119eed	Suite	29398.21	3	2026-09-29 02:10:08.408592+00
596bd1f8-b1eb-4ac7-9f74-5675aed4bd77	5d89b23f-5aed-4af6-85c3-2448f5ba783e	Single	5500.59	14	2026-09-29 02:10:08.408592+00
16cbef12-7d75-43ca-b77c-398f056dcdd7	5d89b23f-5aed-4af6-85c3-2448f5ba783e	Doble	7425.80	3	2026-09-29 02:10:08.408592+00
c02220d1-881f-4848-83ac-fc10ebe91f22	c0cfdaaa-de88-4c58-9949-de41725598b7	Single	16705.08	11	2026-09-29 02:10:08.408592+00
45fc2029-017a-47ae-ab4a-58502eb46888	c0cfdaaa-de88-4c58-9949-de41725598b7	Doble	22551.86	4	2026-09-29 02:10:08.408592+00
65bdaa14-363f-4de7-857c-dc8e1a3d29eb	c0cfdaaa-de88-4c58-9949-de41725598b7	Suite	30069.14	2	2026-09-29 02:10:08.408592+00
7f158308-63c4-47f4-8ee1-81b8a91ec997	d7060517-9523-428f-aa9d-3499c0b09a34	Single	19887.55	8	2026-09-29 02:10:08.408592+00
277f5629-99c8-4758-9863-10436cb377b6	d7060517-9523-428f-aa9d-3499c0b09a34	Doble	26848.19	7	2026-09-29 02:10:08.408592+00
1c7a51eb-da06-42d0-b9cc-293a33193d89	d7060517-9523-428f-aa9d-3499c0b09a34	Suite	35797.59	2	2026-09-29 02:10:08.408592+00
8b2c8609-9565-4228-a9a3-01738454cb79	1c9fb8ac-53c1-4de3-87f5-4808ecb5e944	Single	3996.13	13	2026-09-29 02:10:08.408592+00
ab5da43e-241a-4b17-99bc-8f7586b534e5	1c9fb8ac-53c1-4de3-87f5-4808ecb5e944	Doble	5394.78	4	2026-09-29 02:10:08.408592+00
3aa28312-9619-48ea-bfe1-0f55b9386b8c	cab02c01-4fc6-4109-8c1f-50eb19e61802	Single	13329.97	15	2026-09-29 02:10:08.408592+00
ed605418-aefe-4048-846a-52d0fc92c222	cab02c01-4fc6-4109-8c1f-50eb19e61802	Doble	17995.46	4	2026-09-29 02:10:08.408592+00
481a65c2-d1db-4e91-a09f-8428987dcd0a	cab02c01-4fc6-4109-8c1f-50eb19e61802	Suite	23993.95	2	2026-09-29 02:10:08.408592+00
604808f7-24f7-453c-8d75-b3c918766768	39067adb-f720-434a-9c95-b6858fdfa847	Single	11609.88	13	2026-09-29 02:10:08.408592+00
05a11f6f-af6f-4627-ab89-8da0a30fc817	39067adb-f720-434a-9c95-b6858fdfa847	Doble	15673.34	6	2026-09-29 02:10:08.408592+00
9599912a-166c-4068-906c-3b7f30c08cbd	39067adb-f720-434a-9c95-b6858fdfa847	Suite	20897.78	1	2026-09-29 02:10:08.408592+00
4f79668b-6e0f-43a9-861d-8fc06b9e9ccf	85a3bc94-bfbd-48eb-8df7-635ff7bc2b7c	Single	91116.55	12	2026-09-29 02:10:08.408592+00
5481e85f-301d-46ff-97e0-0ff968b40d17	85a3bc94-bfbd-48eb-8df7-635ff7bc2b7c	Doble	123007.34	7	2026-09-29 02:10:08.408592+00
02bf197a-7c05-4a05-9e96-ac28e5e73533	85a3bc94-bfbd-48eb-8df7-635ff7bc2b7c	Suite	164009.79	2	2026-09-29 02:10:08.408592+00
5c0f55f0-aaaa-4f06-8179-60548b667860	bde4debf-6e09-4c1e-8003-00f0964e852c	Single	26421.30	12	2026-09-29 02:10:08.408592+00
420022ea-1e69-404d-9ac8-11aec4f052d7	bde4debf-6e09-4c1e-8003-00f0964e852c	Doble	35668.76	3	2026-09-29 02:10:08.408592+00
464e1cdb-71d5-4f9c-ad9c-3ee30d34d146	bde4debf-6e09-4c1e-8003-00f0964e852c	Suite	47558.34	1	2026-09-29 02:10:08.408592+00
de943f58-aa7c-4f28-bbc1-ac9b31e990e2	e251de01-56fb-46da-a16a-c21c53edc327	Single	6794.64	11	2026-09-29 02:10:08.408592+00
0f554169-2945-4aa3-827d-43add80b751c	e251de01-56fb-46da-a16a-c21c53edc327	Doble	9172.76	4	2026-09-29 02:10:08.408592+00
3e137690-0e27-4c44-834f-0f6d9802a7cb	e251de01-56fb-46da-a16a-c21c53edc327	Suite	12230.35	2	2026-09-29 02:10:08.408592+00
804b6976-484f-4364-97d6-3782565f555d	3e1d4211-1fdc-4d66-8277-e8bff55eacba	Single	8636.64	8	2026-09-29 02:10:08.408592+00
3170a568-951f-47bf-8bb8-db5e828557a3	3e1d4211-1fdc-4d66-8277-e8bff55eacba	Doble	11659.46	7	2026-09-29 02:10:08.408592+00
11bb1d58-b0d2-415f-a3fd-e5f56e958c80	7b32ba3a-1d82-433a-87ff-629cc2fd970f	Single	13709.53	9	2026-09-29 02:10:08.408592+00
75da8882-b332-43af-b531-d8cdc9025d92	7b32ba3a-1d82-433a-87ff-629cc2fd970f	Doble	18507.87	8	2026-09-29 02:10:08.408592+00
4add91f3-4213-4c10-9567-19c3c790c0e3	698f6a85-8c62-497d-833c-b6efa1b371c1	Single	9659.40	10	2026-09-29 02:10:08.408592+00
78194f4b-59c7-4dda-8bc1-322fe86249f4	698f6a85-8c62-497d-833c-b6efa1b371c1	Doble	13040.19	3	2026-09-29 02:10:08.408592+00
8f0a3502-2541-45c5-94e9-13abdc327c05	972f3ce5-45f8-4ab7-b166-863449fc7b80	Single	2197.80	15	2026-09-29 02:10:37.277645+00
c9e512c7-ba13-4286-b840-9e52a880f26e	972f3ce5-45f8-4ab7-b166-863449fc7b80	Doble	2967.03	4	2026-09-29 02:10:37.277645+00
8337f3c6-5178-46f8-8925-1fa39d3e1347	972f3ce5-45f8-4ab7-b166-863449fc7b80	Suite	3956.04	2	2026-09-29 02:10:37.277645+00
17f0f0a8-aa44-4a61-a48b-17cf5ca850a8	67827982-bb75-4080-810d-44b08718fcb7	Single	984.12	10	2026-09-29 02:10:37.277645+00
3ed5ea47-a392-43d4-95e3-eb6365ba3aa4	67827982-bb75-4080-810d-44b08718fcb7	Doble	1328.56	3	2026-09-29 02:10:37.277645+00
f3af61c6-7994-4e67-8e2d-4ea28e36f427	67827982-bb75-4080-810d-44b08718fcb7	Suite	1771.42	1	2026-09-29 02:10:37.277645+00
14ac8ef5-0e59-414e-b07c-618fdb76ebc5	29b12bef-75a3-4bec-a2b9-c86806f4dda0	Single	1368.23	14	2026-09-29 02:10:37.277645+00
085160d4-e013-4f0a-812f-17b34c98264d	29b12bef-75a3-4bec-a2b9-c86806f4dda0	Doble	1847.11	7	2026-09-29 02:10:37.277645+00
48ee0132-64be-490c-87ca-64ba7d460374	f882742b-daab-47ad-b4a5-6970acfc0fda	Single	1279.59	12	2026-09-29 02:10:37.277645+00
23b4e61a-4ef9-4e6b-9c5e-c890e658df34	f882742b-daab-47ad-b4a5-6970acfc0fda	Doble	1727.45	3	2026-09-29 02:10:37.277645+00
772a4aed-3d58-4bd5-9017-15a2484401fa	f882742b-daab-47ad-b4a5-6970acfc0fda	Suite	2303.26	1	2026-09-29 02:10:37.277645+00
966a9e08-bb9f-4d3e-af18-f8098af19da5	ec0f6e47-1013-4566-96a0-804bc019395d	Single	1690.96	15	2026-09-29 02:10:37.277645+00
ade751a3-1656-4980-877e-844b5f069faa	ec0f6e47-1013-4566-96a0-804bc019395d	Doble	2282.80	6	2026-09-29 02:10:37.277645+00
3a465841-5c2b-4146-9208-1550f3387663	ec0f6e47-1013-4566-96a0-804bc019395d	Suite	3043.73	1	2026-09-29 02:10:37.277645+00
54557bf3-2c60-49b1-9597-7111823754ab	92ed5518-6e23-4844-bc38-103326866c78	Single	3086.46	15	2026-09-29 02:10:37.277645+00
8a7f93b0-486c-425d-9cfd-990fcb805295	92ed5518-6e23-4844-bc38-103326866c78	Doble	4166.72	6	2026-09-29 02:10:37.277645+00
d888a867-3953-4a00-87aa-addc5a6f5c99	92ed5518-6e23-4844-bc38-103326866c78	Suite	5555.63	1	2026-09-29 02:10:37.277645+00
f1298a11-214e-4ba8-8911-18abe8c7bec6	710fa1be-cf7d-455c-8ef3-7bcb71467d67	Single	2220.53	9	2026-09-29 02:10:37.277645+00
6518ab20-02f2-4b44-a2a0-5dad1f22ee27	710fa1be-cf7d-455c-8ef3-7bcb71467d67	Doble	2997.72	8	2026-09-29 02:10:37.277645+00
e27ada7a-467c-4717-acda-03e4c8d7121b	710fa1be-cf7d-455c-8ef3-7bcb71467d67	Suite	3996.95	3	2026-09-29 02:10:37.277645+00
f2e5bb54-d19e-4a1f-8d75-11226d56c5c1	682bb9ed-988e-4bd2-b4af-f7b9bf63ca84	Single	1325.04	8	2026-09-29 02:10:37.278613+00
96821bd6-072c-4723-b37a-1d4a4e61dfc0	682bb9ed-988e-4bd2-b4af-f7b9bf63ca84	Doble	1788.80	5	2026-09-29 02:10:37.278613+00
96a010d7-5d2c-4acf-8b7e-7ddaa91f9e04	56a593aa-fb9b-4083-82d2-76a86f1ab16a	Single	3191.01	9	2026-09-29 02:10:37.278613+00
3f6d3147-4d44-4f3e-bd05-157a3c3eef07	56a593aa-fb9b-4083-82d2-76a86f1ab16a	Doble	4307.86	8	2026-09-29 02:10:37.278613+00
50f8b74c-17a6-4def-8136-38d7b1406385	56a593aa-fb9b-4083-82d2-76a86f1ab16a	Suite	5743.82	3	2026-09-29 02:10:37.278613+00
6f6ca089-b263-466f-b4fd-34ea10583713	97c2366c-9446-4840-a745-9e9c154342fd	Single	2045.52	9	2026-09-29 02:10:37.278613+00
15f447f8-6aa6-4b5d-8905-f017d42db036	97c2366c-9446-4840-a745-9e9c154342fd	Doble	2761.45	4	2026-09-29 02:10:37.278613+00
531a9b9d-f314-4425-9e54-9233415d31c0	97c2366c-9446-4840-a745-9e9c154342fd	Suite	3681.94	2	2026-09-29 02:10:37.278613+00
8cd5089c-880c-4d43-a035-8376ab54ff0d	034c780e-92be-4d11-b515-99d6002468f3	Single	2063.70	8	2026-09-29 02:10:37.278613+00
64bdbaa5-800b-43eb-812f-1add48712d46	034c780e-92be-4d11-b515-99d6002468f3	Doble	2786.00	3	2026-09-29 02:10:37.278613+00
76ef0342-9772-4de5-a8fc-5921aae20de1	034c780e-92be-4d11-b515-99d6002468f3	Suite	3714.66	1	2026-09-29 02:10:37.278613+00
cb21f510-4997-4a87-a638-925e2c5d8366	6e3fafe9-af5c-4d46-99dc-b5ff5441d958	Single	1026.08	11	2026-09-29 02:10:37.278613+00
d45830db-2284-49ee-a21c-a436f96d9fc8	6e3fafe9-af5c-4d46-99dc-b5ff5441d958	Doble	1385.21	8	2026-09-29 02:10:37.278613+00
1b518dba-eddb-4903-b0f3-6730e7e3411e	99fdd9b9-efa5-44b3-935f-e3dc8c42d4f0	Single	16614.17	14	2026-09-29 02:10:08.408592+00
5e06858c-4664-4364-8a0f-9caff7b85875	57e59084-1668-4504-915d-2b86cdc03f9e	Single	1756.87	15	2026-09-29 02:10:37.278613+00
97b9098e-c9ac-4c11-9bbe-2b2b3ecca8f6	57e59084-1668-4504-915d-2b86cdc03f9e	Doble	2371.77	6	2026-09-29 02:10:37.278613+00
a8ca1a14-6765-4a62-aac5-ab04c8d5a18a	57e59084-1668-4504-915d-2b86cdc03f9e	Suite	3162.37	1	2026-09-29 02:10:37.278613+00
612c6e87-de32-4a2a-84b8-3ef132517c0c	654e14df-bac6-4db5-96fb-cc81cca21630	Single	1945.52	8	2026-09-29 02:10:37.278613+00
666703d1-5987-4150-bde2-90c31862df42	654e14df-bac6-4db5-96fb-cc81cca21630	Doble	2626.45	5	2026-09-29 02:10:37.278613+00
21befbea-7ce0-43e5-8aac-4f2331fa017d	e3850100-b50e-4b5c-b505-340a5c606e83	Single	2159.16	15	2026-09-29 02:10:37.278613+00
9d21d19f-b79f-40a1-b6d6-545effe39b47	e3850100-b50e-4b5c-b505-340a5c606e83	Doble	2914.87	6	2026-09-29 02:10:37.278613+00
5628d497-d692-44fd-b06a-34d2091197ab	e3850100-b50e-4b5c-b505-340a5c606e83	Suite	3886.49	1	2026-09-29 02:10:37.278613+00
2267def0-ce37-4f67-9cf2-2decdbe1c8bf	1951f164-f46e-477a-bf8c-7bfcf891c089	Single	1836.42	9	2026-09-29 02:10:37.278613+00
61908660-7fde-4303-b09a-ad23bc43f87e	1951f164-f46e-477a-bf8c-7bfcf891c089	Doble	2479.17	6	2026-09-29 02:10:37.278613+00
e96c9b40-7758-41fa-84fd-0a0da5a663a2	1951f164-f46e-477a-bf8c-7bfcf891c089	Suite	3305.56	1	2026-09-29 02:10:37.278613+00
2fb7d451-e807-4f16-a199-052c9c7b9133	ec762ed0-31ff-4fd9-b93f-25d28147a250	Single	2081.88	9	2026-09-29 02:10:37.278613+00
52c858ba-a2b9-402c-83ed-4bbb3625e807	ec762ed0-31ff-4fd9-b93f-25d28147a250	Suite	3747.38	3	2026-09-29 02:10:37.278613+00
e9916421-99c7-40ef-8410-72736d9b8da6	618b0b47-6974-45b0-820d-fb35dc888ffe	Single	1900.06	13	2026-09-29 02:10:37.278613+00
306f9ef9-f671-451a-9eb9-fecaca03eb07	618b0b47-6974-45b0-820d-fb35dc888ffe	Doble	2565.08	6	2026-09-29 02:10:37.278613+00
1cc3966f-fee2-4ad7-922b-8ed36cefe4c5	618b0b47-6974-45b0-820d-fb35dc888ffe	Suite	3420.11	1	2026-09-29 02:10:37.278613+00
28ec162a-6c70-4001-84ad-f7137057b8ef	a86f2230-7db0-458b-a137-6cf0ee1829e0	Single	2063.70	8	2026-09-29 02:10:37.278613+00
3a8a1efe-0cfe-43b6-a248-bc495f861f06	a86f2230-7db0-458b-a137-6cf0ee1829e0	Doble	2786.00	3	2026-09-29 02:10:37.278613+00
adeaee78-2925-43b7-b56a-4db3e82b22fe	a86f2230-7db0-458b-a137-6cf0ee1829e0	Suite	3714.66	1	2026-09-29 02:10:37.278613+00
f2a9819b-36c3-46ea-b601-dc1ec70fa9fc	6939aec9-9698-4967-af77-493bd62c87de	Single	2063.70	10	2026-09-29 02:10:37.278613+00
0156a246-2467-4e8c-9775-1bb623153ef8	6939aec9-9698-4967-af77-493bd62c87de	Doble	2786.00	7	2026-09-29 02:10:37.278613+00
e8940a4f-dc6e-498c-bbe4-f56ea28ea92d	6939aec9-9698-4967-af77-493bd62c87de	Suite	3714.66	2	2026-09-29 02:10:37.278613+00
571dc5ee-d802-4bd7-9690-6ac555cd3636	3a34d79b-6af7-42b5-bb48-84ab6dc82d4d	Single	2384.91	12	2026-09-29 02:11:06.47381+00
8f2d4ef6-a901-4d2e-acd6-4293515bd718	3a34d79b-6af7-42b5-bb48-84ab6dc82d4d	Doble	3219.63	3	2026-09-29 02:11:06.47381+00
d97a8dfb-2f56-4a12-8409-815f89687770	3a34d79b-6af7-42b5-bb48-84ab6dc82d4d	Suite	4292.84	1	2026-09-29 02:11:06.47381+00
50348a43-614f-439a-b591-acef6e1a9d5d	e485715d-795e-407a-8a88-83bc1ba098e5	Single	2943.77	10	2026-09-29 02:11:06.47381+00
638899c5-017a-4090-8787-b232332cc0f2	e485715d-795e-407a-8a88-83bc1ba098e5	Doble	3974.09	3	2026-09-29 02:11:06.47381+00
09a1b02c-91e2-4558-a5e8-81b1bf196ced	e485715d-795e-407a-8a88-83bc1ba098e5	Suite	5298.79	1	2026-09-29 02:11:06.47381+00
e82003b9-91c0-455e-9997-80414a7e3bc9	60037839-14b5-4d8f-b0ae-ffd850f54f62	Doble	5008.31	3	2026-09-29 02:11:06.47381+00
34dfcdf0-9cde-485e-b0eb-e41caa660222	60037839-14b5-4d8f-b0ae-ffd850f54f62	Suite	6677.75	1	2026-09-29 02:11:06.47381+00
429c12c4-3f07-41b9-8383-1de6ac142856	899d1e2e-e7db-4339-ad00-e4bb46c70e30	Single	3462.53	13	2026-09-29 02:11:06.47381+00
284d96c3-c587-45bd-ab88-8b071a895a1f	899d1e2e-e7db-4339-ad00-e4bb46c70e30	Doble	4674.42	6	2026-09-29 02:11:06.47381+00
5e8452cb-391f-4a7c-83c1-d96dc9155d78	899d1e2e-e7db-4339-ad00-e4bb46c70e30	Suite	6232.55	1	2026-09-29 02:11:06.47381+00
4ff97f98-4469-4f41-8265-c3d20285064a	74e79d04-ece7-4724-a436-f4219462ff59	Single	4239.84	14	2026-09-29 02:11:06.47381+00
e5d26106-662f-4fa0-b4cb-4aa1d1d21cc3	74e79d04-ece7-4724-a436-f4219462ff59	Doble	5723.78	3	2026-09-29 02:11:06.47381+00
4583239e-ec2e-4745-b0ac-cd5e6f18e6bb	74e79d04-ece7-4724-a436-f4219462ff59	Suite	7631.71	1	2026-09-29 02:11:06.47381+00
313d6eb7-cd8d-4fde-8d28-f5d3e9efc966	8cdaf5b0-4772-4ac3-8e43-bd4a175dacd0	Single	6439.26	14	2026-09-29 02:11:06.47381+00
7a21c855-c3c4-473c-9b03-99dafdf6f11c	8cdaf5b0-4772-4ac3-8e43-bd4a175dacd0	Doble	8693.00	5	2026-09-29 02:11:06.47381+00
d38b061f-aff7-464c-899e-d917674f49c2	8cdaf5b0-4772-4ac3-8e43-bd4a175dacd0	Suite	11590.67	3	2026-09-29 02:11:06.47381+00
423496c3-7adc-423d-b266-197f040ac7cb	18195428-c7d5-4bab-b944-838717930dd9	Single	4139.05	10	2026-09-29 02:11:06.47381+00
b0b17d4e-367c-4cb6-b92e-f3b4bd9d063b	18195428-c7d5-4bab-b944-838717930dd9	Doble	5587.72	7	2026-09-29 02:11:06.47381+00
2daa9331-0d9a-471a-9fd9-1bb0e198ffbf	bf1bec9a-38d0-4e88-9652-f119f1d455a0	Single	6492.26	8	2026-09-29 02:11:06.47381+00
28cb1d69-24ee-447b-874e-4e9893a06566	bf1bec9a-38d0-4e88-9652-f119f1d455a0	Doble	8764.55	3	2026-09-29 02:11:06.47381+00
033e9d07-adf7-4872-abc9-4f2fa573e9f9	bf1bec9a-38d0-4e88-9652-f119f1d455a0	Suite	11686.07	1	2026-09-29 02:11:06.47381+00
c82981f1-47e0-46e0-8cd2-52e6496cf691	6fc1b1e5-93fb-46d0-b61f-d93894f5ed0d	Single	5578.04	8	2026-09-29 02:11:06.47381+00
b8f18310-3cef-483c-92a8-7d29c6291b7f	6fc1b1e5-93fb-46d0-b61f-d93894f5ed0d	Doble	7530.35	3	2026-09-29 02:11:06.47381+00
804a677c-aead-49d7-87da-20c2f9dbc07e	6fc1b1e5-93fb-46d0-b61f-d93894f5ed0d	Suite	10040.47	1	2026-09-29 02:11:06.47381+00
ae7a1e00-0683-43ef-9632-3781465a2671	cacd8fef-af50-45d3-b2fe-6b89dcdfca8a	Single	4621.87	14	2026-09-29 02:11:06.47381+00
ec52653a-7d57-4e3d-9175-ce3ed5ffe134	cacd8fef-af50-45d3-b2fe-6b89dcdfca8a	Doble	6239.52	5	2026-09-29 02:11:06.47381+00
ce144051-bf38-46f0-8239-cae88aeea1d0	ec8c027e-684c-45d0-a6fd-48827dd7bd9e	Single	2551.30	13	2026-09-29 02:11:06.47381+00
47087259-da14-409e-bc5a-bfc5ac3b3605	ec8c027e-684c-45d0-a6fd-48827dd7bd9e	Doble	3444.26	4	2026-09-29 02:11:06.47381+00
4867dd7d-905b-4329-8143-6005ed65ad4c	8ffbb9f1-1768-4453-a90f-cf3dfd14632d	Single	1462.23	9	2026-09-29 02:11:06.47381+00
74ffbac3-7f67-44bd-9e2a-d14d887fe100	8ffbb9f1-1768-4453-a90f-cf3dfd14632d	Doble	1974.01	8	2026-09-29 02:11:06.47381+00
3bc2ef02-effe-4c36-a6ef-ed88fee9c6be	3c925b74-31b9-4469-b44f-814044db2b17	Single	6973.48	8	2026-09-29 02:11:06.47381+00
7e6e877a-9c9c-4467-afd0-68df46e7f1c8	3c925b74-31b9-4469-b44f-814044db2b17	Doble	9414.20	3	2026-09-29 02:11:06.47381+00
72c4de77-4ec4-4847-bfe7-2eb445c55f6f	3c925b74-31b9-4469-b44f-814044db2b17	Suite	12552.26	1	2026-09-29 02:11:06.47381+00
daf402b5-0ea7-4173-ac60-f45d28a859a1	5f5687b2-4c65-4ca0-b6f1-eb42865bdbd3	Single	8149.82	9	2026-09-29 02:11:06.47381+00
afe21ea1-9a29-4922-9571-30d7ba4ef90a	5f5687b2-4c65-4ca0-b6f1-eb42865bdbd3	Doble	11002.26	8	2026-09-29 02:11:06.47381+00
d51a501e-9128-4cc3-b631-a6fb6c87b815	5f5687b2-4c65-4ca0-b6f1-eb42865bdbd3	Suite	14669.68	3	2026-09-29 02:11:06.47381+00
50f50d26-da52-4122-b52a-3bc061c16208	cf1c91cb-c062-4e5b-8bc7-e7579933bb6e	Single	6052.88	11	2026-09-29 02:11:06.47381+00
57dedbee-421a-4a39-a928-96bd749bc4b8	cf1c91cb-c062-4e5b-8bc7-e7579933bb6e	Doble	8171.39	6	2026-09-29 02:11:06.47381+00
17c0d2c6-0b1f-4f04-a597-ff0d58393573	cf1c91cb-c062-4e5b-8bc7-e7579933bb6e	Suite	10895.18	1	2026-09-29 02:11:06.47381+00
34e9a316-4ead-4b3f-b00b-9347b7bbb759	454b527c-ec68-4bc2-81ec-7e345d47f072	Single	1298.45	12	2026-09-29 02:11:06.47381+00
2d0fcf81-10d0-4492-a368-2b86fcc28b33	454b527c-ec68-4bc2-81ec-7e345d47f072	Doble	1752.91	7	2026-09-29 02:11:06.47381+00
eefc825d-22b8-424b-b9a4-313b83725068	9b6687fe-9bfd-4103-af9b-a2aa474e41a8	Single	3043.54	12	2026-09-29 02:11:06.47381+00
9789fe57-23d3-4e8c-88d8-933a6c1c91b2	9b6687fe-9bfd-4103-af9b-a2aa474e41a8	Doble	4108.78	5	2026-09-29 02:11:06.47381+00
5e805880-3b13-42a0-808f-44085fd54419	9b6687fe-9bfd-4103-af9b-a2aa474e41a8	Suite	5478.37	3	2026-09-29 02:11:06.47381+00
a823a038-2713-401b-a27e-00835f7a42bb	77edc8ae-2fed-439d-b3ab-25f5305174b9	Single	7697.96	12	2026-09-29 02:11:06.47381+00
963f40a0-85ae-4e48-8e6f-fced392edc28	77edc8ae-2fed-439d-b3ab-25f5305174b9	Doble	10392.25	5	2026-09-29 02:11:06.47381+00
c2775512-f52a-4bc5-a869-c83f601223b3	77edc8ae-2fed-439d-b3ab-25f5305174b9	Suite	13856.33	3	2026-09-29 02:11:06.47481+00
9d354f71-e5ff-4d01-b7ab-a0e3fb367b1d	5b774c2c-cc54-4083-9359-8b934fbd6b39	Single	7209.05	8	2026-09-29 02:11:06.47481+00
758de714-889d-444b-8dcc-7db1eadfb77b	5b774c2c-cc54-4083-9359-8b934fbd6b39	Doble	9732.22	3	2026-09-29 02:11:06.47481+00
b789df71-6fbe-439f-b55d-63c079fa58d3	5b774c2c-cc54-4083-9359-8b934fbd6b39	Suite	12976.29	1	2026-09-29 02:11:06.47481+00
d619be6f-c28c-4511-b0aa-741e48eef0de	e1fd4f6d-e8fa-43f5-bf00-b9b1fe73e1b9	Single	1808.56	15	2026-09-29 02:11:06.47481+00
9caea0ff-2b08-498f-9f51-061801a73b06	e1fd4f6d-e8fa-43f5-bf00-b9b1fe73e1b9	Doble	2441.56	4	2026-09-29 02:11:06.47481+00
9ee1c2a9-adca-423c-b023-b316c0960db2	e1fd4f6d-e8fa-43f5-bf00-b9b1fe73e1b9	Suite	3255.41	2	2026-09-29 02:11:06.47481+00
fcd83fa7-3dbb-471b-a27e-e82ea344cad4	970c9422-606a-4220-80af-7715a1030e7f	Doble	832.26	4	2026-09-29 02:04:00.210126+00
6e38b023-ee10-49be-9b7f-1cd1183fcd0c	848d9a5d-6e98-40df-90a0-8849414fadf2	Doble	2114.59	5	2026-09-29 02:04:00.210126+00
0a894993-55dd-47b9-b685-017100465ca6	59d8698e-2c46-4ef5-9c65-8596ca779844	Single	462.86	7	2026-09-29 02:06:49.749091+00
bc0f0c9f-df9b-42b5-9645-05e21796c290	d32fb4d3-e502-428d-8db7-924500c1232d	Single	545.86	12	2026-09-29 02:08:16.753176+00
7ab7dbaa-e9de-4bfd-a721-4e7347b2de05	654e14df-bac6-4db5-96fb-cc81cca21630	Suite	3501.94	0	2026-09-29 02:10:37.278613+00
320729c3-cf20-4616-8290-45c9912e0f7d	ec762ed0-31ff-4fd9-b93f-25d28147a250	Doble	2810.54	7	2026-09-29 02:10:37.278613+00
86e68dda-4806-432c-8a32-a054fc37f9bb	9af93e9d-bfd0-4a1d-a16b-efd8134be1e3	Single	2726.73	10	2026-09-29 02:09:42.093942+00
599ba430-45f1-400f-8ae9-fb1b08aadb8a	60037839-14b5-4d8f-b0ae-ffd850f54f62	Single	3709.86	11	2026-09-29 02:11:06.47381+00
b6cfd5f2-d692-4c01-97ad-0bd180fb35b5	e0774256-f7ca-4af6-887b-c8058156afba	Single	587.60	10	2026-09-29 02:09:14.045193+00
539b707b-198f-4f70-a80f-8760a8bc05a7	781ebdbf-d0b5-4349-8681-d9bd10c29a6a	Single	10671.12	6	2026-09-29 02:06:49.749091+00
4279cfc9-9392-4849-ae0e-cdeb7997a361	b801349c-d063-4e80-a7bd-cece9e39a1fa	Doble	330.79	3	2026-09-29 02:05:54.148655+00
9105ab70-6bd2-40a4-a84e-f96fc3e63a12	156438e3-d768-42e4-a901-3c645f07f5c4	Single	343.24	7	2026-09-29 02:08:44.305689+00
d2f4c30a-6446-4f35-893f-5e3d03be933b	25ef5f59-6af2-42cb-8456-61d0a14e62fa	Suite	5295.87	2	2026-09-29 02:04:57.882243+00
462689d4-7b17-41db-9d53-2485dd7e090f	928c33f7-e930-469e-ad1e-74d3b7a7723e	Suite	1622.50	0	2026-09-29 02:07:18.480406+00
e55aff1c-db2a-45ba-9e35-9d43c3a6a949	9a22fbdb-3ddf-4796-9063-b6789da4524e	Single	1018.31	7	2026-09-29 02:04:28.433639+00
5872217a-a54e-48be-85c7-ee27fed7141f	a542b2fd-685a-49d0-93ad-ac38a3598d9e	Suite	1008.58	0	2026-09-29 02:04:28.433639+00
f7aab751-9fea-444d-b312-77e19dd9c2e4	99fdd9b9-efa5-44b3-935f-e3dc8c42d4f0	Suite	29905.51	2	2026-09-29 02:10:08.408592+00
e187a987-c47b-4739-8492-225ae8511749	7b32ba3a-1d82-433a-87ff-629cc2fd970f	Suite	24677.15	1	2026-09-29 02:10:08.408592+00
db1773ba-f521-4afa-81c6-33145d36a76c	42b91315-1757-4d8a-a6a6-8c0e39223c7e	Suite	889.20	1	2026-09-29 02:08:44.305689+00
70af57aa-da2e-453c-8ac8-4b145f5428f1	81d86b26-a9a1-4c2e-be65-1e6fdc7bddf1	Doble	14052.68	2	2026-09-29 02:08:16.753176+00
3481ba87-fcdb-4126-b9a4-051f3d0bf7e3	b801349c-d063-4e80-a7bd-cece9e39a1fa	Single	245.03	10	2026-09-29 02:05:54.148655+00
\.


--
-- PostgreSQL database dump complete
--

\unrestrict H8cYxhUEcsH0IcdFmgMQiWcT4MBYhl7NWpe1l7AVQhAaWvS8cgDK0Lf9NoJhLyP

