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
    name character varying NOT NULL,
    description text,
    age_in_millions_of_years integer,
    distance_from_earth numeric,
    is_visible boolean
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_id_seq OWNER TO freecodecamp;

--
-- Name: galaxy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_id_seq OWNED BY public.galaxy.galaxy_id;


--
-- Name: meteor; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.meteor (
    name character varying NOT NULL,
    meteor_id integer NOT NULL,
    description text,
    is_dangerous boolean,
    speed_kmh integer
);


ALTER TABLE public.meteor OWNER TO freecodecamp;

--
-- Name: meteor_meteor_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.meteor_meteor_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.meteor_meteor_id_seq OWNER TO freecodecamp;

--
-- Name: meteor_meteor_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.meteor_meteor_id_seq OWNED BY public.meteor.meteor_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying NOT NULL,
    planet_id integer,
    has_water boolean,
    is_spherical boolean,
    radius_km integer,
    orbit_days numeric,
    description text
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: moon_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.moon_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.moon_id_seq OWNER TO freecodecamp;

--
-- Name: moon_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.moon_id_seq OWNED BY public.moon.moon_id;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying NOT NULL,
    star_id integer,
    description text,
    has_life boolean,
    is_spherical boolean,
    radius_km integer,
    planet_type character varying
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: planet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_id_seq OWNER TO freecodecamp;

--
-- Name: planet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_id_seq OWNED BY public.planet.planet_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying NOT NULL,
    temperature_kelvin integer,
    mass numeric,
    is_spherical boolean,
    description text,
    galaxy_id integer
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: star_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.star_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_id_seq OWNER TO freecodecamp;

--
-- Name: star_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.star_id_seq OWNED BY public.star.star_id;


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_id_seq'::regclass);


