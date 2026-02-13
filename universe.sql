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
    name character varying(30) NOT NULL,
    size_in_m integer,
    age_in_yrs integer,
    distance_from_sun numeric(4,1),
    alive boolean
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
    size_in_m integer,
    age_in_yrs integer,
    distance_from_sun numeric(4,1),
    alive boolean,
    planet_id integer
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
-- Name: person; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.person (
    person_id integer NOT NULL,
    name character varying(30) NOT NULL,
    weight_in_kg integer,
    age_in_yrs integer,
    distance_from_sun numeric(4,1),
    alive boolean,
    moon_id integer,
    notes text
);


ALTER TABLE public.person OWNER TO freecodecamp;

--
-- Name: person_person_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.person_person_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.person_person_id_seq OWNER TO freecodecamp;

--
-- Name: person_person_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.person_person_id_seq OWNED BY public.person.person_id;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(30) NOT NULL,
    size_in_m integer,
    age_in_yrs integer,
    distance_from_sun numeric(4,1),
    alive boolean,
    star_id integer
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
    size_in_m integer,
    age_in_yrs integer,
    distance_from_sun numeric(4,1),
    alive boolean,
    galaxy_id integer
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
-- Name: person person_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.person ALTER COLUMN person_id SET DEFAULT nextval('public.person_person_id_seq'::regclass);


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

INSERT INTO public.galaxy VALUES (1, 'first_galaxy', 200, 1100, 999.4, true);
INSERT INTO public.galaxy VALUES (2, 'second_galaxy', 400, 1080, 969.4, false);
INSERT INTO public.galaxy VALUES (3, 'third_galaxy', 400, 1040, 919.4, true);
INSERT INTO public.galaxy VALUES (4, 'fourth_galaxy', 435, 980, 569.4, false);
INSERT INTO public.galaxy VALUES (5, 'fifth_galaxy', 142, 31040, 273.4, true);
INSERT INTO public.galaxy VALUES (6, 'six_galaxy', 360, 360, 663.4, true);
INSERT INTO public.galaxy VALUES (7, 'seventh_galaxy', 207, 40, 212.4, false);
INSERT INTO public.galaxy VALUES (8, 'eight_galaxy', 198, 504, 12.1, false);
INSERT INTO public.galaxy VALUES (9, 'ninth_galaxy', 40, 980, 59.4, false);
INSERT INTO public.galaxy VALUES (10, 'tenth_galaxy', 210, 150, 619.4, false);
INSERT INTO public.galaxy VALUES (11, 'eleventh_galaxy', 735, 951, 469.4, true);
INSERT INTO public.galaxy VALUES (12, 'twelvth_galaxy', 412, 340, 973.4, false);
INSERT INTO public.galaxy VALUES (13, 'thirteen_galaxy', 630, 342, 95.4, true);
INSERT INTO public.galaxy VALUES (14, 'fourteen_galaxy', 217, 70, 82.4, true);
INSERT INTO public.galaxy VALUES (15, 'fifteen_galaxy', 198, 504, 12.1, false);
INSERT INTO public.galaxy VALUES (16, 'sixteen_galaxy', 40, 980, 59.4, false);
INSERT INTO public.galaxy VALUES (17, 'seventeen_galaxy', 210, 150, 619.4, false);
INSERT INTO public.galaxy VALUES (18, 'eighteen_galaxy', 735, 951, 469.4, true);
INSERT INTO public.galaxy VALUES (19, 'nineteen_galaxy', 412, 340, 973.4, false);
INSERT INTO public.galaxy VALUES (20, 'two_zero_galaxy', 630, 342, 95.4, true);
INSERT INTO public.galaxy VALUES (21, 'two_one_galaxy', 217, 70, 82.4, true);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'first_moon', 198, 504, 12.1, false, 1);
INSERT INTO public.moon VALUES (2, 'second_moon', 40, 980, 59.4, false, 2);
INSERT INTO public.moon VALUES (3, 'third_moon', 210, 150, 619.4, false, 3);
INSERT INTO public.moon VALUES (4, 'fourth_moon', 735, 951, 469.4, true, 4);
INSERT INTO public.moon VALUES (5, 'fifth_moon', 412, 340, 973.4, false, 5);
INSERT INTO public.moon VALUES (6, 'six_moon', 630, 342, 95.4, true, 6);
INSERT INTO public.moon VALUES (7, 'seventh_moon', 217, 70, 82.4, true, 7);
INSERT INTO public.moon VALUES (8, 'eight_moon', 198, 504, 12.1, false, 8);
INSERT INTO public.moon VALUES (9, 'ninth_moon', 40, 980, 59.4, false, 9);
INSERT INTO public.moon VALUES (10, 'tenth_moon', 210, 150, 619.4, false, 10);
INSERT INTO public.moon VALUES (11, 'eleventh_moon', 735, 951, 469.4, true, 11);
INSERT INTO public.moon VALUES (12, 'twelth_moon', 412, 340, 973.4, false, 12);
INSERT INTO public.moon VALUES (13, 'thirteen_moon', 630, 342, 95.4, true, 13);
INSERT INTO public.moon VALUES (14, 'fourteen_moon', 217, 70, 82.4, true, 14);
INSERT INTO public.moon VALUES (15, 'fifteen_moon', 198, 504, 12.1, false, 15);
INSERT INTO public.moon VALUES (16, 'sixteen_moon', 40, 980, 59.4, false, 16);
INSERT INTO public.moon VALUES (17, 'seventeen_moon', 210, 150, 619.4, false, 17);
INSERT INTO public.moon VALUES (18, 'eighteen_moon', 735, 951, 469.4, true, 18);
INSERT INTO public.moon VALUES (19, 'nineteen_moon', 412, 340, 973.4, false, 19);
INSERT INTO public.moon VALUES (20, 'two_zero_moon', 630, 342, 95.4, true, 20);
INSERT INTO public.moon VALUES (21, 'two_one_moon', 217, 70, 82.4, true, 21);


