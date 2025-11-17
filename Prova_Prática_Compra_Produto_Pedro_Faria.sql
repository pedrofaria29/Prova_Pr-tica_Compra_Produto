--
-- PostgreSQL database dump
--

\restrict E3heVeY6lr6BorJqDdndqFXpOnTRAHvTgEkj66gGG02i7tqEa4STuwsPoMrSX4J

-- Dumped from database version 17.7
-- Dumped by pg_dump version 18.0

-- Started on 2025-11-16 22:47:59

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

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 220 (class 1259 OID 16448)
-- Name: tb_atendente; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tb_atendente (
    id_atendente integer NOT NULL,
    nome character varying(100)
);


ALTER TABLE public.tb_atendente OWNER TO postgres;

--
-- TOC entry 219 (class 1259 OID 16447)
-- Name: tb_atendente_id_atendente_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.tb_atendente_id_atendente_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.tb_atendente_id_atendente_seq OWNER TO postgres;

--
-- TOC entry 4936 (class 0 OID 0)
-- Dependencies: 219
-- Name: tb_atendente_id_atendente_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.tb_atendente_id_atendente_seq OWNED BY public.tb_atendente.id_atendente;


--
-- TOC entry 218 (class 1259 OID 16441)
-- Name: tb_cliente; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tb_cliente (
    id_cliente integer NOT NULL,
    nome character varying(100),
    email character varying(120)
);


ALTER TABLE public.tb_cliente OWNER TO postgres;

--
-- TOC entry 217 (class 1259 OID 16440)
-- Name: tb_cliente_id_cliente_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.tb_cliente_id_cliente_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.tb_cliente_id_cliente_seq OWNER TO postgres;

--
-- TOC entry 4937 (class 0 OID 0)
-- Dependencies: 217
-- Name: tb_cliente_id_cliente_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.tb_cliente_id_cliente_seq OWNED BY public.tb_cliente.id_cliente;


--
-- TOC entry 224 (class 1259 OID 16462)
-- Name: tb_compra; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tb_compra (
    id_compra integer NOT NULL,
    id_cliente integer,
    id_atendente integer,
    data_compra date,
    valor_total numeric(10,2)
);


ALTER TABLE public.tb_compra OWNER TO postgres;

--
-- TOC entry 223 (class 1259 OID 16461)
-- Name: tb_compra_id_compra_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.tb_compra_id_compra_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.tb_compra_id_compra_seq OWNER TO postgres;

--
-- TOC entry 4938 (class 0 OID 0)
-- Dependencies: 223
-- Name: tb_compra_id_compra_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.tb_compra_id_compra_seq OWNED BY public.tb_compra.id_compra;


--
-- TOC entry 225 (class 1259 OID 16478)
-- Name: tb_compra_produto; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tb_compra_produto (
    id_compra integer,
    id_produto integer,
    quantidade integer,
    valor_parcial numeric(10,2)
);


ALTER TABLE public.tb_compra_produto OWNER TO postgres;

--
-- TOC entry 222 (class 1259 OID 16455)
-- Name: tb_produto; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tb_produto (
    id_produto integer NOT NULL,
    nome character varying(100),
    valor numeric(10,2),
    estoque integer
);


ALTER TABLE public.tb_produto OWNER TO postgres;

--
-- TOC entry 221 (class 1259 OID 16454)
-- Name: tb_produto_id_produto_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.tb_produto_id_produto_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.tb_produto_id_produto_seq OWNER TO postgres;

--
-- TOC entry 4939 (class 0 OID 0)
-- Dependencies: 221
-- Name: tb_produto_id_produto_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.tb_produto_id_produto_seq OWNED BY public.tb_produto.id_produto;


--
-- TOC entry 4762 (class 2604 OID 16451)
-- Name: tb_atendente id_atendente; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tb_atendente ALTER COLUMN id_atendente SET DEFAULT nextval('public.tb_atendente_id_atendente_seq'::regclass);


--
-- TOC entry 4761 (class 2604 OID 16444)
-- Name: tb_cliente id_cliente; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tb_cliente ALTER COLUMN id_cliente SET DEFAULT nextval('public.tb_cliente_id_cliente_seq'::regclass);


--
-- TOC entry 4764 (class 2604 OID 16465)
-- Name: tb_compra id_compra; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tb_compra ALTER COLUMN id_compra SET DEFAULT nextval('public.tb_compra_id_compra_seq'::regclass);


--
-- TOC entry 4763 (class 2604 OID 16458)
-- Name: tb_produto id_produto; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tb_produto ALTER COLUMN id_produto SET DEFAULT nextval('public.tb_produto_id_produto_seq'::regclass);


