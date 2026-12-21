--
-- PostgreSQL database dump
--

\restrict NxOjKPMB3dfsc5FLrBy4eMlUssmHJ8CPpalOaySo2a3gGg8PjpiVIHoe28jDhbQ

-- Dumped from database version 15.14
-- Dumped by pg_dump version 18.1

-- Started on 2026-12-21 22:06:15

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
-- TOC entry 853 (class 1247 OID 51028)
-- Name: address; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public.address AS (
	city character varying(100),
	street character varying(200),
	house integer
);


ALTER TYPE public.address OWNER TO postgres;

--
-- TOC entry 871 (class 1247 OID 51100)
-- Name: address_type; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public.address_type AS (
	city character varying(100),
	street character varying(200),
	house integer
);


ALTER TYPE public.address_type OWNER TO postgres;

--
-- TOC entry 859 (class 1247 OID 51064)
-- Name: box_kind; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public.box_kind AS ENUM (
    'cardboard',
    'pallet',
    'envelope',
    'crate'
);


ALTER TYPE public.box_kind OWNER TO postgres;

--
-- TOC entry 850 (class 1247 OID 50992)
-- Name: mood; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public.mood AS ENUM (
    'радость',
    'грусть',
    'злость',
    'спокойствие'
);


ALTER TYPE public.mood OWNER TO postgres;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 220 (class 1259 OID 51081)
-- Name: array_types; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.array_types (
    id integer NOT NULL,
    name character varying(50),
    dimensions integer[],
    tags text[]
);


ALTER TABLE public.array_types OWNER TO postgres;

--
-- TOC entry 219 (class 1259 OID 51080)
-- Name: array_types_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.array_types_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.array_types_id_seq OWNER TO postgres;

--
-- TOC entry 3389 (class 0 OID 0)
-- Dependencies: 219
-- Name: array_types_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.array_types_id_seq OWNED BY public.array_types.id;


--
-- TOC entry 225 (class 1259 OID 51102)
-- Name: composite_types; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.composite_types (
    id integer NOT NULL,
    name character varying(50),
    home_address public.address_type
);


ALTER TABLE public.composite_types OWNER TO postgres;

--
-- TOC entry 224 (class 1259 OID 51101)
-- Name: composite_types_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.composite_types_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.composite_types_id_seq OWNER TO postgres;

--
-- TOC entry 3390 (class 0 OID 0)
-- Dependencies: 224
-- Name: composite_types_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.composite_types_id_seq OWNED BY public.composite_types.id;


--
-- TOC entry 218 (class 1259 OID 51074)
-- Name: enum_types; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.enum_types (
    id integer NOT NULL,
    name character varying(50),
    kind public.box_kind
);


ALTER TABLE public.enum_types OWNER TO postgres;

--
-- TOC entry 217 (class 1259 OID 51073)
-- Name: enum_types_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.enum_types_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.enum_types_id_seq OWNER TO postgres;

--
-- TOC entry 3391 (class 0 OID 0)
-- Dependencies: 217
-- Name: enum_types_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.enum_types_id_seq OWNED BY public.enum_types.id;


--
-- TOC entry 227 (class 1259 OID 51131)
-- Name: other_types; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.other_types (
    id integer NOT NULL,
    name character varying(50),
    price money,
    data bytea,
    point_col point,
    flags bit(8),
    uid uuid
);


ALTER TABLE public.other_types OWNER TO postgres;

--
-- TOC entry 226 (class 1259 OID 51130)
-- Name: other_types_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.other_types_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.other_types_id_seq OWNER TO postgres;

--
-- TOC entry 3392 (class 0 OID 0)
-- Dependencies: 226
-- Name: other_types_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.other_types_id_seq OWNED BY public.other_types.id;


--
-- TOC entry 216 (class 1259 OID 51057)
-- Name: standard_types; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.standard_types (
    id integer NOT NULL,
    number_col integer,
    text_col character varying(100),
    bool_col boolean,
    date_col date,
    time_col time without time zone,
    timestamp_col timestamp without time zone
);


