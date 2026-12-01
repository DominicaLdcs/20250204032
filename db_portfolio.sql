-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 29 Nov 2026 pada 05.29
-- Versi server: 10.4.32-MariaDB
-- Versi PHP: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_portfolio`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `auth_group`
--

CREATE TABLE `auth_group` (
  `id` int(11) NOT NULL,
  `name` varchar(150) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `auth_group_permissions`
--

CREATE TABLE `auth_group_permissions` (
  `id` bigint(20) NOT NULL,
  `group_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `auth_permission`
--

CREATE TABLE `auth_permission` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `content_type_id` int(11) NOT NULL,
  `codename` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `auth_permission`
--

INSERT INTO `auth_permission` (`id`, `name`, `content_type_id`, `codename`) VALUES
(1, 'Can add log entry', 1, 'add_logentry'),
(2, 'Can change log entry', 1, 'change_logentry'),
(3, 'Can delete log entry', 1, 'delete_logentry'),
(4, 'Can view log entry', 1, 'view_logentry'),
(5, 'Can add permission', 2, 'add_permission'),
(6, 'Can change permission', 2, 'change_permission'),
(7, 'Can delete permission', 2, 'delete_permission'),
(8, 'Can view permission', 2, 'view_permission'),
(9, 'Can add group', 3, 'add_group'),
(10, 'Can change group', 3, 'change_group'),
(11, 'Can delete group', 3, 'delete_group'),
(12, 'Can view group', 3, 'view_group'),
(13, 'Can add user', 4, 'add_user'),
(14, 'Can change user', 4, 'change_user'),
(15, 'Can delete user', 4, 'delete_user'),
(16, 'Can view user', 4, 'view_user'),
(17, 'Can add content type', 5, 'add_contenttype'),
(18, 'Can change content type', 5, 'change_contenttype'),
(19, 'Can delete content type', 5, 'delete_contenttype'),
(20, 'Can view content type', 5, 'view_contenttype'),
(21, 'Can add session', 6, 'add_session'),
(22, 'Can change session', 6, 'change_session'),
(23, 'Can delete session', 6, 'delete_session'),
(24, 'Can view session', 6, 'view_session'),
(25, 'Can add contact message', 7, 'add_contactmessage'),
(26, 'Can change contact message', 7, 'change_contactmessage'),
(27, 'Can delete contact message', 7, 'delete_contactmessage'),
(28, 'Can view contact message', 7, 'view_contactmessage'),
(29, 'Can add education', 8, 'add_education'),
(30, 'Can change education', 8, 'change_education'),
(31, 'Can delete education', 8, 'delete_education'),
(32, 'Can view education', 8, 'view_education'),
(33, 'Can add experience', 9, 'add_experience'),
(34, 'Can change experience', 9, 'change_experience'),
(35, 'Can delete experience', 9, 'delete_experience'),
(36, 'Can view experience', 9, 'view_experience'),
(37, 'Can add profile', 10, 'add_profile'),
(38, 'Can change profile', 10, 'change_profile'),
(39, 'Can delete profile', 10, 'delete_profile'),
(40, 'Can view profile', 10, 'view_profile'),
(41, 'Can add project', 11, 'add_project'),
(42, 'Can change project', 11, 'change_project'),
(43, 'Can delete project', 11, 'delete_project'),
(44, 'Can view project', 11, 'view_project'),
(45, 'Can add skill', 12, 'add_skill'),
(46, 'Can change skill', 12, 'change_skill'),
(47, 'Can delete skill', 12, 'delete_skill'),
(48, 'Can view skill', 12, 'view_skill');

-- --------------------------------------------------------

--
-- Struktur dari tabel `auth_user`
--

