--
-- PostgreSQL database dump
--

\restrict lMy2YCFV8JkkcrdIUdYpbptcG4cnUphl4gn6zBggxIcNNvCVlaYwNWdAyCOnhIN

-- Dumped from database version 15.14
-- Dumped by pg_dump version 18.1

-- Started on 2026-12-21 22:19:35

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
-- TOC entry 7 (class 2615 OID 50969)
-- Name: Vit; Type: SCHEMA; Schema: -; Owner: postgres
--

CREATE SCHEMA "Vit";


ALTER SCHEMA "Vit" OWNER TO postgres;

--
-- TOC entry 2 (class 3079 OID 54218)
-- Name: pg_trgm; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS pg_trgm WITH SCHEMA public;


--
-- TOC entry 3510 (class 0 OID 0)
-- Dependencies: 2
-- Name: EXTENSION pg_trgm; Type: COMMENT; Schema: -; Owner: 
--

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 217 (class 1259 OID 50971)
-- Name: box; Type: TABLE; Schema: Vit; Owner: postgres
--

CREATE TABLE "Vit".box (
    id integer NOT NULL,
    size bigint
);


ALTER TABLE "Vit".box OWNER TO postgres;

--
-- TOC entry 216 (class 1259 OID 50970)
-- Name: box_id_seq; Type: SEQUENCE; Schema: Vit; Owner: postgres
--

CREATE SEQUENCE "Vit".box_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE "Vit".box_id_seq OWNER TO postgres;

--
-- TOC entry 3511 (class 0 OID 0)
-- Dependencies: 216
-- Name: box_id_seq; Type: SEQUENCE OWNED BY; Schema: Vit; Owner: postgres
--

ALTER SEQUENCE "Vit".box_id_seq OWNED BY "Vit".box.id;


--
-- TOC entry 239 (class 1259 OID 54543)
-- Name: api_response; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.api_response (
    id integer NOT NULL,
    endpoint character varying(200) NOT NULL,
    payload jsonb NOT NULL
);


ALTER TABLE public.api_response OWNER TO postgres;

--
-- TOC entry 238 (class 1259 OID 54542)
-- Name: api_response_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.api_response_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_response_id_seq OWNER TO postgres;

--
-- TOC entry 3512 (class 0 OID 0)
-- Dependencies: 238
-- Name: api_response_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.api_response_id_seq OWNED BY public.api_response.id;


--
-- TOC entry 225 (class 1259 OID 54448)
-- Name: box; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.box (
    id integer NOT NULL,
    name character varying(100) NOT NULL,
    length numeric(10,2) NOT NULL,
    width numeric(10,2) NOT NULL,
    height numeric(10,2) NOT NULL,
    max_weight numeric(10,2) NOT NULL
);


ALTER TABLE public.box OWNER TO postgres;

--
-- TOC entry 236 (class 1259 OID 54526)
-- Name: box1_3; Type: VIEW; Schema: public; Owner: postgres
--

CREATE VIEW public.box1_3 AS
 SELECT box.id,
    box.name,
    box.length,
    box.width,
    box.height,
    box.max_weight
   FROM public.box
  WHERE ((box.id = 1) OR (box.id = 3));


ALTER VIEW public.box1_3 OWNER TO postgres;

--
-- TOC entry 237 (class 1259 OID 54530)
-- Name: box2_3; Type: VIEW; Schema: public; Owner: postgres
--

CREATE VIEW public.box2_3 AS
 SELECT box.name AS box_name,
    box.length AS box_length
   FROM public.box
  WHERE ((box.id = 2) OR (box.id = 3));


ALTER VIEW public.box2_3 OWNER TO postgres;

--
-- TOC entry 221 (class 1259 OID 54429)
-- Name: box_event; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.box_event (
    id bigint NOT NULL,
    box_id integer NOT NULL,
    measured_weight numeric(10,2) NOT NULL
);


ALTER TABLE public.box_event OWNER TO postgres;

--
-- TOC entry 220 (class 1259 OID 54428)
-- Name: box_event_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.box_event_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.box_event_id_seq OWNER TO postgres;