ALTER TABLE public.standard_types OWNER TO postgres;

--
-- TOC entry 215 (class 1259 OID 51056)
-- Name: standard_types_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.standard_types_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.standard_types_id_seq OWNER TO postgres;

--
-- TOC entry 3393 (class 0 OID 0)
-- Dependencies: 215
-- Name: standard_types_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.standard_types_id_seq OWNED BY public.standard_types.id;


--
-- TOC entry 222 (class 1259 OID 51090)
-- Name: xml_json_types; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.xml_json_types (
    id integer NOT NULL,
    name character varying(50),
    xml_col xml,
    json_col json,
    jsonb_col jsonb
);


ALTER TABLE public.xml_json_types OWNER TO postgres;

--
-- TOC entry 221 (class 1259 OID 51089)
-- Name: xml_json_types_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.xml_json_types_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.xml_json_types_id_seq OWNER TO postgres;

--
-- TOC entry 3394 (class 0 OID 0)
-- Dependencies: 221
-- Name: xml_json_types_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.xml_json_types_id_seq OWNED BY public.xml_json_types.id;


--
-- TOC entry 3214 (class 2604 OID 51084)
-- Name: array_types id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.array_types ALTER COLUMN id SET DEFAULT nextval('public.array_types_id_seq'::regclass);


--
-- TOC entry 3216 (class 2604 OID 51105)
-- Name: composite_types id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.composite_types ALTER COLUMN id SET DEFAULT nextval('public.composite_types_id_seq'::regclass);


--
-- TOC entry 3213 (class 2604 OID 51077)
-- Name: enum_types id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.enum_types ALTER COLUMN id SET DEFAULT nextval('public.enum_types_id_seq'::regclass);


--
-- TOC entry 3217 (class 2604 OID 51134)
-- Name: other_types id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.other_types ALTER COLUMN id SET DEFAULT nextval('public.other_types_id_seq'::regclass);


--
-- TOC entry 3212 (class 2604 OID 51060)
-- Name: standard_types id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.standard_types ALTER COLUMN id SET DEFAULT nextval('public.standard_types_id_seq'::regclass);


--
-- TOC entry 3215 (class 2604 OID 51093)
-- Name: xml_json_types id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.xml_json_types ALTER COLUMN id SET DEFAULT nextval('public.xml_json_types_id_seq'::regclass);


--
-- TOC entry 3377 (class 0 OID 51081)
-- Dependencies: 220
-- Data for Name: array_types; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.array_types (id, name, dimensions, tags) FROM stdin;
1	Книга	{20,15,3}	{хрупкое,лёгкое}
2	Ноутбук	{35,25,2}	{хрупкое,дорогое}
3	Телефон	{15,8,1}	{хрупкое}
4	Наушники	{10,10,5}	{лёгкое}
\.


--
-- TOC entry 3381 (class 0 OID 51102)
-- Dependencies: 225
-- Data for Name: composite_types; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.composite_types (id, name, home_address) FROM stdin;
1	Главный склад	(Москва,Ленина,1)
2	Северный склад	(Питер,Пушкина,10)
3	Иванов Иван	(Москва,Советская,5)
\.


--
-- TOC entry 3375 (class 0 OID 51074)
-- Dependencies: 218
-- Data for Name: enum_types; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.enum_types (id, name, kind) FROM stdin;
1	Малая	cardboard
2	Средняя	cardboard
3	Большая	pallet
4	Конверт	envelope
\.


--
-- TOC entry 3383 (class 0 OID 51131)
-- Dependencies: 227
-- Data for Name: other_types; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.other_types (id, name, price, data, point_col, flags, uid) FROM stdin;
1	Малая	50,00 ?	\\x48656c6c6f	(1,2)	10101010	a03bd4a5-9d86-40c2-9481-46e165f37d95
2	Средняя	120,00 ?	\\x576f726c64	(5,5)	11110000	a75dd245-12f4-4414-8c56-31b5f68a4cad
3	Большая	300,00 ?	\\x74657374	(3,7)	00001111	4c5a07f9-bc40-42df-992c-faec5d5674ad
\.


