--
-- PostgreSQL database dump
--

\restrict pFxzOfZ0O1AU0Kqvs5griQIWd3t5QNA3jpW1fwDSHefXO459IUvuj1URZdUmIGK

-- Dumped from database version 16.8
-- Dumped by pg_dump version 18.3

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
-- Name: Creation; Type: SCHEMA; Schema: -; Owner: pguser
--

CREATE SCHEMA "Creation";


ALTER SCHEMA "Creation" OWNER TO pguser;

--
-- Name: Customer; Type: SCHEMA; Schema: -; Owner: pguser
--

CREATE SCHEMA "Customer";


ALTER SCHEMA "Customer" OWNER TO pguser;

--
-- Name: Production; Type: SCHEMA; Schema: -; Owner: pguser
--

CREATE SCHEMA "Production";


ALTER SCHEMA "Production" OWNER TO pguser;

--
-- Name: Services; Type: SCHEMA; Schema: -; Owner: pguser
--

CREATE SCHEMA "Services";


ALTER SCHEMA "Services" OWNER TO pguser;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: Assignment; Type: TABLE; Schema: Creation; Owner: pguser
--

CREATE TABLE "Creation"."Assignment" (
    assignmentid integer NOT NULL,
    authorid integer NOT NULL,
    name character varying(35) NOT NULL,
    writtendate date NOT NULL,
    genre character varying(20) NOT NULL,
    CONSTRAINT "Assignment_writtendate_check" CHECK ((writtendate > CURRENT_DATE))
);


ALTER TABLE "Creation"."Assignment" OWNER TO pguser;

--
-- Name: Assignment_assignmentid_seq; Type: SEQUENCE; Schema: Creation; Owner: pguser
--

CREATE SEQUENCE "Creation"."Assignment_assignmentid_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE "Creation"."Assignment_assignmentid_seq" OWNER TO pguser;

--
-- Name: Assignment_assignmentid_seq; Type: SEQUENCE OWNED BY; Schema: Creation; Owner: pguser
--

ALTER SEQUENCE "Creation"."Assignment_assignmentid_seq" OWNED BY "Creation"."Assignment".assignmentid;


--
-- Name: Assignment_authorid_seq; Type: SEQUENCE; Schema: Creation; Owner: pguser
--

CREATE SEQUENCE "Creation"."Assignment_authorid_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE "Creation"."Assignment_authorid_seq" OWNER TO pguser;

--
-- Name: Assignment_authorid_seq; Type: SEQUENCE OWNED BY; Schema: Creation; Owner: pguser
--

ALTER SEQUENCE "Creation"."Assignment_authorid_seq" OWNED BY "Creation"."Assignment".authorid;


--
-- Name: Author; Type: TABLE; Schema: Creation; Owner: pguser
--

CREATE TABLE "Creation"."Author" (
    authorid integer NOT NULL,
    fio character varying(35) NOT NULL,
    country character varying(20) NOT NULL,
    birthdate date NOT NULL
);


ALTER TABLE "Creation"."Author" OWNER TO pguser;

--
-- Name: Author_authorid_seq; Type: SEQUENCE; Schema: Creation; Owner: pguser
--

CREATE SEQUENCE "Creation"."Author_authorid_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE "Creation"."Author_authorid_seq" OWNER TO pguser;

--
-- Name: Author_authorid_seq; Type: SEQUENCE OWNED BY; Schema: Creation; Owner: pguser
--

ALTER SEQUENCE "Creation"."Author_authorid_seq" OWNED BY "Creation"."Author".authorid;


--
-- Name: Reader; Type: TABLE; Schema: Customer; Owner: pguser
--

CREATE TABLE "Customer"."Reader" (
    readerid integer NOT NULL,
    parentid integer,
    documentnumber character varying(8) NOT NULL,
    documenttype boolean NOT NULL,
    mobilephone character varying(16) NOT NULL,
    fio character varying(35) NOT NULL,
    address character varying(35) NOT NULL,
    CONSTRAINT "Reader_documentnumber_check" CHECK (((documentnumber)::text ~ '\d{6,8}'::text)),
    CONSTRAINT "Reader_mobilephone_check" CHECK (((mobilephone)::text ~ '\n{11,16}'::text))
);


ALTER TABLE "Customer"."Reader" OWNER TO pguser;

--
-- Name: Reader_readerid_seq; Type: SEQUENCE; Schema: Customer; Owner: pguser
--

CREATE SEQUENCE "Customer"."Reader_readerid_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE "Customer"."Reader_readerid_seq" OWNER TO pguser;

