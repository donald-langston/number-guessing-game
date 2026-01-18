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

DROP DATABASE number_guess;
--
-- Name: number_guess; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE number_guess WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE number_guess OWNER TO freecodecamp;

\connect number_guess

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
-- Name: games; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.games (
    game_id integer NOT NULL,
    num_of_guesses integer,
    user_id integer
);


ALTER TABLE public.games OWNER TO freecodecamp;

--
-- Name: games_game_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.games_game_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.games_game_id_seq OWNER TO freecodecamp;

--
-- Name: games_game_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.games_game_id_seq OWNED BY public.games.game_id;


--
-- Name: users; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.users (
    user_id integer NOT NULL,
    username character varying(22),
    games_played integer,
    best_game integer
);


ALTER TABLE public.users OWNER TO freecodecamp;

--
-- Name: users_user_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.users_user_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.users_user_id_seq OWNER TO freecodecamp;

--
-- Name: users_user_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.users_user_id_seq OWNED BY public.users.user_id;


--
-- Name: games game_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games ALTER COLUMN game_id SET DEFAULT nextval('public.games_game_id_seq'::regclass);


--
-- Name: users user_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users ALTER COLUMN user_id SET DEFAULT nextval('public.users_user_id_seq'::regclass);


--
-- Data for Name: games; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.games VALUES (1, 3, 3);
INSERT INTO public.games VALUES (2, 4, 4);
INSERT INTO public.games VALUES (3, 409, 5);
INSERT INTO public.games VALUES (4, 623, 4);
INSERT INTO public.games VALUES (5, 240, 4);
INSERT INTO public.games VALUES (6, 231, 4);
INSERT INTO public.games VALUES (7, 329, 6);
INSERT INTO public.games VALUES (8, 685, 7);
INSERT INTO public.games VALUES (9, 787, 6);
INSERT INTO public.games VALUES (10, 641, 6);
INSERT INTO public.games VALUES (11, 106, 6);
INSERT INTO public.games VALUES (12, 440, 8);
INSERT INTO public.games VALUES (13, 815, 9);
INSERT INTO public.games VALUES (14, 985, 8);
INSERT INTO public.games VALUES (15, 738, 8);
INSERT INTO public.games VALUES (16, 693, 8);
INSERT INTO public.games VALUES (17, 394, 10);
INSERT INTO public.games VALUES (18, 284, 11);
INSERT INTO public.games VALUES (19, 248, 10);
INSERT INTO public.games VALUES (20, 827, 10);
INSERT INTO public.games VALUES (21, 18, 10);
INSERT INTO public.games VALUES (22, 999, 12);
INSERT INTO public.games VALUES (23, 872, 13);
INSERT INTO public.games VALUES (24, 407, 12);
INSERT INTO public.games VALUES (25, 470, 12);
INSERT INTO public.games VALUES (26, 315, 12);
INSERT INTO public.games VALUES (27, 91, 14);
INSERT INTO public.games VALUES (28, 337, 15);
INSERT INTO public.games VALUES (29, 250, 14);
INSERT INTO public.games VALUES (30, 118, 14);
INSERT INTO public.games VALUES (31, 861, 14);
INSERT INTO public.games VALUES (32, 625, 16);
INSERT INTO public.games VALUES (33, 496, 17);
INSERT INTO public.games VALUES (34, 91, 16);
INSERT INTO public.games VALUES (35, 781, 16);
INSERT INTO public.games VALUES (36, 342, 16);
INSERT INTO public.games VALUES (37, 408, 18);
INSERT INTO public.games VALUES (38, 2, 19);
INSERT INTO public.games VALUES (39, 560, 18);
INSERT INTO public.games VALUES (40, 34, 18);
INSERT INTO public.games VALUES (41, 932, 18);
INSERT INTO public.games VALUES (42, 697, 20);
INSERT INTO public.games VALUES (43, 882, 21);
INSERT INTO public.games VALUES (44, 850, 20);
INSERT INTO public.games VALUES (45, 173, 20);
INSERT INTO public.games VALUES (46, 379, 20);


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.users VALUES (1, 'user_1768693106836', NULL, NULL);
INSERT INTO public.users VALUES (2, 'user_1768693106835', NULL, NULL);
INSERT INTO public.users VALUES (4, 'user_1768706249074', NULL, NULL);
INSERT INTO public.users VALUES (5, 'user_1768706249073', NULL, NULL);
INSERT INTO public.users VALUES (6, 'user_1768706371319', NULL, NULL);
INSERT INTO public.users VALUES (7, 'user_1768706371318', NULL, NULL);
INSERT INTO public.users VALUES (8, 'user_1768706874510', NULL, NULL);
INSERT INTO public.users VALUES (9, 'user_1768706874509', NULL, NULL);
INSERT INTO public.users VALUES (10, 'user_1768706999765', NULL, NULL);
INSERT INTO public.users VALUES (11, 'user_1768706999764', NULL, NULL);
INSERT INTO public.users VALUES (12, 'user_1768708371055', NULL, NULL);
INSERT INTO public.users VALUES (13, 'user_1768708371054', NULL, NULL);
INSERT INTO public.users VALUES (14, 'user_1768709808005', NULL, NULL);
INSERT INTO public.users VALUES (15, 'user_1768709808004', NULL, NULL);
INSERT INTO public.users VALUES (16, 'user_1768711107660', NULL, NULL);
INSERT INTO public.users VALUES (17, 'user_1768711107659', NULL, NULL);
INSERT INTO public.users VALUES (18, 'user_1768711903459', NULL, NULL);
INSERT INTO public.users VALUES (19, 'user_1768711903458', NULL, NULL);
INSERT INTO public.users VALUES (20, 'user_1768711996299', NULL, NULL);
INSERT INTO public.users VALUES (21, 'user_1768711996298', NULL, NULL);
INSERT INTO public.users VALUES (22, 'user_1768717098317', NULL, NULL);
INSERT INTO public.users VALUES (23, 'user_1768717098316', NULL, NULL);
INSERT INTO public.users VALUES (24, 'user_1768717334074', NULL, NULL);
INSERT INTO public.users VALUES (25, 'user_1768717334073', NULL, NULL);
INSERT INTO public.users VALUES (26, 'user_1768718120368', NULL, NULL);
INSERT INTO public.users VALUES (27, 'user_1768718120367', NULL, NULL);
INSERT INTO public.users VALUES (28, 'user_1768718278519', NULL, NULL);
INSERT INTO public.users VALUES (29, 'user_1768718278518', NULL, NULL);
INSERT INTO public.users VALUES (30, 'user_1768719258654', NULL, NULL);
INSERT INTO public.users VALUES (31, 'user_1768719258653', NULL, NULL);
INSERT INTO public.users VALUES (3, 'Donald', 3, 3);
INSERT INTO public.users VALUES (32, 'user_1768720595213', NULL, NULL);
INSERT INTO public.users VALUES (33, 'user_1768720595212', NULL, NULL);
INSERT INTO public.users VALUES (34, 'user_1768722293088', NULL, NULL);
INSERT INTO public.users VALUES (35, 'user_1768722293087', NULL, NULL);
INSERT INTO public.users VALUES (37, 'user_1768723223834', 2, 358);
INSERT INTO public.users VALUES (36, 'user_1768723223835', 5, 234);
INSERT INTO public.users VALUES (39, 'user_1768723476469', 2, 10);
INSERT INTO public.users VALUES (38, 'user_1768723476470', 5, 330);
INSERT INTO public.users VALUES (41, 'user_1768724121565', 2, 267);
INSERT INTO public.users VALUES (40, 'user_1768724121566', 5, 307);
INSERT INTO public.users VALUES (43, 'user_1768724174491', 2, 357);
INSERT INTO public.users VALUES (42, 'user_1768724174492', 5, 79);
INSERT INTO public.users VALUES (45, 'user_1768724229081', 2, 115);
INSERT INTO public.users VALUES (44, 'user_1768724229082', 5, 280);


--
-- Name: games_game_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.games_game_id_seq', 46, true);


--
-- Name: users_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.users_user_id_seq', 45, true);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (user_id);


--
-- Name: users users_username_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_username_key UNIQUE (username);


--
-- Name: games games_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(user_id);


--
-- PostgreSQL database dump complete
--

