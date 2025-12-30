--
-- PostgreSQL database dump
--

\restrict 1LLOZkMPVNcNZSyOFChLg4y3oRLcYceWD3Psa9ZxKgsHdRfna1LaHhWCCG2ZDpK

-- Dumped from database version 17.6
-- Dumped by pg_dump version 17.6

-- Started on 2025-12-30 03:23:52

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

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 222 (class 1259 OID 17564)
-- Name: admins; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.admins (
    id integer NOT NULL,
    username character varying(50) NOT NULL,
    password character varying(255) NOT NULL
);


ALTER TABLE public.admins OWNER TO postgres;

--
-- TOC entry 221 (class 1259 OID 17563)
-- Name: admins_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.admins_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.admins_id_seq OWNER TO postgres;

--
-- TOC entry 4886 (class 0 OID 0)
-- Dependencies: 221
-- Name: admins_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.admins_id_seq OWNED BY public.admins.id;


--
-- TOC entry 220 (class 1259 OID 17554)
-- Name: news; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.news (
    id integer NOT NULL,
    title character varying(255) NOT NULL,
    content text NOT NULL,
    date_published date DEFAULT CURRENT_DATE,
    image_url character varying(500)
);


ALTER TABLE public.news OWNER TO postgres;

--
-- TOC entry 219 (class 1259 OID 17553)
-- Name: news_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.news_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.news_id_seq OWNER TO postgres;

--
-- TOC entry 4887 (class 0 OID 0)
-- Dependencies: 219
-- Name: news_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.news_id_seq OWNED BY public.news.id;


--
-- TOC entry 218 (class 1259 OID 17544)
-- Name: products; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.products (
    id integer NOT NULL,
    name character varying(255) NOT NULL,
    description text,
    price numeric(10,2),
    category character varying(100),
    image_url character varying(255),
    download_url character varying(500) DEFAULT 'https://github.com/'::character varying
);


ALTER TABLE public.products OWNER TO postgres;

--
-- TOC entry 217 (class 1259 OID 17543)
-- Name: products_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.products_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.products_id_seq OWNER TO postgres;

--
-- TOC entry 4888 (class 0 OID 0)
-- Dependencies: 217
-- Name: products_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.products_id_seq OWNED BY public.products.id;


--
-- TOC entry 224 (class 1259 OID 17573)
-- Name: site_info; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.site_info (
    id integer NOT NULL,
    info_key character varying(50),
    content text
);


ALTER TABLE public.site_info OWNER TO postgres;

--
-- TOC entry 223 (class 1259 OID 17572)
-- Name: site_info_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.site_info_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.site_info_id_seq OWNER TO postgres;

--
-- TOC entry 4889 (class 0 OID 0)
-- Dependencies: 223
-- Name: site_info_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.site_info_id_seq OWNED BY public.site_info.id;


--
-- TOC entry 4714 (class 2604 OID 17567)
-- Name: admins id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.admins ALTER COLUMN id SET DEFAULT nextval('public.admins_id_seq'::regclass);


--
-- TOC entry 4712 (class 2604 OID 17557)
-- Name: news id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.news ALTER COLUMN id SET DEFAULT nextval('public.news_id_seq'::regclass);


--
-- TOC entry 4710 (class 2604 OID 17547)
-- Name: products id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.products ALTER COLUMN id SET DEFAULT nextval('public.products_id_seq'::regclass);


--
-- TOC entry 4715 (class 2604 OID 17576)
-- Name: site_info id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.site_info ALTER COLUMN id SET DEFAULT nextval('public.site_info_id_seq'::regclass);


--
-- TOC entry 4878 (class 0 OID 17564)
-- Dependencies: 222
-- Data for Name: admins; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.admins (id, username, password) FROM stdin;
1	admin	123
\.