--
-- Name: Reader_readerid_seq; Type: SEQUENCE OWNED BY; Schema: Customer; Owner: pguser
--

ALTER SEQUENCE "Customer"."Reader_readerid_seq" OWNED BY "Customer"."Reader".readerid;


--
-- Name: Book; Type: TABLE; Schema: Production; Owner: pguser
--

CREATE TABLE "Production"."Book" (
    bookid integer NOT NULL,
    isbn character(13) NOT NULL
);


ALTER TABLE "Production"."Book" OWNER TO pguser;

--
-- Name: Book_bookid_seq; Type: SEQUENCE; Schema: Production; Owner: pguser
--

CREATE SEQUENCE "Production"."Book_bookid_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE "Production"."Book_bookid_seq" OWNER TO pguser;

--
-- Name: Book_bookid_seq; Type: SEQUENCE OWNED BY; Schema: Production; Owner: pguser
--

ALTER SEQUENCE "Production"."Book_bookid_seq" OWNED BY "Production"."Book".bookid;


--
-- Name: Edition; Type: TABLE; Schema: Production; Owner: pguser
--

CREATE TABLE "Production"."Edition" (
    isbn character(13) NOT NULL,
    assignmentid integer NOT NULL,
    phid integer NOT NULL,
    binding boolean NOT NULL,
    CONSTRAINT "Edition_isbn_check" CHECK (((isbn)::text ~ '\d{13}'::text))
);


ALTER TABLE "Production"."Edition" OWNER TO pguser;

--
-- Name: PublishingHouse; Type: TABLE; Schema: Production; Owner: pguser
--

CREATE TABLE "Production"."PublishingHouse" (
    phid integer NOT NULL,
    contactname character varying(35) NOT NULL,
    address character varying(35) NOT NULL,
    phone character varying(16) NOT NULL,
    companyname character varying(35) NOT NULL,
    city character varying(20) NOT NULL,
    CONSTRAINT "PublishingHouse_phone_check" CHECK (((phone)::text ~ '\d{11,16}'::text))
);


ALTER TABLE "Production"."PublishingHouse" OWNER TO pguser;

--
-- Name: PublishingHouse_phid_seq; Type: SEQUENCE; Schema: Production; Owner: pguser
--

CREATE SEQUENCE "Production"."PublishingHouse_phid_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE "Production"."PublishingHouse_phid_seq" OWNER TO pguser;

--
-- Name: PublishingHouse_phid_seq; Type: SEQUENCE OWNED BY; Schema: Production; Owner: pguser
--

ALTER SEQUENCE "Production"."PublishingHouse_phid_seq" OWNED BY "Production"."PublishingHouse".phid;


--
-- Name: Reservation; Type: TABLE; Schema: Services; Owner: pguser
--

CREATE TABLE "Services"."Reservation" (
    reservationid integer NOT NULL,
    isbn character(13) NOT NULL,
    readerid integer NOT NULL,
    "Date" date NOT NULL,
    CONSTRAINT "Reservation_isbn_check" CHECK ((isbn ~ '\d{13}'::text))
);


ALTER TABLE "Services"."Reservation" OWNER TO pguser;

--
-- Name: Reservation_reservationid_seq; Type: SEQUENCE; Schema: Services; Owner: pguser
--

CREATE SEQUENCE "Services"."Reservation_reservationid_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE "Services"."Reservation_reservationid_seq" OWNER TO pguser;

--
-- Name: Reservation_reservationid_seq; Type: SEQUENCE OWNED BY; Schema: Services; Owner: pguser
--

ALTER SEQUENCE "Services"."Reservation_reservationid_seq" OWNED BY "Services"."Reservation".reservationid;


--
-- Name: Serving; Type: TABLE; Schema: Services; Owner: pguser
--

CREATE TABLE "Services"."Serving" (
    servingid integer NOT NULL,
    bookid integer NOT NULL,
    indate date NOT NULL,
    readerid integer NOT NULL,
    outdate date NOT NULL,
    tax numeric(8,2) NOT NULL,
    CONSTRAINT "Serving_indate_check" CHECK ((indate <= CURRENT_DATE))
);


ALTER TABLE "Services"."Serving" OWNER TO pguser;

--
-- Name: Serving_servingid_seq; Type: SEQUENCE; Schema: Services; Owner: pguser
--

CREATE SEQUENCE "Services"."Serving_servingid_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE "Services"."Serving_servingid_seq" OWNER TO pguser;

--
-- Name: Serving_servingid_seq; Type: SEQUENCE OWNED BY; Schema: Services; Owner: pguser
--