--
-- TOC entry 4925 (class 0 OID 16448)
-- Dependencies: 220
-- Data for Name: tb_atendente; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.tb_atendente (id_atendente, nome) FROM stdin;
1	Carlos Alberto
2	Fernanda Ramos
3	Rafael Andrade
\.


--
-- TOC entry 4923 (class 0 OID 16441)
-- Dependencies: 218
-- Data for Name: tb_cliente; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.tb_cliente (id_cliente, nome, email) FROM stdin;
2	João Pereira	joao@gmail.com
3	Ana Souza	ana@gmail.com
1	Maria Silva	maria.silva@novoemail.com
\.


--
-- TOC entry 4929 (class 0 OID 16462)
-- Dependencies: 224
-- Data for Name: tb_compra; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.tb_compra (id_compra, id_cliente, id_atendente, data_compra, valor_total) FROM stdin;
1	1	1	2025-10-02	180.00
2	2	2	2025-09-25	900.00
3	1	3	2025-11-10	960.00
\.


--
-- TOC entry 4930 (class 0 OID 16478)
-- Dependencies: 225
-- Data for Name: tb_compra_produto; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.tb_compra_produto (id_compra, id_produto, quantidade, valor_parcial) FROM stdin;
1	1	1	120.00
1	2	1	60.00
2	3	1	900.00
3	3	1	900.00
3	2	1	60.00
\.


--
-- TOC entry 4927 (class 0 OID 16455)
-- Dependencies: 222
-- Data for Name: tb_produto; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.tb_produto (id_produto, nome, valor, estoque) FROM stdin;
1	Teclado	120.00	100
2	Mouse	60.00	100
3	Monitor	900.00	100
\.


--
-- TOC entry 4940 (class 0 OID 0)
-- Dependencies: 219
-- Name: tb_atendente_id_atendente_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.tb_atendente_id_atendente_seq', 3, true);


--
-- TOC entry 4941 (class 0 OID 0)
-- Dependencies: 217
-- Name: tb_cliente_id_cliente_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.tb_cliente_id_cliente_seq', 3, true);


--
-- TOC entry 4942 (class 0 OID 0)
-- Dependencies: 223
-- Name: tb_compra_id_compra_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.tb_compra_id_compra_seq', 3, true);


--
-- TOC entry 4943 (class 0 OID 0)
-- Dependencies: 221
-- Name: tb_produto_id_produto_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.tb_produto_id_produto_seq', 3, true);


--
-- TOC entry 4768 (class 2606 OID 16453)
-- Name: tb_atendente tb_atendente_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tb_atendente
    ADD CONSTRAINT tb_atendente_pkey PRIMARY KEY (id_atendente);


--
-- TOC entry 4766 (class 2606 OID 16446)
-- Name: tb_cliente tb_cliente_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tb_cliente
    ADD CONSTRAINT tb_cliente_pkey PRIMARY KEY (id_cliente);


--
-- TOC entry 4772 (class 2606 OID 16467)
-- Name: tb_compra tb_compra_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tb_compra
    ADD CONSTRAINT tb_compra_pkey PRIMARY KEY (id_compra);


--
-- TOC entry 4770 (class 2606 OID 16460)
-- Name: tb_produto tb_produto_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tb_produto
    ADD CONSTRAINT tb_produto_pkey PRIMARY KEY (id_produto);


--
-- TOC entry 4773 (class 2606 OID 16473)
-- Name: tb_compra tb_compra_id_atendente_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tb_compra
    ADD CONSTRAINT tb_compra_id_atendente_fkey FOREIGN KEY (id_atendente) REFERENCES public.tb_atendente(id_atendente);


--
-- TOC entry 4774 (class 2606 OID 16468)
-- Name: tb_compra tb_compra_id_cliente_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tb_compra
    ADD CONSTRAINT tb_compra_id_cliente_fkey FOREIGN KEY (id_cliente) REFERENCES public.tb_cliente(id_cliente);


--
-- TOC entry 4775 (class 2606 OID 16481)
-- Name: tb_compra_produto tb_compra_produto_id_compra_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tb_compra_produto
    ADD CONSTRAINT tb_compra_produto_id_compra_fkey FOREIGN KEY (id_compra) REFERENCES public.tb_compra(id_compra);


--
-- TOC entry 4776 (class 2606 OID 16486)
-- Name: tb_compra_produto tb_compra_produto_id_produto_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tb_compra_produto
    ADD CONSTRAINT tb_compra_produto_id_produto_fkey FOREIGN KEY (id_produto) REFERENCES public.tb_produto(id_produto);


-- Completed on 2025-11-16 22:47:59

--
-- PostgreSQL database dump complete
--

\unrestrict E3heVeY6lr6BorJqDdndqFXpOnTRAHvTgEkj66gGG02i7tqEa4STuwsPoMrSX4J