--
-- TOC entry 4876 (class 0 OID 17554)
-- Dependencies: 220
-- Data for Name: news; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.news (id, title, content, date_published, image_url) FROM stdin;
2	Безопасность прежде всего	Наши антивирусные решения прошли ежегодную сертификацию и признаны самыми надежными в 2024 году.	2025-12-26	https://images.unsplash.com/photo-1563986768609-322da13575f3?auto=format&fit=crop&w=500&q=80
4	Обновление графического ядра	Новый движок обработки изображений теперь работает на 40% быстрее благодаря оптимизации под современные видеокарты.	2025-12-26	https://images.unsplash.com/photo-1558655146-d09347e92766?auto=format&fit=crop&w=500&q=80
6	Инструменты для VR	В раздел "Разработка" добавлена поддержка SDK для создания приложений виртуальной реальности.	2025-12-26	https://images.unsplash.com/photo-1478416272538-5f7e51dc5400?auto=format&fit=crop&w=500&q=80
7	Офис в облаке	Теперь синхронизация документов происходит мгновенно. Работайте из любой точки мира без задержек.	2025-12-26	https://images.unsplash.com/photo-1497032628192-86f99bcd76bc?auto=format&fit=crop&w=500&q=80
8	Музыкальный ИИ	Новый плагин для создания аранжировок поможет композиторам подбирать идеальные аккорды в реальном времени.	2025-12-26	https://images.unsplash.com/photo-1492724441997-5dc865305da7?auto=format&fit=crop&w=500&q=80
9	Релиз системных утилит	Пакет инструментов для очистки диска получил поддержку новых файловых систем.	2025-12-26	https://images.unsplash.com/photo-1518770660439-4636190af475?auto=format&fit=crop&w=500&q=80
1	Обновление AI Assistant	Сегодня наша команда официально объявила о запуске долгожданного обновления для AI Assistant Studio. В версии 2.0 мы внедрили революционные алгоритмы глубокого обучения, которые позволяют системе не просто предлагать варианты кода, но и анализировать архитектуру проекта в целом. \n\nПомимо этого, была добавлена поддержка более 50 новых языков программирования и фреймворков. Мы также поработали над скоростью отклика: теперь генерация ответов происходит практически мгновенно. Пользователи уже отмечают, что продуктивность их работы выросла в среднем на 35% благодаря более точным подсказкам и автоматизации рутинных задач. В ближайших планах — запуск мобильной версии ассистента.	2025-12-26	https://images.unsplash.com/photo-1550751827-4bd374c3f58b?auto=format&fit=crop&w=500&q=80
5	Кибербезопасность в 2025	Вопрос кибербезопасности становится всё более острым в 2025 году. Наша лаборатория представила масштабный отчет, в котором подробно разобраны новые типы угроз, включая атаки на базе нейросетей. \n\nВ ответ на эти вызовы мы выпустили экстренное обновление для всей линейки защитного ПО. Новые модули используют поведенческий анализ для выявления подозрительной активности еще до того, как вирус начнет действовать. Мы также внедрили систему "песочницы" нового поколения, которая изолирует любые сомнительные процессы от ядра операционной системы. Наши клиенты могут быть спокойны: защита уже активирована в автоматическом режиме и не требует дополнительных настроек со стороны пользователя.	2025-12-26	https://images.unsplash.com/photo-1550751827-4bd374c3f58b?auto=format&fit=crop&w=500&q=80
3	Новые инструменты для дизайна	Индустрия дизайна не стоит на месте, и мы рады представить вам новейшие инструменты для работы с 3D-графикой и виртуальной реальностью. В этом обновлении мы добавили поддержку рендеринга в реальном времени, что позволяет дизайнерам видеть финальный результат без многочасового ожидания.\n\nНовые кисти, улучшенная работа со слоями и интеграция с облачными сервисами делают процесс творчества бесшовным. Особенно стоит отметить инструмент "Smart Sculpt", который использует ИИ для помощи в создании сложных органических форм. Это обновление уже доступно всем подписчикам пакета Creative Cloud на нашей витрине. Мы верим, что эти инструменты откроют новые горизонты для цифровых художников по всему миру.	2025-12-26	https://images.unsplash.com/photo-1558655146-d09347e92766?auto=format&fit=crop&w=500&q=80
10	Голосовое управление	Добавлена возможность управления всеми функциями IDE с помощью голосовых команд.	2025-12-26	https://images.unsplash.com/photo-1461749280684-dccba630e2f6?auto=format&fit=crop&w=500&q=80
\.