ALTER SEQUENCE "Services"."Serving_servingid_seq" OWNED BY "Services"."Serving".servingid;


--
-- Name: Assignment assignmentid; Type: DEFAULT; Schema: Creation; Owner: pguser
--

ALTER TABLE ONLY "Creation"."Assignment" ALTER COLUMN assignmentid SET DEFAULT nextval('"Creation"."Assignment_assignmentid_seq"'::regclass);


--
-- Name: Assignment authorid; Type: DEFAULT; Schema: Creation; Owner: pguser
--

ALTER TABLE ONLY "Creation"."Assignment" ALTER COLUMN authorid SET DEFAULT nextval('"Creation"."Assignment_authorid_seq"'::regclass);


--
-- Name: Author authorid; Type: DEFAULT; Schema: Creation; Owner: pguser
--

ALTER TABLE ONLY "Creation"."Author" ALTER COLUMN authorid SET DEFAULT nextval('"Creation"."Author_authorid_seq"'::regclass);


--
-- Name: Reader readerid; Type: DEFAULT; Schema: Customer; Owner: pguser
--

ALTER TABLE ONLY "Customer"."Reader" ALTER COLUMN readerid SET DEFAULT nextval('"Customer"."Reader_readerid_seq"'::regclass);


--
-- Name: Book bookid; Type: DEFAULT; Schema: Production; Owner: pguser
--

ALTER TABLE ONLY "Production"."Book" ALTER COLUMN bookid SET DEFAULT nextval('"Production"."Book_bookid_seq"'::regclass);


--
-- Name: PublishingHouse phid; Type: DEFAULT; Schema: Production; Owner: pguser
--

ALTER TABLE ONLY "Production"."PublishingHouse" ALTER COLUMN phid SET DEFAULT nextval('"Production"."PublishingHouse_phid_seq"'::regclass);


--
-- Name: Reservation reservationid; Type: DEFAULT; Schema: Services; Owner: pguser
--

ALTER TABLE ONLY "Services"."Reservation" ALTER COLUMN reservationid SET DEFAULT nextval('"Services"."Reservation_reservationid_seq"'::regclass);


--
-- Name: Serving servingid; Type: DEFAULT; Schema: Services; Owner: pguser
--

ALTER TABLE ONLY "Services"."Serving" ALTER COLUMN servingid SET DEFAULT nextval('"Services"."Serving_servingid_seq"'::regclass);


--
-- Data for Name: Assignment; Type: TABLE DATA; Schema: Creation; Owner: pguser
--

COPY "Creation"."Assignment" (assignmentid, authorid, name, writtendate, genre) FROM stdin;
\.


--
-- Data for Name: Author; Type: TABLE DATA; Schema: Creation; Owner: pguser
--

COPY "Creation"."Author" (authorid, fio, country, birthdate) FROM stdin;
\.


--
-- Data for Name: Reader; Type: TABLE DATA; Schema: Customer; Owner: pguser
--

COPY "Customer"."Reader" (readerid, parentid, documentnumber, documenttype, mobilephone, fio, address) FROM stdin;
\.


--
-- Data for Name: Book; Type: TABLE DATA; Schema: Production; Owner: pguser
--

COPY "Production"."Book" (bookid, isbn) FROM stdin;
\.


--
-- Data for Name: Edition; Type: TABLE DATA; Schema: Production; Owner: pguser
--

COPY "Production"."Edition" (isbn, assignmentid, phid, binding) FROM stdin;
\.


--
-- Data for Name: PublishingHouse; Type: TABLE DATA; Schema: Production; Owner: pguser
--

COPY "Production"."PublishingHouse" (phid, contactname, address, phone, companyname, city) FROM stdin;
\.


--
-- Data for Name: Reservation; Type: TABLE DATA; Schema: Services; Owner: pguser
--

COPY "Services"."Reservation" (reservationid, isbn, readerid, "Date") FROM stdin;
\.


--
-- Data for Name: Serving; Type: TABLE DATA; Schema: Services; Owner: pguser
--

COPY "Services"."Serving" (servingid, bookid, indate, readerid, outdate, tax) FROM stdin;
\.


--
-- Name: Assignment_assignmentid_seq; Type: SEQUENCE SET; Schema: Creation; Owner: pguser
--

SELECT pg_catalog.setval('"Creation"."Assignment_assignmentid_seq"', 1, false);


--
-- Name: Assignment_authorid_seq; Type: SEQUENCE SET; Schema: Creation; Owner: pguser
--

SELECT pg_catalog.setval('"Creation"."Assignment_authorid_seq"', 1, false);


