--
-- PostgreSQL database dump
--

-- Dumped from database version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)
-- Dumped by pg_dump version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

DROP DATABASE universe;
--
-- Name: universe; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE universe WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE universe OWNER TO freecodecamp;

\connect universe

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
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
-- Name: constelacion; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.constelacion (
    constelacion_id integer NOT NULL,
    name character varying(30) NOT NULL,
    description text
);


ALTER TABLE public.constelacion OWNER TO freecodecamp;

--
-- Name: constelacion_constelacion_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.constelacion_constelacion_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.constelacion_constelacion_id_seq OWNER TO freecodecamp;

--
-- Name: constelacion_constelacion_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.constelacion_constelacion_id_seq OWNED BY public.constelacion.constelacion_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(30) NOT NULL,
    age_in_millions_of_years integer,
    distance_from_earth numeric(10,2),
    "tamaño" integer
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_galaxy_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_galaxy_id_seq OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_galaxy_id_seq OWNED BY public.galaxy.galaxy_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(30) NOT NULL,
    has_water boolean,
    planet_id integer,
    "tamaño" integer
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.moon_moon_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.moon_moon_id_seq OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.moon_moon_id_seq OWNED BY public.moon.moon_id;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(30) NOT NULL,
    age_in_millions_of_years integer,
    description text,
    has_water boolean,
    star_id integer,
    "tamaño" integer
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_planet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_planet_id_seq OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_planet_id_seq OWNED BY public.planet.planet_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(30) NOT NULL,
    galaxy_id integer,
    constelacion_id integer,
    "tamaño" integer
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.star_star_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_star_id_seq OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.star_star_id_seq OWNED BY public.star.star_id;