--
-- TOC entry 4874 (class 0 OID 17544)
-- Dependencies: 218
-- Data for Name: products; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.products (id, name, description, price, category, image_url, download_url) FROM stdin;
1	AntiVirus Pro	Надежная защита для дома	1500.00	Безопасность	antivirus.png	https://www.avast.ru/download-thank-you.php
2	Design Tool	Редактор для дизайнеров	3000.00	Графика	design.png	https://www.gimp.org/downloads/
3	Code IDE	Среда разработки	0.00	Разработка	code.png	https://code.visualstudio.com/download
4	Office Suite 2025	Полный пакет для работы с документами, таблицами и презентациями.	4500.00	Офис	office.png	https://www.libreoffice.org/download/download/
5	VPN Shield Master	Анонимный доступ в интернет и защита вашего IP-адреса.	600.00	Безопасность	vpn.png	https://protonvpn.com/download
6	Video Cut Pro	Профессиональный монтаж видео с поддержкой 4K и спецэффектов.	5200.00	Мультимедиа	video.png	https://shotcut.org/download/
7	Cleaner Desktop	Оптимизация работы системы и удаление временных файлов.	0.00	Система	cleaner.png	https://www.ccleaner.com/ccleaner/download
8	Web Studio	Визуальный конструктор сайтов для начинающих разработчиков.	1200.00	Разработка	web.png	https://www.visualstudio.com/
9	Music Maker	Создание треков, микширование и огромная библиотека звуков.	3800.00	Мультимедиа	music.png	https://www.audacityteam.org/download/
10	Data Guard	Автоматическое резервное копирование ваших важных файлов.	900.00	Безопасность	backup.png	https://www.duplicati.com/download/
11	Game Engine Z	Движок для создания 2D и 3D игр без знаний программирования.	0.00	Разработка	engine.png	https://godotengine.org/download/
12	Photo Filter	Набор художественных фильтров для быстрой обработки фото.	450.00	Графика	filter.png	https://www.darktable.org/install/
13	SQL Manager	Удобный интерфейс для управления любыми базами данных.	2100.00	Разработка	sql.png	https://www.pgadmin.org/download/
14	Translate Pro	Переводчик текстов и документов на 100+ языков офлайн.	1100.00	Офис	translate.png	https://desktop.copytranslator.com/
15	Archiver Ultra	Самое мощное сжатие файлов без потери данных.	300.00	Система	zip.png	https://www.7-zip.org/download.html
16	Network Scan	Инструмент для мониторинга и анализа домашней сети.	0.00	Система	network.png	https://nmap.org/download.html
17	Vector Draw	Создание векторных иллюстраций и логотипов.	2700.00	Графика	vector.png	https://inkscape.org/release/
18	Safe Password	Менеджер паролей с двойным шифрованием данных.	150.00	Безопасность	pass.png	https://keepassxc.org/download/
19	Screen Recorder	Запись видео с экрана со звуком в высоком качестве.	800.00	Мультимедиа	rec.png	https://obsproject.com/download
20	E-book Reader	Удобная читалка для всех форматов электронных книг.	0.00	Офис	book.png	https://calibre-ebook.com/download
\.


--
-- TOC entry 4880 (class 0 OID 17573)
-- Dependencies: 224
-- Data for Name: site_info; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.site_info (id, info_key, content) FROM stdin;
6	tech	Сайт реализован на базе современной клиент-серверной архитектуры. Фронтенд построен на библиотеке React JS, обеспечивающей мгновенную реакцию интерфейса. Серверная часть работает на языке PHP 8.1, а хранение данных доверено мощной СУБД PostgreSQL.
5	mission	Наша миссия — создать максимально удобный инструмент для поиска и выбора программных продуктов. Мы объединяем лучшие ИТ-решения на одной платформе, обеспечивая прозрачность цен и безопасность ссылок для каждого пользователя.
\.


--
-- TOC entry 4890 (class 0 OID 0)
-- Dependencies: 221
-- Name: admins_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.admins_id_seq', 1, true);


--
-- TOC entry 4891 (class 0 OID 0)
-- Dependencies: 219
-- Name: news_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.news_id_seq', 10, true);


--
-- TOC entry 4892 (class 0 OID 0)
-- Dependencies: 217
-- Name: products_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.products_id_seq', 21, true);


--
-- TOC entry 4893 (class 0 OID 0)
-- Dependencies: 223
-- Name: site_info_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.site_info_id_seq', 8, true);


--
-- TOC entry 4721 (class 2606 OID 17569)
-- Name: admins admins_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.admins
    ADD CONSTRAINT admins_pkey PRIMARY KEY (id);


--
-- TOC entry 4723 (class 2606 OID 17571)
-- Name: admins admins_username_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.admins
    ADD CONSTRAINT admins_username_key UNIQUE (username);


--
-- TOC entry 4719 (class 2606 OID 17562)
-- Name: news news_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.news
    ADD CONSTRAINT news_pkey PRIMARY KEY (id);


--
-- TOC entry 4717 (class 2606 OID 17551)
-- Name: products products_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT products_pkey PRIMARY KEY (id);


--
-- TOC entry 4725 (class 2606 OID 17582)
-- Name: site_info site_info_info_key_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.site_info
    ADD CONSTRAINT site_info_info_key_key UNIQUE (info_key);


--
-- TOC entry 4727 (class 2606 OID 17580)
-- Name: site_info site_info_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.site_info
    ADD CONSTRAINT site_info_pkey PRIMARY KEY (id);


-- Completed on 2025-12-30 03:23:53

--
-- PostgreSQL database dump complete
--

\unrestrict 1LLOZkMPVNcNZSyOFChLg4y3oRLcYceWD3Psa9ZxKgsHdRfna1LaHhWCCG2ZDpK