--
-- Name: Author_authorid_seq; Type: SEQUENCE SET; Schema: Creation; Owner: pguser
--

SELECT pg_catalog.setval('"Creation"."Author_authorid_seq"', 1, false);


--
-- Name: Reader_readerid_seq; Type: SEQUENCE SET; Schema: Customer; Owner: pguser
--

SELECT pg_catalog.setval('"Customer"."Reader_readerid_seq"', 1, false);


--
-- Name: Book_bookid_seq; Type: SEQUENCE SET; Schema: Production; Owner: pguser
--

SELECT pg_catalog.setval('"Production"."Book_bookid_seq"', 1, false);


--
-- Name: PublishingHouse_phid_seq; Type: SEQUENCE SET; Schema: Production; Owner: pguser
--

SELECT pg_catalog.setval('"Production"."PublishingHouse_phid_seq"', 1, false);


--
-- Name: Reservation_reservationid_seq; Type: SEQUENCE SET; Schema: Services; Owner: pguser
--

SELECT pg_catalog.setval('"Services"."Reservation_reservationid_seq"', 1, false);


--
-- Name: Serving_servingid_seq; Type: SEQUENCE SET; Schema: Services; Owner: pguser
--

SELECT pg_catalog.setval('"Services"."Serving_servingid_seq"', 1, false);


--
-- Name: Assignment Assignment_pkey; Type: CONSTRAINT; Schema: Creation; Owner: pguser
--

ALTER TABLE ONLY "Creation"."Assignment"
    ADD CONSTRAINT "Assignment_pkey" PRIMARY KEY (assignmentid);


--
-- Name: Author Author_pkey; Type: CONSTRAINT; Schema: Creation; Owner: pguser
--

ALTER TABLE ONLY "Creation"."Author"
    ADD CONSTRAINT "Author_pkey" PRIMARY KEY (authorid);


--
-- Name: Assignment authname; Type: CONSTRAINT; Schema: Creation; Owner: pguser
--

ALTER TABLE ONLY "Creation"."Assignment"
    ADD CONSTRAINT authname UNIQUE (authorid, name);


--
-- Name: Author fiobdate; Type: CONSTRAINT; Schema: Creation; Owner: pguser
--

ALTER TABLE ONLY "Creation"."Author"
    ADD CONSTRAINT fiobdate UNIQUE (fio, birthdate);


--
-- Name: Reader Reader_pkey; Type: CONSTRAINT; Schema: Customer; Owner: pguser
--

ALTER TABLE ONLY "Customer"."Reader"
    ADD CONSTRAINT "Reader_pkey" PRIMARY KEY (readerid);


--
-- Name: Reader docnum; Type: CONSTRAINT; Schema: Customer; Owner: pguser
--

ALTER TABLE ONLY "Customer"."Reader"
    ADD CONSTRAINT docnum UNIQUE (documentnumber);


--
-- Name: Reader mobph; Type: CONSTRAINT; Schema: Customer; Owner: pguser
--

ALTER TABLE ONLY "Customer"."Reader"
    ADD CONSTRAINT mobph UNIQUE (mobilephone);


--
-- Name: Book Book_pkey; Type: CONSTRAINT; Schema: Production; Owner: pguser
--

ALTER TABLE ONLY "Production"."Book"
    ADD CONSTRAINT "Book_pkey" PRIMARY KEY (bookid);


--
-- Name: Edition Edition_pkey; Type: CONSTRAINT; Schema: Production; Owner: pguser
--

ALTER TABLE ONLY "Production"."Edition"
    ADD CONSTRAINT "Edition_pkey" PRIMARY KEY (isbn);


--
-- Name: PublishingHouse PublishingHouse_pkey; Type: CONSTRAINT; Schema: Production; Owner: pguser
--

ALTER TABLE ONLY "Production"."PublishingHouse"
    ADD CONSTRAINT "PublishingHouse_pkey" PRIMARY KEY (phid);


--
-- Name: PublishingHouse addrak; Type: CONSTRAINT; Schema: Production; Owner: pguser
--

ALTER TABLE ONLY "Production"."PublishingHouse"
    ADD CONSTRAINT addrak UNIQUE (address);


--
-- Name: Edition assidphid; Type: CONSTRAINT; Schema: Production; Owner: pguser
--

ALTER TABLE ONLY "Production"."Edition"
    ADD CONSTRAINT assidphid UNIQUE (assignmentid, phid);


--
-- Name: PublishingHouse phoneak; Type: CONSTRAINT; Schema: Production; Owner: pguser
--