--
-- Name: constelacion constelacion_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.constelacion ALTER COLUMN constelacion_id SET DEFAULT nextval('public.constelacion_constelacion_id_seq'::regclass);


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_moon_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_planet_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: constelacion; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.constelacion VALUES (1, 'Canis Maior', NULL);
INSERT INTO public.constelacion VALUES (2, 'Andromeda', NULL);
INSERT INTO public.constelacion VALUES (3, 'Triangulum', NULL);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Via Lactea', 13600, 0.00, NULL);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 10000, 2.54, NULL);
INSERT INTO public.galaxy VALUES (3, 'Galaxia del Triangulo', 12000, 2.73, NULL);
INSERT INTO public.galaxy VALUES (4, 'Galaxia del Sombrero', 13200, 29.35, NULL);
INSERT INTO public.galaxy VALUES (5, 'Galaxia Torbellino', 400, 23.01, NULL);
INSERT INTO public.galaxy VALUES (6, 'Jades-GS-z14-0', 13500, 33844.00, NULL);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Sirio-b Prime', false, 1, NULL);
INSERT INTO public.moon VALUES (2, 'Sirona', true, 1, NULL);
INSERT INTO public.moon VALUES (3, 'Canicula', false, 1, NULL);
INSERT INTO public.moon VALUES (4, 'Icaro Menor', false, 2, NULL);
INSERT INTO public.moon VALUES (5, 'Boreas', true, 2, NULL);
INSERT INTO public.moon VALUES (6, 'Austro', false, 2, NULL);
INSERT INTO public.moon VALUES (7, 'M31-Luna Alfa', false, 3, NULL);
INSERT INTO public.moon VALUES (8, 'M31-Luna Beta', true, 3, NULL);
INSERT INTO public.moon VALUES (9, 'M31-Luna Gamma', false, 3, NULL);
INSERT INTO public.moon VALUES (10, 'Andromeda Menor', false, 4, NULL);
INSERT INTO public.moon VALUES (11, 'Nereida Extragalactica', true, 4, NULL);
INSERT INTO public.moon VALUES (12, 'Triangulum I', false, 5, NULL);
INSERT INTO public.moon VALUES (13, 'Triangulum II', false, 5, NULL);
INSERT INTO public.moon VALUES (14, 'Hephaestus', false, 6, NULL);
INSERT INTO public.moon VALUES (15, 'M33-Oceanica Menor', true, 6, NULL);
INSERT INTO public.moon VALUES (16, 'M33-Oceanica Exterior', true, 6, NULL);
INSERT INTO public.moon VALUES (17, 'Tethys Cosmica', false, 7, NULL);
INSERT INTO public.moon VALUES (18, 'Sombrero-S1', false, 8, NULL);
INSERT INTO public.moon VALUES (19, 'Torbellino-S1', true, 9, NULL);
INSERT INTO public.moon VALUES (20, 'Primitiva-S1', false, 11, NULL);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Sirio A-b', 240, 'Gigante gaseoso caliente tipo Jupiter masivo.', false, 1, NULL);
INSERT INTO public.planet VALUES (2, 'Sirio A-c', 240, 'Supertierra rocosa quemada por radiacion UV.', false, 1, NULL);
INSERT INTO public.planet VALUES (3, 'V1-Andromedae I', 4000, 'Mundo gigante que orbita una estrella pulsante.', false, 2, NULL);
INSERT INTO public.planet VALUES (4, 'V1-Andromedae II', 4200, 'Planeta rocoso esteril de orbita muy eliptica.', false, 2, NULL);
INSERT INTO public.planet VALUES (5, 'M33-BlueGiant a', 5, 'Superjupiter con atmosfera de hierro vaporizado.', false, 3, NULL);
INSERT INTO public.planet VALUES (6, 'M33-BlueGiant b', 6, 'Planeta oceanico de agua hirviendo por el calor.', true, 3, NULL);
INSERT INTO public.planet VALUES (7, 'Sombrero-Planeta A', 9000, 'Cascaron de roca quemada tras la supernova.', false, 4, NULL);
INSERT INTO public.planet VALUES (8, 'Sombrero-Planeta B', 9100, 'Gigante gaseoso perdiendo sus capas externas.', false, 4, NULL);
INSERT INTO public.planet VALUES (9, 'Torbellino-Planeta I', 200, 'Mundo de escombros helados en los suburbios.', true, 5, NULL);
INSERT INTO public.planet VALUES (10, 'Torbellino-Planeta II', 205, 'Planeta rocoso desprovisto de su atmosfera.', false, 5, NULL);
INSERT INTO public.planet VALUES (11, 'Primitivo Alfa', 100, 'Protoplaneta de gas en una galaxia bebe.', false, 6, NULL);
INSERT INTO public.planet VALUES (12, 'Primitivo Beta', 110, 'Nucleo denso de metales pesados en formacion.', false, 6, NULL);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sirio A', 1, NULL, NULL);
INSERT INTO public.star VALUES (2, 'V1', 2, NULL, NULL);
INSERT INTO public.star VALUES (3, 'M33-013406.63', 3, NULL, NULL);
INSERT INTO public.star VALUES (4, 'Supernova SN 1948E', 4, NULL, NULL);
INSERT INTO public.star VALUES (5, 'Supernova SN 2011dh', 5, NULL, NULL);
INSERT INTO public.star VALUES (6, 'Amanecer Cosmico', 6, NULL, NULL);


--
-- Name: constelacion_constelacion_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.constelacion_constelacion_id_seq', 3, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 20, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 12, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


--
-- Name: constelacion constelacion_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.constelacion
    ADD CONSTRAINT constelacion_name_key UNIQUE (name);


--
-- Name: constelacion constelacion_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.constelacion
    ADD CONSTRAINT constelacion_pkey PRIMARY KEY (constelacion_id);


--
-- Name: galaxy galaxy_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_name_key UNIQUE (name);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_name_key UNIQUE (name);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: planet planet_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_name_key UNIQUE (name);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: star star_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_name_key UNIQUE (name);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: moon moon_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet planet_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: star star_constelacion_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_constelacion_id_fkey FOREIGN KEY (constelacion_id) REFERENCES public.constelacion(constelacion_id);


--
-- Name: star star_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

