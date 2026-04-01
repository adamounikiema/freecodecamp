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
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(50) NOT NULL,
    description text,
    has_life boolean,
    distance_from_earth numeric(5,2),
    age_in_millions_of_years integer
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
    name character varying(50) NOT NULL,
    description text,
    has_life boolean,
    distance_from_earth numeric(5,2),
    age_in_millions_of_years integer,
    planet_id integer NOT NULL
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: moon_backup; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon_backup (
    moon_backup_id integer NOT NULL,
    name character varying(50) NOT NULL,
    description text,
    has_life boolean,
    distance_from_earth numeric(5,2),
    age_in_millions_of_years integer,
    planet_id integer
);


ALTER TABLE public.moon_backup OWNER TO freecodecamp;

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
    name character varying(50) NOT NULL,
    description text,
    has_life boolean,
    distance_from_earth numeric(5,2),
    age_in_millions_of_years integer,
    star_id integer NOT NULL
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
    name character varying(50) NOT NULL,
    description text,
    has_life boolean,
    distance_from_earth numeric(5,2),
    age_in_millions_of_years integer,
    galaxy_id integer NOT NULL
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
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Mars', 'Default description', true, 124.34, 100);
INSERT INTO public.galaxy VALUES (3, 'VENUS', 'Default description', false, 14.34, 90);
INSERT INTO public.galaxy VALUES (4, 'NEPTUNE', 'Default description', false, 74.34, 190);
INSERT INTO public.galaxy VALUES (5, 'JUPITER', 'Default description', true, 94.34, 290);
INSERT INTO public.galaxy VALUES (6, 'URANUS', 'Default description', false, 34.34, 690);
INSERT INTO public.galaxy VALUES (7, 'Messi', 'Default description', true, 124.34, 22);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'MOON_BERNAL', 'Default description', true, 124.34, 100, 1);
INSERT INTO public.moon VALUES (2, 'MOON_BERNAL_1', 'Default description', true, 124.34, 100, 1);
INSERT INTO public.moon VALUES (3, 'MOON_BERNAL_2', 'Default description', true, 124.34, 100, 2);
INSERT INTO public.moon VALUES (21, 'Titan Prime', 'Atmosphère dense et lacs de méthane', false, 272.40, 4500, 6);
INSERT INTO public.moon VALUES (22, 'Europa II', 'Océan subglaciaire potentiellement habitable', true, 628.30, 4000, 5);
INSERT INTO public.moon VALUES (23, 'Enceladus Alpha', 'Geysers de vapeur d''eau détectés', true, 272.90, 4200, 6);
INSERT INTO public.moon VALUES (24, 'Io Nova', 'Activité volcanique intense', false, 628.10, 4500, 5);
INSERT INTO public.moon VALUES (25, 'Titan Prime_1', 'Atmosphère dense et lacs de méthane', false, 272.40, 4500, 6);
INSERT INTO public.moon VALUES (26, 'Europa II_1', 'Océan subglaciaire potentiellement habitable', true, 628.30, 4000, 5);
INSERT INTO public.moon VALUES (27, 'Enceladus Alpha_1', 'Geysers de vapeur d''eau détectés', true, 272.90, 4200, 6);
INSERT INTO public.moon VALUES (28, 'Io Nova_1', 'Activité volcanique intense', false, 628.10, 4500, 5);
INSERT INTO public.moon VALUES (30, 'Titan Prime_2', 'Atmosphère dense et lacs de méthane', false, 272.40, 4500, 6);
INSERT INTO public.moon VALUES (31, 'Europa II_2', 'Océan subglaciaire potentiellement habitable', true, 628.30, 4000, 5);
INSERT INTO public.moon VALUES (32, 'Enceladus Alpha_2', 'Geysers de vapeur d''eau détectés', true, 272.90, 4200, 6);
INSERT INTO public.moon VALUES (33, 'Io Nova_2', 'Activité volcanique intense', false, 628.10, 4500, 5);
INSERT INTO public.moon VALUES (34, 'Titan Prime_3', 'Atmosphère dense et lacs de méthane', false, 272.40, 4500, 6);
INSERT INTO public.moon VALUES (35, 'Europa II_3', 'Océan subglaciaire potentiellement habitable', true, 628.30, 4000, 5);
INSERT INTO public.moon VALUES (36, 'Enceladus Alpha_3', 'Geysers de vapeur d''eau détectés', true, 272.90, 4200, 6);
INSERT INTO public.moon VALUES (37, 'Io Nova_3', 'Activité volcanique intense', false, 628.10, 4500, 5);
INSERT INTO public.moon VALUES (38, 'MOON_BERNAL_20', 'Default description', true, 124.34, 100, 2);