--
-- TOC entry 3513 (class 0 OID 0)
-- Dependencies: 220
-- Name: box_event_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.box_event_id_seq OWNED BY public.box_event.id;


--
-- TOC entry 224 (class 1259 OID 54447)
-- Name: box_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.box_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.box_id_seq OWNER TO postgres;

--
-- TOC entry 3514 (class 0 OID 0)
-- Dependencies: 224
-- Name: box_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.box_id_seq OWNED BY public.box.id;


--
-- TOC entry 219 (class 1259 OID 54419)
-- Name: box_price_range; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.box_price_range (
    id integer NOT NULL,
    box_id integer NOT NULL,
    price int4range NOT NULL
);


ALTER TABLE public.box_price_range OWNER TO postgres;

--
-- TOC entry 218 (class 1259 OID 54418)
-- Name: box_price_range_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.box_price_range_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.box_price_range_id_seq OWNER TO postgres;

--
-- TOC entry 3515 (class 0 OID 0)
-- Dependencies: 218
-- Name: box_price_range_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.box_price_range_id_seq OWNED BY public.box_price_range.id;


--
-- TOC entry 229 (class 1259 OID 54463)
-- Name: customer; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.customer (
    id integer NOT NULL,
    location_id integer NOT NULL,
    phone character varying(20),
    email character varying(100)
);


ALTER TABLE public.customer OWNER TO postgres;

--
-- TOC entry 228 (class 1259 OID 54462)
-- Name: customer_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.customer_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.customer_id_seq OWNER TO postgres;

--
-- TOC entry 3516 (class 0 OID 0)
-- Dependencies: 228
-- Name: customer_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.customer_id_seq OWNED BY public.customer.id;


--
-- TOC entry 223 (class 1259 OID 54438)
-- Name: location; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.location (
    id integer NOT NULL,
    type character varying(20) NOT NULL,
    name character varying(200) NOT NULL,
    address character varying(300) NOT NULL,
    CONSTRAINT location_type_check CHECK (((type)::text = ANY ((ARRAY['warehouse'::character varying, 'customer'::character varying])::text[])))
);


ALTER TABLE public.location OWNER TO postgres;

--
-- TOC entry 222 (class 1259 OID 54437)
-- Name: location_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.location_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.location_id_seq OWNER TO postgres;

--
-- TOC entry 3517 (class 0 OID 0)
-- Dependencies: 222
-- Name: location_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.location_id_seq OWNED BY public.location.id;


--
-- TOC entry 235 (class 1259 OID 54510)
-- Name: packing_item; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.packing_item (
    id integer NOT NULL,
    shipment_id integer NOT NULL,
    product_id integer NOT NULL,
    quantity integer NOT NULL
);


ALTER TABLE public.packing_item OWNER TO postgres;

--
-- TOC entry 234 (class 1259 OID 54509)
-- Name: packing_item_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.packing_item_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.packing_item_id_seq OWNER TO postgres;

--
-- TOC entry 3518 (class 0 OID 0)
-- Dependencies: 234
-- Name: packing_item_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.packing_item_id_seq OWNED BY public.packing_item.id;


--
-- TOC entry 227 (class 1259 OID 54455)
-- Name: product; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.product (
    id integer NOT NULL,
    name character varying(100) NOT NULL,
    weight numeric(10,2) NOT NULL,
    is_fragile boolean DEFAULT false NOT NULL,
    active boolean DEFAULT true NOT NULL,
    sort integer,
    price numeric(10,2),
    code character varying(50)
);


ALTER TABLE public.product OWNER TO postgres;

--
-- TOC entry 226 (class 1259 OID 54454)
-- Name: product_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.product_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.product_id_seq OWNER TO postgres;

--
-- TOC entry 3519 (class 0 OID 0)
-- Dependencies: 226
-- Name: product_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.product_id_seq OWNED BY public.product.id;


