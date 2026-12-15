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
    name character varying(100) NOT NULL,
    description text NOT NULL,
    galaxy_type character varying(50),
    age_in_millions_of_years integer NOT NULL,
    diameter_light_years integer,
    distance_from_earth numeric(12,2),
    has_active_nucleus boolean NOT NULL,
    is_visible_naked_eye boolean NOT NULL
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
    name character varying(100) NOT NULL,
    planet_id integer NOT NULL,
    description text,
    orbital_period_days integer NOT NULL,
    diameter_km integer NOT NULL,
    distance_from_planet_km numeric(12,2),
    is_tidally_locked boolean NOT NULL,
    has_subsurface_ocean boolean NOT NULL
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
    name character varying(100) NOT NULL,
    star_id integer NOT NULL,
    description text,
    planet_type character varying(50) NOT NULL,
    orbital_period_days integer NOT NULL,
    radius_earth numeric(10,3),
    has_life boolean NOT NULL,
    is_spherical boolean NOT NULL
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
-- Name: space_mission; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.space_mission (
    space_mission_id integer NOT NULL,
    name character varying(100) NOT NULL,
    launch_year integer NOT NULL,
    duration_days integer NOT NULL,
    distance_traveled_au numeric(10,3),
    notes text,
    is_active boolean NOT NULL,
    is_crewed boolean NOT NULL
);


ALTER TABLE public.space_mission OWNER TO freecodecamp;

--
-- Name: space_mission_space_mission_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.space_mission_space_mission_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.space_mission_space_mission_id_seq OWNER TO freecodecamp;

--
-- Name: space_mission_space_mission_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.space_mission_space_mission_id_seq OWNED BY public.space_mission.space_mission_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(100) NOT NULL,
    galaxy_id integer NOT NULL,
    description text,
    age_in_millions_of_years integer NOT NULL,
    temperature_kelvin integer NOT NULL,
    solar_mass numeric(10,3),
    is_main_sequence boolean NOT NULL,
    has_planetary_system boolean NOT NULL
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
-- Name: space_mission space_mission_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.space_mission ALTER COLUMN space_mission_id SET DEFAULT nextval('public.space_mission_space_mission_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'Our home barred spiral galaxy.', 'Spiral', 13600, 105700, 0.00, false, true);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'Nearest major spiral galaxy to the Milky Way.', 'Spiral', 10000, 152000, 2537000.00, false, true);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 'Smaller spiral galaxy in the Local Group.', 'Spiral', 12000, 60000, 2730000.00, false, true);
INSERT INTO public.galaxy VALUES (4, 'Sombrero', 'Unbarred spiral galaxy with a bright nucleus and prominent dust lane.', 'Lenticular/Spiral', 13250, 50000, 29350000.00, true, false);
INSERT INTO public.galaxy VALUES (5, 'Whirlpool', 'Grand-design spiral galaxy interacting with NGC 5195.', 'Spiral', 400, 76900, 23160000.00, true, false);
INSERT INTO public.galaxy VALUES (6, 'Messier 87', 'Supergiant elliptical galaxy hosting a famous supermassive black hole.', 'Elliptical', 13240, 132000, 53500000.00, true, false);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 3, 'Earth''s only natural satellite.', 27, 3474, 384400.00, true, false);
INSERT INTO public.moon VALUES (2, 'Phobos', 4, 'Inner and larger moon of Mars.', 1, 22, 9376.00, true, false);
INSERT INTO public.moon VALUES (3, 'Deimos', 4, 'Outer and smaller moon of Mars.', 1, 12, 23463.00, true, false);
INSERT INTO public.moon VALUES (4, 'Io', 5, 'Most volcanically active body in the Solar System.', 2, 3643, 421700.00, true, false);
INSERT INTO public.moon VALUES (5, 'Europa', 5, 'Icy moon with a global subsurface saltwater ocean.', 4, 3121, 671034.00, true, true);
INSERT INTO public.moon VALUES (6, 'Ganymede', 5, 'Largest moon in the Solar System, larger than Mercury.', 7, 5268, 1070412.00, true, true);
INSERT INTO public.moon VALUES (7, 'Callisto', 5, 'Heavily cratered outer Galilean moon.', 17, 4821, 1882709.00, true, true);
INSERT INTO public.moon VALUES (8, 'Amalthea', 5, 'Irregularly shaped inner moon of Jupiter.', 1, 167, 181366.00, true, false);
INSERT INTO public.moon VALUES (9, 'Himalia', 5, 'Largest irregular satellite of Jupiter.', 251, 170, 11460000.00, false, false);
INSERT INTO public.moon VALUES (10, 'Titan', 6, 'Largest moon of Saturn with a thick nitrogen atmosphere.', 16, 5150, 1221870.00, true, true);
INSERT INTO public.moon VALUES (11, 'Enceladus', 6, 'Icy moon venting water plumes from its south polar region.', 1, 504, 237948.00, true, true);
INSERT INTO public.moon VALUES (12, 'Mimas', 6, 'Small moon featuring the giant Herschel crater.', 1, 396, 185539.00, true, false);
INSERT INTO public.moon VALUES (13, 'Rhea', 6, 'Second-largest moon of Saturn.', 5, 1528, 527108.00, true, false);
INSERT INTO public.moon VALUES (14, 'Iapetus', 6, 'Two-toned moon with an equatorial ridge.', 79, 1469, 3560820.00, true, false);
INSERT INTO public.moon VALUES (15, 'Dione', 6, 'Dense icy moon of Saturn with bright ice cliffs.', 3, 1123, 377396.00, true, true);
INSERT INTO public.moon VALUES (16, 'Tethys', 6, 'Mid-sized icy moon with the Odysseus crater.', 2, 1062, 294619.00, true, false);
INSERT INTO public.moon VALUES (17, 'Titania', 7, 'Largest moon of Uranus.', 9, 1577, 435910.00, true, false);
INSERT INTO public.moon VALUES (18, 'Oberon', 7, 'Outermost major moon of Uranus.', 13, 1523, 583520.00, true, false);
INSERT INTO public.moon VALUES (19, 'Miranda', 7, 'Smallest of Uranus''s five major round moons.', 1, 472, 129390.00, true, false);
INSERT INTO public.moon VALUES (20, 'Triton', 8, 'Largest moon of Neptune with a retrograde orbit.', 6, 2707, 354759.00, true, true);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 1, 'Smallest and innermost planet in the Solar System.', 'Terrestrial', 88, 0.383, false, true);
INSERT INTO public.planet VALUES (2, 'Venus', 1, 'Hottest planet with a dense carbon dioxide atmosphere.', 'Terrestrial', 225, 0.949, false, true);
INSERT INTO public.planet VALUES (3, 'Earth', 1, 'Our home world and the only known harbor of life.', 'Terrestrial', 365, 1.000, true, true);
INSERT INTO public.planet VALUES (4, 'Mars', 1, 'Cold desert world with polar ice caps and huge volcanoes.', 'Terrestrial', 687, 0.532, false, true);
INSERT INTO public.planet VALUES (5, 'Jupiter', 1, 'Largest planet in the Solar System with a Great Red Spot.', 'Gas Giant', 4333, 10.973, false, true);
INSERT INTO public.planet VALUES (6, 'Saturn', 1, 'Gas giant famous for its extensive icy ring system.', 'Gas Giant', 10759, 9.140, false, true);
INSERT INTO public.planet VALUES (7, 'Uranus', 1, 'Ice giant rotating nearly on its side.', 'Ice Giant', 30688, 3.981, false, true);
INSERT INTO public.planet VALUES (8, 'Neptune', 1, 'Distant ice giant with supersonic winds.', 'Ice Giant', 60195, 3.865, false, true);
INSERT INTO public.planet VALUES (9, 'Proxima Centauri b', 2, 'Exoplanet orbiting in the habitable zone of Proxima Centauri.', 'Super-Earth', 11, 1.070, false, true);
INSERT INTO public.planet VALUES (10, 'Proxima Centauri c', 2, 'Candidate distant super-Earth or mini-Neptune.', 'Mini-Neptune', 1928, 1.500, false, true);
INSERT INTO public.planet VALUES (11, 'Mirach Prime', 5, 'Hypothetical rocky world orbiting Mirach.', 'Terrestrial', 410, 1.250, false, true);
INSERT INTO public.planet VALUES (12, 'Mirach Secundus', 5, 'Hypothetical outer gas giant orbiting Mirach.', 'Gas Giant', 2800, 8.400, false, true);