--
-- Data for Name: person; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.person VALUES (1, 'first_person', 198, 504, 12.1, false, 1, NULL);
INSERT INTO public.person VALUES (2, 'second_person', 40, 980, 59.4, false, 2, 'NULL');
INSERT INTO public.person VALUES (3, 'third_person', 210, 150, 619.4, false, 3, 'third man');
INSERT INTO public.person VALUES (4, 'fourth_moon', 735, 951, 469.4, true, 4, NULL);
INSERT INTO public.person VALUES (5, 'fifth_moon', 412, 340, 973.4, false, 5, NULL);
INSERT INTO public.person VALUES (6, 'six_moon', 630, 342, 95.4, true, 6, NULL);
INSERT INTO public.person VALUES (7, 'seventh_person', 217, 70, 82.4, true, 7, 'Number seven');


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'first_planet', 198, 504, 12.1, false, 1);
INSERT INTO public.planet VALUES (2, 'second_planet', 40, 980, 59.4, false, 2);
INSERT INTO public.planet VALUES (3, 'third_planet', 210, 150, 619.4, false, 3);
INSERT INTO public.planet VALUES (4, 'fourth_planet', 735, 951, 469.4, true, 4);
INSERT INTO public.planet VALUES (5, 'fifth_planet', 412, 340, 973.4, false, 5);
INSERT INTO public.planet VALUES (6, 'six_planet', 630, 342, 95.4, true, 6);
INSERT INTO public.planet VALUES (7, 'seventh_planet', 217, 70, 82.4, true, 7);
INSERT INTO public.planet VALUES (8, 'eight_planet', 198, 504, 12.1, false, 8);
INSERT INTO public.planet VALUES (9, 'ninth_planet', 40, 980, 59.4, false, 9);
INSERT INTO public.planet VALUES (10, 'tenth_planet', 210, 150, 619.4, false, 10);
INSERT INTO public.planet VALUES (11, 'eleventh_planet', 735, 951, 469.4, true, 11);
INSERT INTO public.planet VALUES (12, 'twelth_planet', 412, 340, 973.4, false, 12);
INSERT INTO public.planet VALUES (13, 'thirteen_planet', 630, 342, 95.4, true, 13);
INSERT INTO public.planet VALUES (14, 'fourteen_planet', 217, 70, 82.4, true, 14);
INSERT INTO public.planet VALUES (15, 'fifteen_planet', 198, 504, 12.1, false, 15);
INSERT INTO public.planet VALUES (16, 'sixteen_planet', 40, 980, 59.4, false, 16);
INSERT INTO public.planet VALUES (17, 'seventeen_planet', 210, 150, 619.4, false, 17);
INSERT INTO public.planet VALUES (18, 'eighteen_plant', 735, 951, 469.4, true, 18);
INSERT INTO public.planet VALUES (19, 'nineteen_planet', 412, 340, 973.4, false, 19);
INSERT INTO public.planet VALUES (20, 'two_zero_planet', 630, 342, 95.4, true, 20);
INSERT INTO public.planet VALUES (21, 'two_one_planet', 217, 70, 82.4, true, 21);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'first_star', 98, 3004, 21.0, false, 1);
INSERT INTO public.star VALUES (2, 'second_star', 40, 180, 99.4, true, 2);
INSERT INTO public.star VALUES (3, 'third_star', 10, 1240, 319.4, true, 3);
INSERT INTO public.star VALUES (4, 'fourth_star', 135, 480, 469.4, false, 4);
INSERT INTO public.star VALUES (5, 'fifth_star', 12, 3040, 273.4, true, 5);
INSERT INTO public.star VALUES (6, 'six_star', 60, 320, 63.4, true, 6);
INSERT INTO public.star VALUES (7, 'seventh_star', 207, 40, 12.4, false, 7);
INSERT INTO public.star VALUES (8, 'eight_star', 198, 504, 12.1, false, 8);
INSERT INTO public.star VALUES (9, 'ninth_star', 40, 980, 59.4, false, 9);
INSERT INTO public.star VALUES (10, 'tenth_star', 210, 150, 619.4, false, 10);
INSERT INTO public.star VALUES (11, 'eleventh_star', 735, 951, 469.4, true, 11);
INSERT INTO public.star VALUES (12, 'twelth_star', 412, 340, 973.4, false, 12);
INSERT INTO public.star VALUES (13, 'thirteen_star', 630, 342, 95.4, true, 13);
INSERT INTO public.star VALUES (14, 'fourteen_star', 217, 70, 82.4, true, 14);
INSERT INTO public.star VALUES (15, 'fifteen_star', 198, 504, 12.1, false, 15);
INSERT INTO public.star VALUES (16, 'sixteen_star', 40, 980, 59.4, false, 16);
INSERT INTO public.star VALUES (17, 'seventeen_star', 210, 150, 619.4, false, 17);
INSERT INTO public.star VALUES (18, 'eighteen_star', 735, 951, 469.4, true, 18);
INSERT INTO public.star VALUES (19, 'nineteen_star', 412, 340, 973.4, false, 19);
INSERT INTO public.star VALUES (20, 'two_zero_star', 630, 342, 95.4, true, 20);
INSERT INTO public.star VALUES (21, 'two_one_star', 217, 70, 82.4, true, 21);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 1, false);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 1, false);


--
-- Name: person_person_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.person_person_id_seq', 1, false);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 1, false);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 1, false);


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
-- Name: person person_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.person
    ADD CONSTRAINT person_name_key UNIQUE (name);


--
-- Name: person person_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.person
    ADD CONSTRAINT person_pkey PRIMARY KEY (person_id);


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
-- Name: person person_moon_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.person
    ADD CONSTRAINT person_moon_id_fkey FOREIGN KEY (moon_id) REFERENCES public.moon(moon_id);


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

