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
    name character varying(30),
    description text,
    distance_from_earth integer NOT NULL,
    galaxy_type character varying(20),
    rating integer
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
    name character varying(30),
    description text,
    planet_id integer NOT NULL,
    is_round boolean,
    rating integer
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
    name character varying(30),
    description text,
    star_id integer NOT NULL,
    has_life boolean,
    rating integer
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
-- Name: random_table; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.random_table (
    why text,
    is_dumb boolean NOT NULL,
    time_wasted integer,
    random_table_id integer NOT NULL,
    name character varying(30),
    rating integer
);


ALTER TABLE public.random_table OWNER TO freecodecamp;

--
-- Name: random_table_random_key_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.random_table_random_key_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.random_table_random_key_seq OWNER TO freecodecamp;

--
-- Name: random_table_random_key_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.random_table_random_key_seq OWNED BY public.random_table.random_table_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(30),
    description text,
    star_type character varying(20),
    galaxy_id integer,
    diameter_in_miles numeric NOT NULL,
    rating integer
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: star_start_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.star_start_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_start_id_seq OWNER TO freecodecamp;

--
-- Name: star_start_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.star_start_id_seq OWNED BY public.star.star_id;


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
-- Name: random_table random_table_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.random_table ALTER COLUMN random_table_id SET DEFAULT nextval('public.random_table_random_key_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_start_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Andromeda', 'closest to Milkyway', 22, 'Spiral', NULL);
INSERT INTO public.galaxy VALUES (2, 'Zeta reticuli', 'Aliens live here', 30, 'Double Spiral', NULL);
INSERT INTO public.galaxy VALUES (3, 'Gigantus', 'fictitious', 50, 'Double Spiral', NULL);
INSERT INTO public.galaxy VALUES (4, 'Milky Way', 'You are here', 0, 'spiral', NULL);
INSERT INTO public.galaxy VALUES (5, 'Mu', 'Made up', 100, 'Really big', NULL);
INSERT INTO public.galaxy VALUES (6, 'Hughanus', 'This is silly', 1000, 'Totally fake', NULL);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Luna', 'silver and seems like it shouldnt exist', 3, true, NULL);
INSERT INTO public.moon VALUES (2, 'Prometheus', 'blue', 1, true, NULL);
INSERT INTO public.moon VALUES (3, 'Copra', 'looks like turd', 1, false, NULL);
INSERT INTO public.moon VALUES (4, 'Phobos', 'demons live here', 6, true, NULL);
INSERT INTO public.moon VALUES (5, 'Deimos', 'demons live here', 6, true, NULL);
INSERT INTO public.moon VALUES (6, 'Titan', 'aliens live here', 9, true, NULL);
INSERT INTO public.moon VALUES (7, 'Helios', 'aliens live here', 9, true, NULL);
INSERT INTO public.moon VALUES (8, 'Juno', 'Probably alive', 8, true, NULL);
INSERT INTO public.moon VALUES (9, 'insert name', 'why 20 moons?', 12, false, NULL);
INSERT INTO public.moon VALUES (10, 'fake moon', 'why 20 moons?', 11, false, NULL);
INSERT INTO public.moon VALUES (11, 'getting bored', '20 is too many', 2, true, NULL);
INSERT INTO public.moon VALUES (12, 'why?', '20 is too many', 2, true, NULL);
INSERT INTO public.moon VALUES (13, 'Get on with it', '8 more to go', 2, false, NULL);
INSERT INTO public.moon VALUES (14, 'zzz', '7 more to go', 2, false, NULL);
INSERT INTO public.moon VALUES (15, 'Europa', 'almost done', 7, false, NULL);
INSERT INTO public.moon VALUES (16, 'mamma-jamma', 'fictitious', 7, true, NULL);
INSERT INTO public.moon VALUES (17, 'lalalala', 'fictitious', 4, true, NULL);
INSERT INTO public.moon VALUES (18, 'Tedious', 'fake moon', 8, true, NULL);
INSERT INTO public.moon VALUES (19, 'Tedium', '2 more to go', 12, true, NULL);
INSERT INTO public.moon VALUES (20, 'Tyranus', 'last one', 12, true, NULL);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'mercury', 'First from sun', 1, false, NULL);
INSERT INTO public.planet VALUES (2, 'Venus', 'second from sun', 1, false, NULL);
INSERT INTO public.planet VALUES (3, 'Earth', 'third rock from sun', 1, false, NULL);
INSERT INTO public.planet VALUES (4, 'Viltrum', 'fake planet', 2, true, NULL);
INSERT INTO public.planet VALUES (5, 'X33b5-9', 'also fake planet', 3, false, NULL);
INSERT INTO public.planet VALUES (6, 'mars', 'Planet of War!', 1, false, NULL);
INSERT INTO public.planet VALUES (7, 'jupiter', 'Gas giant', 1, false, NULL);
INSERT INTO public.planet VALUES (8, 'krypton', 'Superman lives here', 4, true, NULL);
INSERT INTO public.planet VALUES (9, 'Pandora', 'Navi live here', 5, true, NULL);
INSERT INTO public.planet VALUES (10, 'Nibiru', 'Probably fake', 1, true, NULL);
INSERT INTO public.planet VALUES (11, 'Tatooine', 'a long time agoo...', 4, false, NULL);
INSERT INTO public.planet VALUES (12, 'Arrakis', 'Lots of sand', 6, true, NULL);


--
-- Data for Name: random_table; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.random_table VALUES ('Because ihave to', true, 20, 1, 'Boring', NULL);
INSERT INTO public.random_table VALUES ('Because ihave to still', true, 15, 2, 'BusyWork', NULL);
INSERT INTO public.random_table VALUES ('You told me to', true, 10, 3, 'Done yet?', NULL);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sol', 'Look Up', 'yellow', 3, 865000.0, NULL);
INSERT INTO public.star VALUES (2, 'Cignus', 'very very hot', 'white dwarf', 1, 1000000, NULL);
INSERT INTO public.star VALUES (3, 'Gevurah', 'very very very hot', 'red giant', 2, 100045, NULL);
INSERT INTO public.star VALUES (4, 'x-356B', 'very hot', 'Brown Dwarf', 4, 1000445, NULL);
INSERT INTO public.star VALUES (5, 'Chessed', 'pretty hot', 'Blue Giant', 5, 1003425, NULL);
INSERT INTO public.star VALUES (6, 'C-35b', 'hot', 'Blue Giant', 6, 1003425, NULL);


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
-- Name: random_table_random_key_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.random_table_random_key_seq', 3, true);


--
-- Name: star_start_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_start_id_seq', 6, true);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: galaxy galaxy_rating_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_rating_key UNIQUE (rating);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: moon moon_rating_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_rating_key UNIQUE (rating);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: planet planet_rating_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_rating_key UNIQUE (rating);


--
-- Name: random_table random_table_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.random_table
    ADD CONSTRAINT random_table_pkey PRIMARY KEY (random_table_id);


--
-- Name: random_table random_table_rating_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.random_table
    ADD CONSTRAINT random_table_rating_key UNIQUE (rating);


--
-- Name: random_table random_table_why_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.random_table
    ADD CONSTRAINT random_table_why_key UNIQUE (why);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: star star_rating_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_rating_key UNIQUE (rating);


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
-- Name: star star_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