--
-- TOC entry 3373 (class 0 OID 51057)
-- Dependencies: 216
-- Data for Name: standard_types; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.standard_types (id, number_col, text_col, bool_col, date_col, time_col, timestamp_col) FROM stdin;
1	5	Книга	f	2025-01-15	14:30:00	2025-01-15 14:30:00
2	2	Ноутбук	t	2025-01-16	10:15:00	2025-01-16 10:15:00
3	10	Телефон	t	2025-01-17	09:00:00	2025-01-17 09:00:00
\.


--
-- TOC entry 3379 (class 0 OID 51090)
-- Dependencies: 222
-- Data for Name: xml_json_types; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.xml_json_types (id, name, xml_col, json_col, jsonb_col) FROM stdin;
2	Петрова Анна	<customer><phone>+79007654321</phone></customer>	{"city": "Питер", "address": "Мира 12"}	{"city": "Питер", "address": "Мира 12"}
3	ООО Ромашка	<customer><phone>+74951234567</phone></customer>	{"city": "Москва", "address": "Тверская 8"}	{"city": "Москва", "address": "Тверская 8"}
1	Иванов Иван	<customer><phone>+79001234567</phone>\n<phone>+912</phone>\n</customer>	{"city": "Москва", "address": "Советская 5"}	{"city": "Москва", "address": "Советская 5"}
\.


--
-- TOC entry 3395 (class 0 OID 0)
-- Dependencies: 219
-- Name: array_types_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.array_types_id_seq', 4, true);


--
-- TOC entry 3396 (class 0 OID 0)
-- Dependencies: 224
-- Name: composite_types_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.composite_types_id_seq', 3, true);


--
-- TOC entry 3397 (class 0 OID 0)
-- Dependencies: 217
-- Name: enum_types_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.enum_types_id_seq', 4, true);


--
-- TOC entry 3398 (class 0 OID 0)
-- Dependencies: 226
-- Name: other_types_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.other_types_id_seq', 3, true);


--
-- TOC entry 3399 (class 0 OID 0)
-- Dependencies: 215
-- Name: standard_types_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.standard_types_id_seq', 3, true);


--
-- TOC entry 3400 (class 0 OID 0)
-- Dependencies: 221
-- Name: xml_json_types_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.xml_json_types_id_seq', 3, true);


--
-- TOC entry 3223 (class 2606 OID 51088)
-- Name: array_types array_types_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.array_types
    ADD CONSTRAINT array_types_pkey PRIMARY KEY (id);


--
-- TOC entry 3227 (class 2606 OID 51109)
-- Name: composite_types composite_types_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.composite_types
    ADD CONSTRAINT composite_types_pkey PRIMARY KEY (id);


--
-- TOC entry 3221 (class 2606 OID 51079)
-- Name: enum_types enum_types_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.enum_types
    ADD CONSTRAINT enum_types_pkey PRIMARY KEY (id);


--
-- TOC entry 3229 (class 2606 OID 51138)
-- Name: other_types other_types_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.other_types
    ADD CONSTRAINT other_types_pkey PRIMARY KEY (id);


--
-- TOC entry 3219 (class 2606 OID 51062)
-- Name: standard_types standard_types_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.standard_types
    ADD CONSTRAINT standard_types_pkey PRIMARY KEY (id);


--
-- TOC entry 3225 (class 2606 OID 51097)
-- Name: xml_json_types xml_json_types_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.xml_json_types
    ADD CONSTRAINT xml_json_types_pkey PRIMARY KEY (id);


-- Completed on 2026-12-21 22:06:15

--
-- PostgreSQL database dump complete
--

\unrestrict NxOjKPMB3dfsc5FLrBy4eMlUssmHJ8CPpalOaySo2a3gGg8PjpiVIHoe28jDhbQ

