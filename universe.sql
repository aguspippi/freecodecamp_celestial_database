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
    sun integer NOT NULL,
    distance numeric,
    age integer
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
    planet_id integer NOT NULL,
    distance numeric,
    avg_temp integer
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
    star_id integer NOT NULL,
    moons integer,
    characteristics text,
    is_inhabited boolean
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
-- Name: travel; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.travel (
    travel_id integer NOT NULL,
    distance numeric NOT NULL,
    planet_id integer NOT NULL,
    duration numeric,
    name character varying(30)
);


ALTER TABLE public.travel OWNER TO freecodecamp;

--
-- Name: space_travel_travel_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.space_travel_travel_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.space_travel_travel_id_seq OWNER TO freecodecamp;

--
-- Name: space_travel_travel_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.space_travel_travel_id_seq OWNED BY public.travel.travel_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(30),
    galaxy_id integer NOT NULL,
    age integer,
    is_dead boolean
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
-- Name: travel travel_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.travel ALTER COLUMN travel_id SET DEFAULT nextval('public.space_travel_travel_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Vía Láctea', 1, 0.0, 13600);
INSERT INTO public.galaxy VALUES (2, 'Andrómeda', 2, 2537000.0, 10000);
INSERT INTO public.galaxy VALUES (3, 'Triángulo', 3, 2730000.0, 12000);
INSERT INTO public.galaxy VALUES (4, 'Centaurus A', 4, 11000000.0, 13000);
INSERT INTO public.galaxy VALUES (5, 'Messier 81', 5, 11800000.0, 13300);
INSERT INTO public.galaxy VALUES (6, 'Galaxia del Sombrero', 6, 28000000.0, 13200);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Luna', 1, 384400.0, -20);
INSERT INTO public.moon VALUES (2, 'Phobos', 2, 9377.0, -40);
INSERT INTO public.moon VALUES (3, 'Deimos', 2, 23460.0, -60);
INSERT INTO public.moon VALUES (4, 'Io', 3, 421700.0, -143);
INSERT INTO public.moon VALUES (5, 'Europa', 3, 670900.0, -160);
INSERT INTO public.moon VALUES (6, 'Ganymede', 3, 1070400.0, -163);
INSERT INTO public.moon VALUES (7, 'Callisto', 3, 1882700.0, -139);
INSERT INTO public.moon VALUES (8, 'Mimas', 4, 185400.0, -200);
INSERT INTO public.moon VALUES (9, 'Enceladus', 4, 238000.0, -198);
INSERT INTO public.moon VALUES (10, 'Tethys', 4, 294600.0, -187);
INSERT INTO public.moon VALUES (11, 'Dione', 4, 377400.0, -186);
INSERT INTO public.moon VALUES (12, 'Rhea', 4, 527100.0, -174);
INSERT INTO public.moon VALUES (13, 'Titan', 4, 1221800.0, -179);
INSERT INTO public.moon VALUES (14, 'Hyperion', 4, 1481100.0, -180);
INSERT INTO public.moon VALUES (15, 'Iapetus', 4, 3560800.0, -143);
INSERT INTO public.moon VALUES (16, 'Miranda', 5, 129400.0, -187);
INSERT INTO public.moon VALUES (17, 'Ariel', 5, 191000.0, -213);
INSERT INTO public.moon VALUES (18, 'Umbriel', 5, 266000.0, -198);
INSERT INTO public.moon VALUES (19, 'Titania', 5, 435900.0, -203);
INSERT INTO public.moon VALUES (20, 'Oberon', 5, 583500.0, -203);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Tierra', 1, 1, 'Planeta rocoso con agua líquida y atmósfera densa.', true);
INSERT INTO public.planet VALUES (2, 'Marte', 1, 2, 'Planeta rojo, desértico y con baja gravedad.', false);
INSERT INTO public.planet VALUES (3, 'Júpiter', 2, 4, 'Gigante gaseoso con una gran mancha roja.', false);
INSERT INTO public.planet VALUES (4, 'Saturno', 2, 8, 'Famoso por su imponente sistema de anillos.', false);
INSERT INTO public.planet VALUES (5, 'Urano', 3, 5, 'Gigante de hielo con un eje de rotación muy inclinado.', false);
INSERT INTO public.planet VALUES (6, 'Neptuno', 3, 0, 'Planeta azul con vientos ultra veloces.', false);
INSERT INTO public.planet VALUES (7, 'Proxima b', 4, 0, 'Exoplaneta rocoso en zona habitable.', false);
INSERT INTO public.planet VALUES (8, 'Centauri Prime', 4, 0, 'Planeta gigante, árido y rocoso.', false);
INSERT INTO public.planet VALUES (9, 'Rigel Kent', 5, 0, 'Mundo masivo cubierto de océanos congelados.', false);
INSERT INTO public.planet VALUES (10, 'Aethel', 5, 0, 'Planeta gaseoso muy cercano a su estrella.', false);
INSERT INTO public.planet VALUES (11, 'Arrakis', 6, 0, 'Mundo desértico con temperaturas extremas.', false);
INSERT INTO public.planet VALUES (12, 'Giedi Prime', 6, 0, 'Planeta industrial de superficie oscura.', false);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sol', 1, 4600, false);
INSERT INTO public.star VALUES (2, 'Sirio', 2, 242, false);
INSERT INTO public.star VALUES (3, 'Vega', 3, 455, false);
INSERT INTO public.star VALUES (4, 'Alpha Centauri', 4, 4850, false);
INSERT INTO public.star VALUES (5, 'Rigel', 5, 8000, false);
INSERT INTO public.star VALUES (6, 'Betelgeuse', 6, 10000, true);


--
-- Data for Name: travel; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.travel VALUES (1, 1.0, 1, 0.0, 'Misión Apolo');
INSERT INTO public.travel VALUES (2, 54.6, 2, 210.5, 'Misión Ares');
INSERT INTO public.travel VALUES (3, 588.0, 3, 650.2, 'Misión Júpiter');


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
-- Name: space_travel_travel_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.space_travel_travel_id_seq', 3, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


--
-- Name: galaxy galaxy_id_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_id_pkey PRIMARY KEY (galaxy_id);


--
-- Name: galaxy galaxy_unique_id; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_unique_id UNIQUE (galaxy_id);


--
-- Name: moon moon_id_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_id_pkey PRIMARY KEY (moon_id);


--
-- Name: moon moon_unique_id; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_unique_id UNIQUE (moon_id);


--
-- Name: planet planet_id_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_id_pkey PRIMARY KEY (planet_id);


--
-- Name: planet planet_unique_id; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_unique_id UNIQUE (planet_id);


--
-- Name: star star_id_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_id_pkey PRIMARY KEY (star_id);


--
-- Name: travel travel_id_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.travel
    ADD CONSTRAINT travel_id_pkey PRIMARY KEY (travel_id);


--
-- Name: travel travel_unique_id; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.travel
    ADD CONSTRAINT travel_unique_id UNIQUE (travel_id);


--
-- Name: star unique_star_id; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT unique_star_id UNIQUE (star_id);


--
-- Name: star galaxy_id; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT galaxy_id FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- Name: travel planet_id; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.travel
    ADD CONSTRAINT planet_id FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: moon planet_id; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT planet_id FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet star_id; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT star_id FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- PostgreSQL database dump complete
--

