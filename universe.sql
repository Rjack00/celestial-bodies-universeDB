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
-- Name: asteroid; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.asteroid (
    asteroid_id bigint NOT NULL,
    name character varying(30) NOT NULL,
    fun_fact text NOT NULL
);


ALTER TABLE public.asteroid OWNER TO postgres;

--
-- Name: asteroid_asteroid_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.asteroid_asteroid_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.asteroid_asteroid_id_seq OWNER TO postgres;

--
-- Name: asteroid_asteroid_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.asteroid_asteroid_id_seq OWNED BY public.asteroid.asteroid_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.galaxy (
    galaxy_id bigint NOT NULL,
    name character varying(30) NOT NULL,
    varified_life boolean DEFAULT false,
    optical_diameter_in_light_years integer,
    fun_fact text
);


ALTER TABLE public.galaxy OWNER TO postgres;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.galaxy_galaxy_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_galaxy_id_seq OWNER TO postgres;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.galaxy_galaxy_id_seq OWNED BY public.galaxy.galaxy_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.moon (
    moon_id bigint NOT NULL,
    name character varying(30) NOT NULL,
    parent_planet character varying(30),
    diameter_in_miles integer,
    planet_id integer
);


ALTER TABLE public.moon OWNER TO postgres;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.moon_moon_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.moon_moon_id_seq OWNER TO postgres;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.moon_moon_id_seq OWNED BY public.moon.moon_id;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.planet (
    planet_id bigint NOT NULL,
    name character varying(30) NOT NULL,
    confirmed_evidence_of_water boolean DEFAULT false,
    orbital_period_days numeric(10,2),
    star_id integer
);


ALTER TABLE public.planet OWNER TO postgres;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.planet_planet_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_planet_id_seq OWNER TO postgres;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.planet_planet_id_seq OWNED BY public.planet.planet_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.star (
    star_id bigint NOT NULL,
    name character varying(30) NOT NULL,
    aproximate_radius_in_miles integer,
    temperature_kelvin integer,
    galaxy_id integer
);


ALTER TABLE public.star OWNER TO postgres;

--
-- Name: star_star_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.star_star_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_star_id_seq OWNER TO postgres;

--
-- Name: star_star_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.star_star_id_seq OWNED BY public.star.star_id;