--
-- Data for Name: moon_backup; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon_backup VALUES (1, 'MOON_BERNAL', 'Default description', true, 124.34, 100, 1);
INSERT INTO public.moon_backup VALUES (2, 'MOON_BERNAL_1', 'Default description', true, 124.34, 100, 1);
INSERT INTO public.moon_backup VALUES (3, 'MOON_BERNAL_2', 'Default description', true, 124.34, 100, 2);
INSERT INTO public.moon_backup VALUES (21, 'Titan Prime', 'Atmosphère dense et lacs de méthane', false, 272.40, 4500, 6);
INSERT INTO public.moon_backup VALUES (22, 'Europa II', 'Océan subglaciaire potentiellement habitable', true, 628.30, 4000, 5);
INSERT INTO public.moon_backup VALUES (23, 'Enceladus Alpha', 'Geysers de vapeur d''eau détectés', true, 272.90, 4200, 6);
INSERT INTO public.moon_backup VALUES (24, 'Io Nova', 'Activité volcanique intense', false, 628.10, 4500, 5);
INSERT INTO public.moon_backup VALUES (25, 'Titan Prime_1', 'Atmosphère dense et lacs de méthane', false, 272.40, 4500, 6);
INSERT INTO public.moon_backup VALUES (26, 'Europa II_1', 'Océan subglaciaire potentiellement habitable', true, 628.30, 4000, 5);
INSERT INTO public.moon_backup VALUES (27, 'Enceladus Alpha_1', 'Geysers de vapeur d''eau détectés', true, 272.90, 4200, 6);
INSERT INTO public.moon_backup VALUES (28, 'Io Nova_1', 'Activité volcanique intense', false, 628.10, 4500, 5);
INSERT INTO public.moon_backup VALUES (30, 'Titan Prime_2', 'Atmosphère dense et lacs de méthane', false, 272.40, 4500, 6);
INSERT INTO public.moon_backup VALUES (31, 'Europa II_2', 'Océan subglaciaire potentiellement habitable', true, 628.30, 4000, 5);
INSERT INTO public.moon_backup VALUES (32, 'Enceladus Alpha_2', 'Geysers de vapeur d''eau détectés', true, 272.90, 4200, 6);
INSERT INTO public.moon_backup VALUES (33, 'Io Nova_2', 'Activité volcanique intense', false, 628.10, 4500, 5);
INSERT INTO public.moon_backup VALUES (34, 'Titan Prime_3', 'Atmosphère dense et lacs de méthane', false, 272.40, 4500, 6);
INSERT INTO public.moon_backup VALUES (35, 'Europa II_3', 'Océan subglaciaire potentiellement habitable', true, 628.30, 4000, 5);
INSERT INTO public.moon_backup VALUES (36, 'Enceladus Alpha_3', 'Geysers de vapeur d''eau détectés', true, 272.90, 4200, 6);
INSERT INTO public.moon_backup VALUES (37, 'Io Nova_3', 'Activité volcanique intense', false, 628.10, 4500, 5);
INSERT INTO public.moon_backup VALUES (38, 'MOON_BERNAL_20', 'Default description', true, 124.34, 100, 2);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'PLANET_MESSI', 'Default description', true, 124.34, 100, 7);
INSERT INTO public.planet VALUES (2, 'PLANET_MESSI_YAMAL', 'Default description', true, 124.34, 100, 7);
INSERT INTO public.planet VALUES (3, 'PLANET_YAMAL', 'Default description', true, 124.34, 100, 7);
INSERT INTO public.planet VALUES (4, 'PLANET_YAMAL_LAMINE', 'Default description', true, 124.34, 100, 7);
INSERT INTO public.planet VALUES (5, 'YAMAL_LAMINE', 'Default description', true, 124.34, 100, 7);
INSERT INTO public.planet VALUES (6, 'YAMAL_PEDRI_GAVI', 'Default description', true, 124.34, 100, 7);
INSERT INTO public.planet VALUES (8, 'YAMAL_GAVI', 'Default description', true, 124.34, 100, 7);
INSERT INTO public.planet VALUES (9, 'YAMAL_GAVI_RASHFORD', 'Default description', true, 124.34, 100, 7);
INSERT INTO public.planet VALUES (10, 'YAMAL_GAVI_RASHFORD_OLMO', 'Default description', true, 124.34, 100, 7);
INSERT INTO public.planet VALUES (11, 'OLMO_FERMIN', 'Default description', true, 124.34, 100, 7);
INSERT INTO public.planet VALUES (12, 'OLMO_FERMIN_BERNAL', 'Default description', true, 124.34, 100, 7);
INSERT INTO public.planet VALUES (13, 'OLMO_CUBARSI', 'Default description', true, 124.34, 100, 7);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Messi', 'Default description', true, 124.34, 100, 1);
INSERT INTO public.star VALUES (3, 'YAMAL', 'Default description', true, 124.34, 100, 3);
INSERT INTO public.star VALUES (4, 'DOUE', 'Default description', true, 124.34, 100, 4);
INSERT INTO public.star VALUES (5, 'PEDRI', 'Default description', true, 124.34, 100, 5);
INSERT INTO public.star VALUES (6, 'GAVI', 'Default description', true, 124.34, 100, 6);
INSERT INTO public.star VALUES (7, 'ANSU FATI', 'Default description', true, 124.34, 100, 7);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 7, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 39, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 13, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 7, true);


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
-- Name: moon_backup moon_backup_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon_backup
    ADD CONSTRAINT moon_backup_name_key UNIQUE (name);


--
-- Name: moon_backup moon_backup_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon_backup
    ADD CONSTRAINT moon_backup_pkey PRIMARY KEY (moon_backup_id);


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
-- Name: star star_galaxy_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_id_key UNIQUE (galaxy_id);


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
-- Name: planet fk_star; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT fk_star FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: moon moon_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: moon moon_planet_id_fkey1; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_planet_id_fkey1 FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: star star_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