--
-- Data for Name: space_mission; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.space_mission VALUES (1, 'Apollo 11', 1969, 8, 0.003, 'First crewed lunar landing.', false, true);
INSERT INTO public.space_mission VALUES (2, 'Voyager 1', 1977, 17500, 165.000, 'Farthest human-made probe from Earth.', true, false);
INSERT INTO public.space_mission VALUES (3, 'Cassini', 1997, 7275, 52.000, 'Orbited Saturn and studied Titan and Enceladus.', false, false);
INSERT INTO public.space_mission VALUES (4, 'James Webb', 2021, 1800, 0.010, 'Infrared space telescope at Sun-Earth L2.', true, false);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 1, 'G-type main-sequence star at the center of our Solar System.', 4600, 5778, 1.000, true, true);
INSERT INTO public.star VALUES (2, 'Proxima Centauri', 1, 'Red dwarf star closest to the Sun.', 4850, 3042, 0.122, true, true);
INSERT INTO public.star VALUES (3, 'Sirius A', 1, 'Brightest star in Earth''s night sky.', 242, 9940, 2.063, true, false);
INSERT INTO public.star VALUES (4, 'Alpha Andromedae', 2, 'Brightest star in the Andromeda constellation.', 60, 13800, 3.800, true, false);
INSERT INTO public.star VALUES (5, 'Mirach', 2, 'Red giant star in Andromeda.', 1000, 3842, 3.000, false, false);
INSERT INTO public.star VALUES (6, 'M33-X7', 3, 'Massive star in an eclipsing X-ray binary in Triangulum.', 4, 34000, 70.000, false, false);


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
-- Name: space_mission_space_mission_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.space_mission_space_mission_id_seq', 4, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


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
-- Name: space_mission space_mission_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.space_mission
    ADD CONSTRAINT space_mission_name_key UNIQUE (name);


--
-- Name: space_mission space_mission_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.space_mission
    ADD CONSTRAINT space_mission_pkey PRIMARY KEY (space_mission_id);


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