--
-- Name: asteroid asteroid_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.asteroid ALTER COLUMN asteroid_id SET DEFAULT nextval('public.asteroid_asteroid_id_seq'::regclass);


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_moon_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_planet_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: asteroid; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.asteroid VALUES (1, 'Ceres', 'Ceres is the biggest object in the asteroid belt, holding about one-third of the belt''s total mass and roughly the size of Texas.');
INSERT INTO public.asteroid VALUES (2, 'Vesta', 'Vesta is the brightest and second-most-massive asteroid in the main-belt.');
INSERT INTO public.asteroid VALUES (3, 'Pallas', 'Pallas has a bluish tint from its carbon-rich surface and is potato-shaped (not quite round), so it was once considered for dwarf planet status but doesn''t qualify.');


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', true, 87000, 'The Milky Way contains an estimated 100-400 billion stars');
INSERT INTO public.galaxy VALUES (2, 'Andromeda', false, 152000, 'Andromeda is hurtling toward the Milky Way at ~110 km/s and will collide in about 4.5 billion years, merging into one giant galaxy.');
INSERT INTO public.galaxy VALUES (3, 'Triangulum', false, 61100, 'This galaxy is one of the farthest objects you can spot with the unaided eye—about 3 million light-years away.
');
INSERT INTO public.galaxy VALUES (4, 'Large Magellanic Cloud', false, 32000, 'The 1987A supernova exploded here, the closest naked-eye supernova in centuries, letting astronomers watch a star''s death up close.');
INSERT INTO public.galaxy VALUES (5, 'Small Magellanic Cloud', false, 18900, 'Recent studies suggest it''s actually two separate star-forming structures lined up along our line of sight, not one single galaxy.');
INSERT INTO public.galaxy VALUES (6, 'Whirlpool Galaxy', false, 77000, 'It''s the first galaxy ever classified as a spiral (in 1845), thanks to its stunni
ng swirling arms captured through early telescopes.');


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.moon VALUES (1, 'Moon', 'Earth', 2159, 1);
INSERT INTO public.moon VALUES (2, 'Phobos', 'Mars', 14, 2);
INSERT INTO public.moon VALUES (3, 'Deimos', 'Mars', 7, 2);
INSERT INTO public.moon VALUES (4, 'Io', 'Jupiter', 2264, 3);
INSERT INTO public.moon VALUES (5, 'Europa', 'Jupiter', 1940, 3);
INSERT INTO public.moon VALUES (6, 'Ganymed', 'Jupiter', 3273, 3);
INSERT INTO public.moon VALUES (7, 'Callisto', 'Jupiter', 2995, 3);
INSERT INTO public.moon VALUES (8, 'Amalthea', 'Jupiter', 104, 3);
INSERT INTO public.moon VALUES (9, 'Thebe', 'Jupiter', 61, 3);
INSERT INTO public.moon VALUES (10, 'Metis', 'Jupiter', 27, 3);
INSERT INTO public.moon VALUES (11, 'Titan', 'Saturn', 3200, 4);
INSERT INTO public.moon VALUES (12, 'Rhea', 'Saturn', 949, 4);
INSERT INTO public.moon VALUES (13, 'Iapetus', 'Saturn', 914, 4);
INSERT INTO public.moon VALUES (14, 'Dione', 'Saturn', 698, 4);
INSERT INTO public.moon VALUES (15, 'Tethys', 'Saturn', 660, 4);
INSERT INTO public.moon VALUES (16, 'Enceladus', 'Saturn', 313, 4);
INSERT INTO public.moon VALUES (17, 'Mimas', 'Saturn', 246, 4);
INSERT INTO public.moon VALUES (18, 'Titania', 'Uranus', 981, 5);
INSERT INTO public.moon VALUES (19, 'Oberon', 'Uranus', 946, 5);
INSERT INTO public.moon VALUES (20, 'Triton', 'Neptune', 1682, 6);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.planet VALUES (1, 'Earth', true, 365.25, 1);
INSERT INTO public.planet VALUES (2, 'Mars', true, 687.00, 1);
INSERT INTO public.planet VALUES (3, 'Jupiter', true, 4333.00, 1);
INSERT INTO public.planet VALUES (4, 'Saturn', true, 10759.00, 1);
INSERT INTO public.planet VALUES (5, 'Uranus', true, 30688.00, 1);
INSERT INTO public.planet VALUES (6, 'Neptune', true, 60190.00, 1);
INSERT INTO public.planet VALUES (7, 'Proxima Centauri b', false, 11.19, 2);
INSERT INTO public.planet VALUES (8, 'Proxima Centauri c', false, 5262.00, 2);
INSERT INTO public.planet VALUES (9, 'TRAPPIST-1b', false, 1.51, 3);
INSERT INTO public.planet VALUES (10, 'TRAPPIST-1c', false, 2.42, 3);
INSERT INTO public.planet VALUES (12, 'TRAPPIST-1e', false, 6.10, 3);
INSERT INTO public.planet VALUES (11, 'TRAPPIST-1d', false, 4.05, 3);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.star VALUES (1, 'Sun', 432289, 5778, 1);
INSERT INTO public.star VALUES (2, 'Proxima Centauri', 67000, 3000, 1);
INSERT INTO public.star VALUES (3, 'TRAPPIST-1', 26150, 2566, 1);
INSERT INTO public.star VALUES (4, 'Kepler-90', 521000, 6100, 1);
INSERT INTO public.star VALUES (5, '51 Pegasi', 550000, 5571, 1);
INSERT INTO public.star VALUES (6, 'Pollux', 4000000, 4810, 1);


--
-- Name: asteroid_asteroid_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.asteroid_asteroid_id_seq', 3, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 20, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 12, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


--
-- Name: asteroid asteroid_name_unique; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.asteroid
    ADD CONSTRAINT asteroid_name_unique UNIQUE (name);


--
-- Name: asteroid asteroid_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.asteroid
    ADD CONSTRAINT asteroid_pkey PRIMARY KEY (asteroid_id);


--
-- Name: galaxy galaxy_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_name_key UNIQUE (name);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_name_key UNIQUE (name);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: planet planet_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_name_key UNIQUE (name);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: star star_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_name_key UNIQUE (name);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: moon moon_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet planet_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: star star_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