CREATE TABLE `auth_user` (
  `id` int(11) NOT NULL,
  `password` varchar(128) NOT NULL,
  `last_login` datetime(6) DEFAULT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `username` varchar(150) NOT NULL,
  `first_name` varchar(150) NOT NULL,
  `last_name` varchar(150) NOT NULL,
  `email` varchar(254) NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `date_joined` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `auth_user`
--

INSERT INTO `auth_user` (`id`, `password`, `last_login`, `is_superuser`, `username`, `first_name`, `last_name`, `email`, `is_staff`, `is_active`, `date_joined`) VALUES
(1, 'pbkdf2_sha256$600000$1DblhiOuKSvIb4vmj78sCZ$ubvt01GyyNorBUCz6ZniGVZK+wDFtiasEGLi7jpo8+Y=', '2026-11-24 09:36:02.140027', 1, 'giyu_tomioka', '', '', '25032dominicaldcs@gmail.com', 1, 1, '2026-11-24 09:04:08.321696');

-- --------------------------------------------------------

--
-- Struktur dari tabel `auth_user_groups`
--

CREATE TABLE `auth_user_groups` (
  `id` bigint(20) NOT NULL,
  `user_id` int(11) NOT NULL,
  `group_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `auth_user_user_permissions`
--

CREATE TABLE `auth_user_user_permissions` (
  `id` bigint(20) NOT NULL,
  `user_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `django_admin_log`
--

CREATE TABLE `django_admin_log` (
  `id` int(11) NOT NULL,
  `action_time` datetime(6) NOT NULL,
  `object_id` longtext DEFAULT NULL,
  `object_repr` varchar(200) NOT NULL,
  `action_flag` smallint(5) UNSIGNED NOT NULL CHECK (`action_flag` >= 0),
  `change_message` longtext NOT NULL,
  `content_type_id` int(11) DEFAULT NULL,
  `user_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `django_admin_log`
--

INSERT INTO `django_admin_log` (`id`, `action_time`, `object_id`, `object_repr`, `action_flag`, `change_message`, `content_type_id`, `user_id`) VALUES
(1, '2026-11-24 09:34:26.373498', '1', 'Dominica Leonizia Da Cruz Sarmento', 2, '[{\"changed\": {\"fields\": [\"Full name\", \"Photo\", \"Date of birth\", \"Place of birth\", \"Email\", \"Phone\", \"Github url\", \"Linkedin url\", \"Facebook url\"]}}]', 10, 1),
(2, '2026-11-24 09:38:02.877850', '1', 'Bachelor - Universidade Nacional Timor Lorosa\'e', 2, '[{\"changed\": {\"fields\": [\"Institution\", \"Start year\", \"End year\"]}}]', 8, 1),
(3, '2026-11-24 09:39:23.283762', '2', 'Senior High School - ESG Catolica St. Madalena de Canossa Ossu', 2, '[{\"changed\": {\"fields\": [\"Institution\", \"Start year\", \"End year\"]}}]', 8, 1),
(4, '2026-11-24 09:41:51.904203', '3', 'Junior High School - EBC 18 Bimali', 1, '[{\"added\": {}}]', 8, 1),
(5, '2026-11-24 09:42:28.688892', '4', 'Primary School - EBF Assalaitula', 1, '[{\"added\": {}}]', 8, 1),
(6, '2026-11-24 09:48:15.884947', '2', 'TaskBoard - Desktop Task Management Application', 1, '[{\"added\": {}}]', 11, 1),
(7, '2026-11-24 09:50:54.837274', '3', 'Expense Tracker - Web Application', 1, '[{\"added\": {}}]', 11, 1),
(8, '2026-11-24 09:52:53.283053', '4', 'Timor Food - Food Ordering App', 1, '[{\"added\": {}}]', 11, 1),
(9, '2026-11-24 09:55:02.520595', '5', 'Student List - CRUD Web Application', 1, '[{\"added\": {}}]', 11, 1),
(10, '2026-11-24 10:08:41.111947', '1', 'Personal Portfolio Website', 2, '[{\"changed\": {\"fields\": [\"Link\"]}}]', 11, 1),
(11, '2026-11-24 10:24:26.262059', '1', 'Dominica Leonizia Da Cruz Sarmento', 2, '[{\"changed\": {\"fields\": [\"Short intro\", \"Biography\", \"About description\"]}}]', 10, 1),
(12, '2026-11-24 10:26:01.116599', '1', 'Dominica Leonizia Da Cruz Sarmento', 2, '[{\"changed\": {\"fields\": [\"About description\"]}}]', 10, 1),
(13, '2026-11-24 10:45:47.093935', '3', 'From Mama in Lariguto - How Are You? - Luciana Da Cruz', 3, '', 7, 1),
(14, '2026-11-24 10:45:54.781418', '2', 'From Papa in Jakarta - Eduardo Sarmento', 3, '', 7, 1),
(15, '2026-11-24 10:58:58.424065', '1', 'Web Developer at Personal Project - TaskBoard', 2, '[{\"changed\": {\"fields\": [\"Organization\", \"Position\", \"Start date\", \"End date\", \"Description\"]}}]', 9, 1),
(16, '2026-11-24 11:01:12.978077', '2', 'Web Developer at Personal Project - Expense Tracker', 1, '[{\"added\": {}}]', 9, 1),
(17, '2026-11-24 11:02:12.027982', '3', 'Web Developer at Personal Project - Timor Food', 1, '[{\"added\": {}}]', 9, 1),
(18, '2026-11-24 11:03:25.781970', '4', 'Web Developer at Personal Project - Student List', 1, '[{\"added\": {}}]', 9, 1),
(19, '2026-11-24 11:05:31.244520', '6', 'Student Registration & Management System - Pre-Primary School', 1, '[{\"added\": {}}]', 11, 1),
(20, '2026-11-24 11:06:26.434722', '1', 'Bachelor - Universidade Nacional Timor Lorosa\'e', 2, '[]', 8, 1),
(21, '2026-11-24 11:31:15.266195', '2', 'TaskBoard - Desktop Task Management Application', 2, '[{\"changed\": {\"fields\": [\"Technologies\"]}}]', 11, 1),
(22, '2026-11-24 11:32:17.798474', '1', 'Desktop Application Developer at Personal Project - TaskBoard', 2, '[{\"changed\": {\"fields\": [\"Position\"]}}]', 9, 1),
(23, '2026-11-24 11:57:17.196446', '1', 'Dominica Leonizia Da Cruz Sarmento', 2, '[{\"changed\": {\"fields\": [\"Title\", \"Short intro\"]}}]', 10, 1),
(24, '2026-11-29 03:40:01.004234', '8', 'Data Base (65%)', 1, '[{\"added\": {}}]', 12, 1),
(25, '2026-11-29 03:40:28.205332', '9', 'Design (80%)', 1, '[{\"added\": {}}]', 12, 1),
(26, '2026-11-29 03:44:53.216414', '10', 'Linux (45%)', 1, '[{\"added\": {}}]', 12, 1),
(27, '2026-11-29 03:54:26.904183', '1', 'Personal Portfolio Website', 2, '[{\"changed\": {\"fields\": [\"Image\"]}}]', 11, 1),
(28, '2026-11-29 04:01:26.974697', '3', 'Expense Tracker - Web Application', 2, '[{\"changed\": {\"fields\": [\"Image\"]}}]', 11, 1),
(29, '2026-11-29 04:01:44.436068', '4', 'Timor Food - Food Ordering App', 2, '[{\"changed\": {\"fields\": [\"Image\"]}}]', 11, 1),
(30, '2026-11-29 04:03:48.275714', '4', 'Timor Food - Food Ordering App', 2, '[{\"changed\": {\"fields\": [\"Image\"]}}]', 11, 1),
(31, '2026-11-29 04:05:03.767961', '4', 'Timor Food - Food Ordering App', 2, '[{\"changed\": {\"fields\": [\"Image\"]}}]', 11, 1),
(32, '2026-11-29 04:10:02.051151', '2', 'TaskBoard - Desktop Task Management Application', 2, '[{\"changed\": {\"fields\": [\"Image\"]}}]', 11, 1),
(33, '2026-11-29 04:15:01.765704', '5', 'Student List - CRUD Web Application', 2, '[{\"changed\": {\"fields\": [\"Image\"]}}]', 11, 1),
(34, '2026-11-29 04:21:10.142095', '6', 'Student Registration & Management System - Pre-Primary School', 2, '[{\"changed\": {\"fields\": [\"Image\"]}}]', 11, 1);

-- --------------------------------------------------------

--
-- Struktur dari tabel `django_content_type`
--

CREATE TABLE `django_content_type` (
  `id` int(11) NOT NULL,
  `app_label` varchar(100) NOT NULL,
  `model` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `django_content_type`
--

INSERT INTO `django_content_type` (`id`, `app_label`, `model`) VALUES
(1, 'admin', 'logentry'),
(3, 'auth', 'group'),
(2, 'auth', 'permission'),
(4, 'auth', 'user'),
(5, 'contenttypes', 'contenttype'),
(7, 'portfolio', 'contactmessage'),
(8, 'portfolio', 'education'),
(9, 'portfolio', 'experience'),
(10, 'portfolio', 'profile'),
(11, 'portfolio', 'project'),
(12, 'portfolio', 'skill'),
(6, 'sessions', 'session');

-- --------------------------------------------------------

--
-- Struktur dari tabel `django_migrations`
--

CREATE TABLE `django_migrations` (
  `id` bigint(20) NOT NULL,
  `app` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `applied` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `django_migrations`
--

INSERT INTO `django_migrations` (`id`, `app`, `name`, `applied`) VALUES
(1, 'contenttypes', '0001_initial', '2026-11-24 09:00:52.920316'),
(2, 'auth', '0001_initial', '2026-11-24 09:00:53.252011'),
(3, 'admin', '0001_initial', '2026-11-24 09:00:53.312221'),
(4, 'admin', '0002_logentry_remove_auto_add', '2026-11-24 09:00:53.322252'),
(5, 'admin', '0003_logentry_add_action_flag_choices', '2026-11-24 09:00:53.328458'),
(6, 'contenttypes', '0002_remove_content_type_name', '2026-11-24 09:00:53.369290'),
(7, 'auth', '0002_alter_permission_name_max_length', '2026-11-24 09:00:53.405263'),
(8, 'auth', '0003_alter_user_email_max_length', '2026-11-24 09:00:53.415761'),
(9, 'auth', '0004_alter_user_username_opts', '2026-11-24 09:00:53.420026'),
(10, 'auth', '0005_alter_user_last_login_null', '2026-11-24 09:00:53.452301'),
(11, 'auth', '0006_require_contenttypes_0002', '2026-11-24 09:00:53.454334'),
(12, 'auth', '0007_alter_validators_add_error_messages', '2026-11-24 09:00:53.460510'),
(13, 'auth', '0008_alter_user_username_max_length', '2026-11-24 09:00:53.470042'),
(14, 'auth', '0009_alter_user_last_name_max_length', '2026-11-24 09:00:53.479768'),
(15, 'auth', '0010_alter_group_name_max_length', '2026-11-24 09:00:53.492281'),
(16, 'auth', '0011_update_proxy_permissions', '2026-11-24 09:00:53.498215'),
(17, 'auth', '0012_alter_user_first_name_max_length', '2026-11-24 09:00:53.505857'),
(18, 'portfolio', '0001_initial', '2026-11-24 09:00:53.549295'),
(19, 'sessions', '0001_initial', '2026-11-24 09:00:53.569119');

-- --------------------------------------------------------

--
-- Struktur dari tabel `django_session`
--

CREATE TABLE `django_session` (
  `session_key` varchar(40) NOT NULL,
  `session_data` longtext NOT NULL,
  `expire_date` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `django_session`
--

INSERT INTO `django_session` (`session_key`, `session_data`, `expire_date`) VALUES
('4l0ee62o2s9c0n87vzzxk6g1n7k2pztw', '.eJxVjEEOwiAQRe_C2pBCh4Iu3fcMZGAGqRpISrsy3l1JutDF3_z38l7C475lvzde_ULiIpQ4_X4B44NLB3THcqsy1rKtS5BdkQdtcq7Ez-vh_gUyttyzaQRlkwngwDiXHPAYJp3AElk1GP3dGRCTpUEBBg6Y2EAkxXYiPYr3B8w9N84:1xVmwU:sINjYKFBWe7bCYjmOt3smi4vir9Xuv-PlrCv4vhqS0U', '2026-12-08 09:36:02.140027'),
('iqhxuq5h3ojii56aep2entklgqaiueof', '.eJxVjEEOwiAQRe_C2pBCh4Iu3fcMZGAGqRpISrsy3l1JutDF3_z38l7C475lvzde_ULiIpQ4_X4B44NLB3THcqsy1rKtS5BdkQdtcq7Ez-vh_gUyttyzaQRlkwngwDiXHPAYJp3AElk1GP3dGRCTpUEBBg6Y2EAkxXYiPYr3B8w9N84:1xVmYU:27m2xDFqA4xYKOwILvnZFvAE_wZ83NUtN54bJSratjQ', '2026-12-08 09:11:14.916902');

-- --------------------------------------------------------

--
-- Struktur dari tabel `portfolio_contactmessage`
--

CREATE TABLE `portfolio_contactmessage` (
  `id` bigint(20) NOT NULL,
  `name` varchar(120) NOT NULL,
  `email` varchar(254) NOT NULL,
  `subject` varchar(200) NOT NULL,
  `message` longtext NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `is_read` tinyint(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `portfolio_contactmessage`
--

INSERT INTO `portfolio_contactmessage` (`id`, `name`, `email`, `subject`, `message`, `created_at`, `is_read`) VALUES
(1, 'Shon Fernandes', 'fernandes@gmail.com', 'Hello - Nice to Meet You!', 'Hi Dominica!\r\nMy name is Shon Fernandes. I just saw your portfolio and I really liked it, your work looks amazing!\r\nI just wanted to say hi and get to know you. Maybe we can share about web development sometime?\r\nHope you\'re doing well!\r\nShon', '2026-11-24 10:31:07.905782', 0),
(4, 'Eduardo Sarmento', 'sarmentoeduardo@gmail.com', 'Freelance Offer - Website for My Company', 'Hi Dominica,This is Papa, Eduardo Sarmento.I have a work offer for you. My company in Jakarta needs a new website, and I would like you to make it for me as a freelance project.I really like your portfolio, and I think you are the right person for this job.Can we discuss about the details? Like the design, the pages we need, and your price for this project?Please let me know when you are free to talk.Looking forward to working with you!Best regards,\r\nEduardo Sarmento', '2026-11-24 10:47:30.425492', 0),
(5, 'Luciana Da Cruz', 'lucianadacruz@gmail.com', 'Project Offer - App for My Fruit Business', 'Hi Dominica,This is Mama from Lariguto.I have a project for you. \r\nI want you to build an app for my fruit business.I want customers to be able to see all my fresh fruits in the app, check the prices, and order easily from there.I saw your portfolio and I know you can do it very well. \r\nCan you help Mama with this?\r\nCan we talk about the design, the features, and your price for this project?\r\nLet me know when you are free, okay?\r\nThank you so much, my dear!\r\nLove,\r\nMama', '2026-11-24 10:51:10.294971', 0);

-- --------------------------------------------------------

--
-- Struktur dari tabel `portfolio_education`
--

CREATE TABLE `portfolio_education` (
  `id` bigint(20) NOT NULL,
  `institution` varchar(200) NOT NULL,
  `level` varchar(50) NOT NULL,
  `start_year` int(10) UNSIGNED NOT NULL CHECK (`start_year` >= 0),
  `end_year` int(10) UNSIGNED DEFAULT NULL CHECK (`end_year` >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `portfolio_education`
--

INSERT INTO `portfolio_education` (`id`, `institution`, `level`, `start_year`, `end_year`) VALUES
(1, 'Universidade Nacional Timor Lorosa\'e', 'Bachelor', 2025, 2028),
(2, 'ESG Catolica St. Madalena de Canossa Ossu', 'Senior High School', 2022, 2024),
(3, 'EBC 18 Bimali', 'Junior High School', 2019, 2021),
(4, 'EBF Assalaitula', 'Primary School', 2013, 2018);

-- --------------------------------------------------------

--
-- Struktur dari tabel `portfolio_experience`
--

CREATE TABLE `portfolio_experience` (
  `id` bigint(20) NOT NULL,
  `organization` varchar(200) NOT NULL,
  `position` varchar(150) NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date DEFAULT NULL,
  `description` longtext NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `portfolio_experience`
--

INSERT INTO `portfolio_experience` (`id`, `organization`, `position`, `start_date`, `end_date`, `description`) VALUES
(1, 'Personal Project - TaskBoard', 'Desktop Application Developer', '2026-08-22', '2026-12-10', 'Built a desktop task management application with a graphical interface using Python and PySide. Implemented adding, editing, moving and deleting tasks, with data stored in a SQLite database.'),
(2, 'Personal Project - Expense Tracker', 'Web Developer', '2026-11-18', '2026-11-25', 'Developed an expense tracking website with Django and MySQL. Implemented recording of income and expenses, categories and spending summaries, with a responsive interface built with Bootstrap.'),
(3, 'Personal Project - Timor Food', 'Web Developer', '2025-10-10', '2026-07-22', 'Created a food ordering application for Timor-Leste where customers can browse the menu and place orders, and admins can manage menu items and orders.'),
(4, 'Personal Project - Student List', 'Web Developer', '2026-10-24', '2026-11-05', 'Built a student management website with full CRUD features (add, view, edit and delete) using PHP and MySQL, and published it online on InfinityFree hosting.');

-- --------------------------------------------------------

--
-- Struktur dari tabel `portfolio_profile`
--

CREATE TABLE `portfolio_profile` (
  `id` bigint(20) NOT NULL,
  `full_name` varchar(150) NOT NULL,
  `title` varchar(150) NOT NULL,
  `photo` varchar(100) DEFAULT NULL,
  `short_intro` longtext NOT NULL,
  `biography` longtext NOT NULL,
  `date_of_birth` date DEFAULT NULL,
  `place_of_birth` varchar(150) NOT NULL,
  `email` varchar(254) NOT NULL,
  `phone` varchar(30) NOT NULL,
  `about_description` longtext NOT NULL,
  `github_url` varchar(200) NOT NULL,
  `linkedin_url` varchar(200) NOT NULL,
  `facebook_url` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `portfolio_profile`
--

INSERT INTO `portfolio_profile` (`id`, `full_name`, `title`, `photo`, `short_intro`, `biography`, `date_of_birth`, `place_of_birth`, `email`, `phone`, `about_description`, `github_url`, `linkedin_url`, `facebook_url`) VALUES
(1, 'Dominica Leonizia Da Cruz Sarmento', 'Personal Portfolio Website Development Using Python Django with a MySQL Database.', 'profile/...png', 'To develop a modern, responsive, and professional personal portfolio website. This website will present information about personal identity, profile, education, skills, work experience, projects, and contact details. The system will be developed using the Django framework and a MySQL database to manage and store information and data.', 'I am Dominica Leonizia da Cruz Sarmento, an Informatics Engineering student at the Faculty of Engineering, Science and Technology, Universidade Nacional Timor Lorosa\'e (UNTL). I focus on web development with Python, Django, Bootstrap and MySQL, and I have built projects such as TaskBoard, Expense Tracker, Timor Food and a Student List CRUD website.', '2007-07-22', 'Viqueque/Ossu/Uabubo', '25032dominicaldcs@gmail.com', '+670 76707475', 'My interest in technology began with a movie that showed how skilled people can understand and control complex digital systems. That made me curious about how systems really work, and it pushed me to study Informatics. I also enjoy programming because I like mathematics and solving problems step by step.\r\n\r\nMy goal is to build an application for my parents\' company and use technology to make their work easier. Outside of studying, I like playing games on my laptop. I am always ready to learn new things and I am open to internships and collaboration.', 'https://github.com/DominicaLdcs', 'https://www.linkedin.com/in/dominica-sarmento-b07809372', 'https://www.facebook.com/dominica.l.dcs');

-- --------------------------------------------------------

--
-- Struktur dari tabel `portfolio_project`
--

CREATE TABLE `portfolio_project` (
  `id` bigint(20) NOT NULL,
  `name` varchar(200) NOT NULL,
  `description` longtext NOT NULL,
  `image` varchar(100) DEFAULT NULL,
  `technologies` varchar(300) NOT NULL,
  `link` varchar(200) NOT NULL,
  `created_at` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `portfolio_project`
--

INSERT INTO `portfolio_project` (`id`, `name`, `description`, `image`, `technologies`, `link`, `created_at`) VALUES
(1, 'Personal Portfolio Website', 'A responsive portfolio built with Django, Bootstrap 5 and MySQL.', 'projects/personal_portfolio.png', 'Python, Django, Bootstrap, MySQL', '', '2026-11-24 09:04:28.823441'),
(2, 'TaskBoard - Desktop Task Management Application', 'A desktop task management app with a Kanban-style board. Users can add, edit, move and delete tasks across To Do, In Progress and Done columns. Data is stored in SQLite.', 'projects/taskboard.jpeg', 'Python, PySide6, SQLite, GitHub', '', '2026-11-24 09:48:15.883873'),
(3, 'Expense Tracker - Web Application', 'A web-based expense tracker built with Django. Users can record income and expenses, organize them by category, and view spending summaries. Data is stored in a MySQL database.', 'projects/expense_tracker.png', 'Python, Django, HTML, CSS, JavaScript, Bootstrap, MySQL', 'https://expensehub.pythonanywhere.com/', '2026-11-24 09:50:54.835767'),
(4, 'Timor Food - Food Ordering App', 'A food ordering app for Timor-Leste. Customers can browse the menu, choose their meals, add them to an order and place it. Admins can manage menu items and orders.', 'projects/TF_tFfWRtc.jpeg', 'Python, Django, HTML, CSS, JavaScript, Bootstrap, MySQL', '', '2026-11-24 09:52:53.281970'),
(5, 'Student List - CRUD Web Application', 'A student management website with full CRUD features. Users can add, view, edit and delete student records. The site is hosted online on InfinityFree and stores its data in a MySQL database.', 'projects/student_list_CRUD.jpeg', 'PHP, MySQL, HTML, CSS, JavaScript', '', '2026-11-24 09:55:02.518470'),
(6, 'Student Registration & Management System - Pre-Primary School', 'A registration and student management system for a pre-primary school. Staff can register students, manage their records, and search or update student data. Data is stored in MySQL.', 'projects/registration_pre_primary_school.jpeg', 'Python, Django, HTML, CSS, JavaScript, Bootstrap, MySQL', '', '2026-11-24 11:05:31.243520');

-- --------------------------------------------------------

--
-- Struktur dari tabel `portfolio_skill`
--

CREATE TABLE `portfolio_skill` (
  `id` bigint(20) NOT NULL,
  `name` varchar(100) NOT NULL,
  `level` smallint(5) UNSIGNED NOT NULL CHECK (`level` >= 0),
  `icon` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `portfolio_skill`
--

INSERT INTO `portfolio_skill` (`id`, `name`, `level`, `icon`) VALUES
(1, 'Python', 85, ''),
(2, 'Django', 80, ''),
(3, 'HTML', 90, ''),
(4, 'CSS', 85, ''),
(5, 'JavaScript', 70, ''),
(6, 'MySQL', 75, ''),
(7, 'PHP', 60, ''),
(8, 'Data Base', 65, ''),
(9, 'Design', 80, ''),
(10, 'Linux', 45, '');

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `auth_group`
--
ALTER TABLE `auth_group`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indeks untuk tabel `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_group_permissions_group_id_permission_id_0cd325b0_uniq` (`group_id`,`permission_id`),
  ADD KEY `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` (`permission_id`);

--
-- Indeks untuk tabel `auth_permission`
--
ALTER TABLE `auth_permission`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_permission_content_type_id_codename_01ab375a_uniq` (`content_type_id`,`codename`);

--
-- Indeks untuk tabel `auth_user`
--
ALTER TABLE `auth_user`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indeks untuk tabel `auth_user_groups`
--
ALTER TABLE `auth_user_groups`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_user_groups_user_id_group_id_94350c0c_uniq` (`user_id`,`group_id`),
  ADD KEY `auth_user_groups_group_id_97559544_fk_auth_group_id` (`group_id`);

--
-- Indeks untuk tabel `auth_user_user_permissions`
--
ALTER TABLE `auth_user_user_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_user_user_permissions_user_id_permission_id_14a6b632_uniq` (`user_id`,`permission_id`),
  ADD KEY `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` (`permission_id`);

--
-- Indeks untuk tabel `django_admin_log`
--
ALTER TABLE `django_admin_log`
  ADD PRIMARY KEY (`id`),
  ADD KEY `django_admin_log_content_type_id_c4bce8eb_fk_django_co` (`content_type_id`),
  ADD KEY `django_admin_log_user_id_c564eba6_fk_auth_user_id` (`user_id`);

--
-- Indeks untuk tabel `django_content_type`
--
ALTER TABLE `django_content_type`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`);

--
-- Indeks untuk tabel `django_migrations`
--
ALTER TABLE `django_migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `django_session`
--
ALTER TABLE `django_session`
  ADD PRIMARY KEY (`session_key`),
  ADD KEY `django_session_expire_date_a5c62663` (`expire_date`);

--
-- Indeks untuk tabel `portfolio_contactmessage`
--
ALTER TABLE `portfolio_contactmessage`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `portfolio_education`
--
ALTER TABLE `portfolio_education`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `portfolio_experience`
--
ALTER TABLE `portfolio_experience`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `portfolio_profile`
--
ALTER TABLE `portfolio_profile`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `portfolio_project`
--
ALTER TABLE `portfolio_project`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `portfolio_skill`
--
ALTER TABLE `portfolio_skill`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `auth_group`
--
ALTER TABLE `auth_group`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `auth_permission`
--
ALTER TABLE `auth_permission`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=49;

--
-- AUTO_INCREMENT untuk tabel `auth_user`
--
ALTER TABLE `auth_user`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT untuk tabel `auth_user_groups`
--
ALTER TABLE `auth_user_groups`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `auth_user_user_permissions`
--
ALTER TABLE `auth_user_user_permissions`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `django_admin_log`
--
ALTER TABLE `django_admin_log`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=35;

--
-- AUTO_INCREMENT untuk tabel `django_content_type`
--
ALTER TABLE `django_content_type`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT untuk tabel `django_migrations`
--
ALTER TABLE `django_migrations`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT untuk tabel `portfolio_contactmessage`
--
ALTER TABLE `portfolio_contactmessage`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT untuk tabel `portfolio_education`
--
ALTER TABLE `portfolio_education`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT untuk tabel `portfolio_experience`
--
ALTER TABLE `portfolio_experience`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT untuk tabel `portfolio_profile`
--
ALTER TABLE `portfolio_profile`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT untuk tabel `portfolio_project`
--
ALTER TABLE `portfolio_project`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT untuk tabel `portfolio_skill`
--
ALTER TABLE `portfolio_skill`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  ADD CONSTRAINT `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  ADD CONSTRAINT `auth_group_permissions_group_id_b120cbf9_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`);

--
-- Ketidakleluasaan untuk tabel `auth_permission`
--
ALTER TABLE `auth_permission`
  ADD CONSTRAINT `auth_permission_content_type_id_2f476e4b_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`);

--
-- Ketidakleluasaan untuk tabel `auth_user_groups`
--
ALTER TABLE `auth_user_groups`
  ADD CONSTRAINT `auth_user_groups_group_id_97559544_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`),
  ADD CONSTRAINT `auth_user_groups_user_id_6a12ed8b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

--
-- Ketidakleluasaan untuk tabel `auth_user_user_permissions`
--
ALTER TABLE `auth_user_user_permissions`
  ADD CONSTRAINT `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  ADD CONSTRAINT `auth_user_user_permissions_user_id_a95ead1b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

--
-- Ketidakleluasaan untuk tabel `django_admin_log`
--
ALTER TABLE `django_admin_log`
  ADD CONSTRAINT `django_admin_log_content_type_id_c4bce8eb_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`),
  ADD CONSTRAINT `django_admin_log_user_id_c564eba6_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