--
-- TOC entry 233 (class 1259 OID 54487)
-- Name: shipment; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.shipment (
    id integer NOT NULL,
    box_id integer NOT NULL,
    origin_id integer NOT NULL,
    destination_id integer NOT NULL,
    shipped_at timestamp without time zone DEFAULT now() NOT NULL
);


ALTER TABLE public.shipment OWNER TO postgres;

--
-- TOC entry 232 (class 1259 OID 54486)
-- Name: shipment_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.shipment_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.shipment_id_seq OWNER TO postgres;

--
-- TOC entry 3520 (class 0 OID 0)
-- Dependencies: 232
-- Name: shipment_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.shipment_id_seq OWNED BY public.shipment.id;


--
-- TOC entry 240 (class 1259 OID 54598)
-- Name: t; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.t (
    id integer,
    val integer
);


ALTER TABLE public.t OWNER TO postgres;

--
-- TOC entry 231 (class 1259 OID 54475)
-- Name: warehouse; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.warehouse (
    id integer NOT NULL,
    location_id integer NOT NULL
);


ALTER TABLE public.warehouse OWNER TO postgres;

--
-- TOC entry 230 (class 1259 OID 54474)
-- Name: warehouse_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.warehouse_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.warehouse_id_seq OWNER TO postgres;

--
-- TOC entry 3521 (class 0 OID 0)
-- Dependencies: 230
-- Name: warehouse_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.warehouse_id_seq OWNED BY public.warehouse.id;


--
-- TOC entry 3285 (class 2604 OID 50974)
-- Name: box id; Type: DEFAULT; Schema: Vit; Owner: postgres
--

ALTER TABLE ONLY "Vit".box ALTER COLUMN id SET DEFAULT nextval('"Vit".box_id_seq'::regclass);


--
-- TOC entry 3298 (class 2604 OID 54546)
-- Name: api_response id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_response ALTER COLUMN id SET DEFAULT nextval('public.api_response_id_seq'::regclass);


--
-- TOC entry 3289 (class 2604 OID 54451)
-- Name: box id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.box ALTER COLUMN id SET DEFAULT nextval('public.box_id_seq'::regclass);


--
-- TOC entry 3287 (class 2604 OID 54432)
-- Name: box_event id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.box_event ALTER COLUMN id SET DEFAULT nextval('public.box_event_id_seq'::regclass);


--
-- TOC entry 3286 (class 2604 OID 54422)
-- Name: box_price_range id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.box_price_range ALTER COLUMN id SET DEFAULT nextval('public.box_price_range_id_seq'::regclass);


--
-- TOC entry 3293 (class 2604 OID 54466)
-- Name: customer id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.customer ALTER COLUMN id SET DEFAULT nextval('public.customer_id_seq'::regclass);


--
-- TOC entry 3288 (class 2604 OID 54441)
-- Name: location id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.location ALTER COLUMN id SET DEFAULT nextval('public.location_id_seq'::regclass);


--
-- TOC entry 3297 (class 2604 OID 54513)
-- Name: packing_item id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.packing_item ALTER COLUMN id SET DEFAULT nextval('public.packing_item_id_seq'::regclass);


--
-- TOC entry 3290 (class 2604 OID 54458)
-- Name: product id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.product ALTER COLUMN id SET DEFAULT nextval('public.product_id_seq'::regclass);


--
-- TOC entry 3295 (class 2604 OID 54490)
-- Name: shipment id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.shipment ALTER COLUMN id SET DEFAULT nextval('public.shipment_id_seq'::regclass);


--
-- TOC entry 3294 (class 2604 OID 54478)
-- Name: warehouse id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.warehouse ALTER COLUMN id SET DEFAULT nextval('public.warehouse_id_seq'::regclass);


--
-- TOC entry 3483 (class 0 OID 50971)
-- Dependencies: 217
-- Data for Name: box; Type: TABLE DATA; Schema: Vit; Owner: postgres
--

COPY "Vit".box (id, size) FROM stdin;
\.


--
-- TOC entry 3503 (class 0 OID 54543)
-- Dependencies: 239
-- Data for Name: api_response; Type: TABLE DATA; Schema: public; Owner: postgres
--