ALTER TABLE ONLY "Production"."PublishingHouse"
    ADD CONSTRAINT phoneak UNIQUE (phone);


--
-- Name: Reservation Reservation_pkey; Type: CONSTRAINT; Schema: Services; Owner: pguser
--

ALTER TABLE ONLY "Services"."Reservation"
    ADD CONSTRAINT "Reservation_pkey" PRIMARY KEY (reservationid);


--
-- Name: Serving Serving_pkey; Type: CONSTRAINT; Schema: Services; Owner: pguser
--

ALTER TABLE ONLY "Services"."Serving"
    ADD CONSTRAINT "Serving_pkey" PRIMARY KEY (servingid);


--
-- Name: Serving bookin; Type: CONSTRAINT; Schema: Services; Owner: pguser
--

ALTER TABLE ONLY "Services"."Serving"
    ADD CONSTRAINT bookin UNIQUE (bookid, indate);


--
-- Name: Serving bookout; Type: CONSTRAINT; Schema: Services; Owner: pguser
--

ALTER TABLE ONLY "Services"."Serving"
    ADD CONSTRAINT bookout UNIQUE (bookid, outdate);


--
-- Name: Reservation isbnriddate; Type: CONSTRAINT; Schema: Services; Owner: pguser
--

ALTER TABLE ONLY "Services"."Reservation"
    ADD CONSTRAINT isbnriddate UNIQUE (isbn, readerid, "Date");


--
-- Name: Assignment FK_Author; Type: FK CONSTRAINT; Schema: Creation; Owner: pguser
--

ALTER TABLE ONLY "Creation"."Assignment"
    ADD CONSTRAINT "FK_Author" FOREIGN KEY (authorid) REFERENCES "Creation"."Author"(authorid) ON UPDATE CASCADE;


--
-- Name: Reader FKParent; Type: FK CONSTRAINT; Schema: Customer; Owner: pguser
--

ALTER TABLE ONLY "Customer"."Reader"
    ADD CONSTRAINT "FKParent" FOREIGN KEY (parentid) REFERENCES "Customer"."Reader"(readerid) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: Edition FKAssignment; Type: FK CONSTRAINT; Schema: Production; Owner: pguser
--

ALTER TABLE ONLY "Production"."Edition"
    ADD CONSTRAINT "FKAssignment" FOREIGN KEY (assignmentid) REFERENCES "Creation"."Assignment"(assignmentid) ON UPDATE CASCADE;


--
-- Name: Book FKISBN; Type: FK CONSTRAINT; Schema: Production; Owner: pguser
--

ALTER TABLE ONLY "Production"."Book"
    ADD CONSTRAINT "FKISBN" FOREIGN KEY (isbn) REFERENCES "Production"."Edition"(isbn) ON UPDATE CASCADE;


--
-- Name: Edition FKPHID; Type: FK CONSTRAINT; Schema: Production; Owner: pguser
--

ALTER TABLE ONLY "Production"."Edition"
    ADD CONSTRAINT "FKPHID" FOREIGN KEY (phid) REFERENCES "Production"."PublishingHouse"(phid);


--
-- Name: Reservation FKISBN; Type: FK CONSTRAINT; Schema: Services; Owner: pguser
--

ALTER TABLE ONLY "Services"."Reservation"
    ADD CONSTRAINT "FKISBN" FOREIGN KEY (isbn) REFERENCES "Production"."Edition"(isbn);


--
-- Name: Reservation FKRID; Type: FK CONSTRAINT; Schema: Services; Owner: pguser
--

ALTER TABLE ONLY "Services"."Reservation"
    ADD CONSTRAINT "FKRID" FOREIGN KEY (readerid) REFERENCES "Customer"."Reader"(readerid);


--
-- Name: Serving bookfk; Type: FK CONSTRAINT; Schema: Services; Owner: pguser
--

ALTER TABLE ONLY "Services"."Serving"
    ADD CONSTRAINT bookfk FOREIGN KEY (bookid) REFERENCES "Production"."Book"(bookid);


--
-- Name: Serving readerfk; Type: FK CONSTRAINT; Schema: Services; Owner: pguser
--

ALTER TABLE ONLY "Services"."Serving"
    ADD CONSTRAINT readerfk FOREIGN KEY (readerid) REFERENCES "Customer"."Reader"(readerid);


--
-- PostgreSQL database dump complete
--

\unrestrict pFxzOfZ0O1AU0Kqvs5griQIWd3t5QNA3jpW1fwDSHefXO459IUvuj1URZdUmIGK