--
-- Name: meteor meteor_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.meteor ALTER COLUMN meteor_id SET DEFAULT nextval('public.meteor_meteor_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'Barred spiral galaxy containing the Solar System', 13600, 0, true);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'Nearest major galaxy to the Milky Way', 10000, 2537000, true);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 'Spiral galaxy in the Local Group', 12000, 3000000, true);
INSERT INTO public.galaxy VALUES (4, 'Whirlpool', 'Interacting grand-design spiral galaxy', 400, 23000000, true);
INSERT INTO public.galaxy VALUES (5, 'Sombrero', 'Unusual galaxy with a bright nucleus', 13000, 29000000, true);
INSERT INTO public.galaxy VALUES (6, 'Black Eye', 'Galaxy with a dark band of absorbing dust', 13200, 17000000, false);


--
-- Data for Name: meteor; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.meteor VALUES ('Astra-1', 1, 'Medium sized meteor fragment', false, 48000);
INSERT INTO public.meteor VALUES ('Blaze-7', 2, 'Fast meteor with unstable trajectory', true, 72000);
INSERT INTO public.meteor VALUES ('Iron Echo', 3, 'Dense iron meteor crossing deep space', true, 65000);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 3, true, true, 1737, 27.3, 'Natural satellite of Earth');
INSERT INTO public.moon VALUES (2, 'Phobos', 4, false, false, 11, 0.3, 'Larger moon of Mars');
INSERT INTO public.moon VALUES (3, 'Deimos', 4, false, false, 6, 1.3, 'Smaller moon of Mars');
INSERT INTO public.moon VALUES (4, 'Venara', 2, false, true, 1200, 12.4, 'Fictional moon of Venus');
INSERT INTO public.moon VALUES (5, 'Cinder', 1, false, true, 800, 9.1, 'Fictional moon of Mercury');
INSERT INTO public.moon VALUES (6, 'Aqua', 5, true, true, 1500, 18.0, 'Fictional moon of Proxima b');
INSERT INTO public.moon VALUES (7, 'Stone', 5, false, true, 900, 7.5, 'Second moon of Proxima b');
INSERT INTO public.moon VALUES (8, 'Mist', 6, true, true, 1300, 22.2, 'Moon orbiting Proxima c');
INSERT INTO public.moon VALUES (9, 'Frost', 6, true, true, 1100, 15.8, 'Icy moon of Proxima c');
INSERT INTO public.moon VALUES (10, 'Halo', 7, false, true, 700, 5.6, 'Small moon of Sirius b I');
INSERT INTO public.moon VALUES (11, 'Nyx', 7, false, false, 400, 2.1, 'Dark irregular moon');
INSERT INTO public.moon VALUES (12, 'Titanis', 8, false, true, 2200, 30.0, 'Large moon of Sirius b II');
INSERT INTO public.moon VALUES (13, 'Opal', 8, true, true, 950, 11.2, 'Bright reflective moon');
INSERT INTO public.moon VALUES (14, 'Crag', 9, false, true, 600, 4.4, 'Rocky moon of Rigel One');
INSERT INTO public.moon VALUES (15, 'Nova', 9, false, true, 1400, 16.9, 'Inner moon of Rigel One');
INSERT INTO public.moon VALUES (16, 'Echo', 10, true, true, 1000, 19.0, 'Moon of Rigel Two');
INSERT INTO public.moon VALUES (17, 'Dust', 10, false, false, 300, 1.8, 'Irregular dusty moon');
INSERT INTO public.moon VALUES (18, 'Ruby', 11, false, true, 1700, 25.0, 'Moon of Betel Prime');
INSERT INTO public.moon VALUES (19, 'Ash', 11, false, true, 500, 6.0, 'Volcanic moon of Betel Prime');
INSERT INTO public.moon VALUES (20, 'Lumen', 12, true, true, 1600, 20.5, 'Moon of Vega IX');


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 1, 'Small rocky planet closest to the Sun', false, true, 2440, 'terrestrial');
INSERT INTO public.planet VALUES (2, 'Venus', 1, 'Hot rocky planet with dense atmosphere', false, true, 6052, 'terrestrial');
INSERT INTO public.planet VALUES (3, 'Earth', 1, 'Home planet with abundant life', true, true, 6371, 'terrestrial');
INSERT INTO public.planet VALUES (4, 'Mars', 1, 'Cold rocky planet known as the red planet', false, true, 3389, 'terrestrial');
INSERT INTO public.planet VALUES (5, 'Proxima b', 2, 'Exoplanet orbiting Proxima Centauri', false, true, 7160, 'terrestrial');
INSERT INTO public.planet VALUES (6, 'Proxima c', 2, 'Outer candidate exoplanet', false, true, 9000, 'super-earth');
INSERT INTO public.planet VALUES (7, 'Sirius b I', 3, 'Fictional planet around Sirius', false, true, 5000, 'ice');
INSERT INTO public.planet VALUES (8, 'Sirius b II', 3, 'Second fictional planet around Sirius', false, true, 7600, 'gas giant');
INSERT INTO public.planet VALUES (9, 'Rigel One', 4, 'Large hot exoplanet near Rigel', false, true, 12000, 'gas giant');
INSERT INTO public.planet VALUES (10, 'Rigel Two', 4, 'Outer exoplanet orbiting Rigel', false, true, 6800, 'ice');
INSERT INTO public.planet VALUES (11, 'Betel Prime', 5, 'Fictional planet around Betelgeuse', false, true, 8400, 'gas giant');
INSERT INTO public.planet VALUES (12, 'Vega IX', 6, 'Fictional exoplanet around Vega', false, true, 4300, 'terrestrial');


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 5778, 1.00, true, 'Main sequence star of the Solar System', 1);
INSERT INTO public.star VALUES (2, 'Proxima Centauri', 3042, 0.12, true, 'Closest known star to the Sun', 1);
INSERT INTO public.star VALUES (3, 'Sirius', 9940, 2.06, true, 'Brightest star in the night sky', 1);
INSERT INTO public.star VALUES (4, 'Rigel', 12100, 21.00, true, 'Blue supergiant in Orion', 2);
INSERT INTO public.star VALUES (5, 'Betelgeuse', 3500, 16.50, true, 'Red supergiant nearing end of life', 3);
INSERT INTO public.star VALUES (6, 'Vega', 9602, 2.14, true, 'Bright star in the constellation Lyra', 4);


--
-- Name: galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_id_seq', 6, true);


--
-- Name: meteor_meteor_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.meteor_meteor_id_seq', 3, true);


--
-- Name: moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_id_seq', 20, true);


--
-- Name: planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_id_seq', 12, true);


--
-- Name: star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_id_seq', 6, true);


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
-- Name: meteor meteor_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.meteor
    ADD CONSTRAINT meteor_name_key UNIQUE (name);


--
-- Name: meteor meteor_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.meteor
    ADD CONSTRAINT meteor_pkey PRIMARY KEY (meteor_id);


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
-- Name: star star_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

