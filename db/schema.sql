-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 12-08-2026 a las 21:00:06
-- Versión del servidor: 10.4.32-MariaDB
-- Versión de PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `sistema_asistencia_nfc`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `aprendiz`
--

CREATE TABLE `aprendiz` (
  `id_aprendiz` int(11) NOT NULL,
  `nombre` varchar(150) NOT NULL,
  `numero_identidad` varchar(20) NOT NULL,
  `serial_nfc` varchar(200) DEFAULT NULL,
  `id_ficha` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `aprendiz`
--

INSERT INTO `aprendiz` (`id_aprendiz`, `nombre`, `numero_identidad`, `serial_nfc`, `id_ficha`) VALUES
(1, 'Kevin Santiago Saavedra', '1012345678', '04:83:B7:B7:23:03:89', 2876541),
(2, 'Martin Julian Torres Fierro', '1023456789', '04:E3:81:B2:23:03:89', 2876541),
(3, 'Juan David Gomez Martinez', '1034567890', '04:F3:9D:BB:23:03:89', 2876541),
(4, 'Damian Alexander Martinez Castro', '1077596520', '04:73:C5:BA:23:03:89', 2876541);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `asistencia`
--

CREATE TABLE `asistencia` (
  `id_asistencia` int(11) NOT NULL,
  `id_sesion` int(11) NOT NULL,
  `id_aprendiz` int(11) NOT NULL,
  `fecha_hora_registro` datetime DEFAULT NULL,
  `estado` enum('PRESENTE','RETARDO','AUSENTE') NOT NULL,
  `metodo_registro` enum('NFC','MANUAL') NOT NULL DEFAULT 'NFC',
  `es_manual` tinyint(1) NOT NULL DEFAULT 0,
  `motivo_manual` varchar(255) DEFAULT NULL,
  `id_instructor_registro` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `asistencia`
--

INSERT INTO `asistencia` (`id_asistencia`, `id_sesion`, `id_aprendiz`, `fecha_hora_registro`, `estado`, `metodo_registro`, `es_manual`, `motivo_manual`, `id_instructor_registro`) VALUES
(1, 29, 4, '2026-07-21 22:28:42', 'PRESENTE', 'NFC', 0, NULL, NULL),
(2, 29, 1, '2026-07-21 22:29:18', 'PRESENTE', 'NFC', 0, NULL, NULL),
(3, 29, 2, '2026-07-21 22:29:20', 'PRESENTE', 'NFC', 0, NULL, NULL),
(4, 29, 3, '2026-07-21 22:30:02', 'PRESENTE', 'NFC', 0, NULL, NULL),
(5, 31, 1, '2026-07-21 22:47:43', 'PRESENTE', 'NFC', 0, NULL, 1),
(6, 31, 2, '2026-07-21 22:47:47', 'PRESENTE', 'NFC', 0, NULL, 1),
(7, 31, 3, '2026-07-21 22:47:50', 'PRESENTE', 'NFC', 0, NULL, 1),
(8, 31, 4, '2026-07-21 22:47:53', 'PRESENTE', 'NFC', 0, NULL, 1),
(9, 36, 4, '2026-07-25 18:17:14', 'PRESENTE', 'NFC', 0, NULL, 1),
(10, 36, 1, '2026-07-25 18:17:48', 'PRESENTE', 'NFC', 0, NULL, 1),
(11, 38, 1, '2026-07-25 18:32:04', 'PRESENTE', 'NFC', 0, NULL, NULL),
(12, 38, 2, '2026-07-25 18:32:07', 'PRESENTE', 'NFC', 0, NULL, NULL),
(13, 38, 3, '2026-07-25 18:32:08', 'PRESENTE', 'NFC', 0, NULL, NULL),
(14, 38, 4, '2026-07-25 18:32:10', 'PRESENTE', 'NFC', 0, NULL, NULL),
(15, 39, 2, '2026-07-25 18:32:45', 'PRESENTE', 'NFC', 0, NULL, NULL),
(16, 39, 1, '2026-07-25 18:32:54', 'PRESENTE', 'NFC', 0, NULL, NULL),
(17, 39, 4, '2026-07-25 18:33:18', 'PRESENTE', 'NFC', 0, NULL, NULL),
(18, 39, 3, '2026-07-25 18:33:21', 'PRESENTE', 'NFC', 0, NULL, NULL),
(19, 40, 3, '2026-07-25 18:34:07', 'PRESENTE', 'NFC', 0, NULL, NULL),
(20, 40, 4, '2026-07-25 18:34:17', 'PRESENTE', 'NFC', 0, NULL, NULL),
(21, 41, 1, '2026-08-01 14:13:45', 'PRESENTE', 'NFC', 0, NULL, 1),
(22, 41, 3, '2026-08-01 14:13:50', 'PRESENTE', 'NFC', 0, NULL, 1),
(23, 41, 2, '2026-08-01 14:13:56', 'PRESENTE', 'NFC', 0, NULL, 1),
(24, 41, 4, '2026-08-01 14:14:01', 'PRESENTE', 'NFC', 0, NULL, 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `competencia`
--

CREATE TABLE `competencia` (
  `id_competencia` int(11) NOT NULL,
  `nombre` varchar(150) NOT NULL,
  `codigo` varchar(30) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `competencia`
--

INSERT INTO `competencia` (`id_competencia`, `nombre`, `codigo`) VALUES
(1, 'Desarrollo de Software', 'DS001'),
(2, 'Bases de Datos', 'BD001');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `ficha`
--

CREATE TABLE `ficha` (
  `id_ficha` int(11) NOT NULL,
  `nombre_programa` varchar(150) NOT NULL,
  `jornada` varchar(30) NOT NULL,
  `id_instructor_asignado` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `ficha`
--

INSERT INTO `ficha` (`id_ficha`, `nombre_programa`, `jornada`, `id_instructor_asignado`) VALUES
(2876541, 'Análisis y Desarrollo de Software', 'Mañana', 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `instructor`
--

CREATE TABLE `instructor` (
  `id_instructor` int(11) NOT NULL,
  `usuario` varchar(50) NOT NULL,
  `numero_identidad` varchar(20) NOT NULL,
  `contrasena` varchar(255) NOT NULL,
  `correo` varchar(100) NOT NULL,
  `departamento` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `instructor`
--

INSERT INTO `instructor` (`id_instructor`, `usuario`, `numero_identidad`, `contrasena`, `correo`, `departamento`) VALUES
(1, 'admin', '1001234567', '$2y$10$LKLQoYHU0EnruGjRH8qEBOQ5GfhvWSeyUkynFTNjo1tRTgQ8pvLtC', 'admin@sena.edu.co', 'ADSO');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sesion_asistencia`
--

CREATE TABLE `sesion_asistencia` (
  `id_sesion` int(11) NOT NULL,
  `id_ficha` int(11) NOT NULL,
  `id_competencia` int(11) NOT NULL,
  `fecha_inicio` datetime NOT NULL,
  `fecha_fin` datetime DEFAULT NULL,
  `tolerancia_minutos` int(11) NOT NULL DEFAULT 10,
  `estado` enum('ACTIVA','CERRADA') NOT NULL DEFAULT 'ACTIVA'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `sesion_asistencia`
--

INSERT INTO `sesion_asistencia` (`id_sesion`, `id_ficha`, `id_competencia`, `fecha_inicio`, `fecha_fin`, `tolerancia_minutos`, `estado`) VALUES
(1, 2876541, 1, '2026-07-21 18:09:40', NULL, 15, 'ACTIVA'),
(2, 2876541, 1, '2026-07-21 18:10:35', NULL, 5, 'ACTIVA'),
(3, 2876541, 1, '2026-07-21 18:45:08', NULL, 5, 'ACTIVA'),
(4, 2876541, 1, '2026-07-21 18:52:09', NULL, 15, 'ACTIVA'),
(5, 2876541, 1, '2026-07-21 18:53:05', NULL, 15, 'ACTIVA'),
(6, 2876541, 1, '2026-07-21 18:56:42', NULL, 15, 'ACTIVA'),
(7, 2876541, 1, '2026-07-21 18:58:52', NULL, 15, 'ACTIVA'),
(8, 2876541, 1, '2026-07-21 18:59:28', NULL, 15, 'ACTIVA'),
(9, 2876541, 2, '2026-07-21 20:02:31', NULL, 5, 'ACTIVA'),
(10, 2876541, 1, '2026-07-21 20:50:31', NULL, 15, 'ACTIVA'),
(11, 2876541, 1, '2026-07-21 20:55:51', NULL, 15, 'ACTIVA'),
(12, 2876541, 1, '2026-07-21 20:58:57', NULL, 15, 'ACTIVA'),
(13, 2876541, 2, '2026-07-21 21:05:59', NULL, 15, 'ACTIVA'),
(14, 2876541, 1, '2026-07-21 21:07:00', NULL, 15, 'ACTIVA'),
(15, 2876541, 2, '2026-07-21 21:16:39', NULL, 15, 'ACTIVA'),
(16, 2876541, 1, '2026-07-21 21:45:13', '2026-07-21 22:14:04', 15, 'CERRADA'),
(17, 2876541, 1, '2026-07-21 22:14:20', '2026-07-21 22:14:36', 10, 'CERRADA'),
(18, 2876541, 1, '2026-07-21 22:16:15', NULL, 15, 'ACTIVA'),
(19, 2876541, 1, '2026-07-21 22:16:36', NULL, 10, 'ACTIVA'),
(20, 2876541, 1, '2026-07-21 22:18:01', '2026-07-21 22:19:44', 10, 'CERRADA'),
(21, 2876541, 1, '2026-07-21 22:19:57', NULL, 15, 'ACTIVA'),
(22, 2876541, 1, '2026-07-21 22:20:02', NULL, 15, 'ACTIVA'),
(23, 2876541, 1, '2026-07-21 22:20:05', NULL, 15, 'ACTIVA'),
(24, 2876541, 1, '2026-07-21 22:20:34', '2026-07-21 22:20:42', 15, 'CERRADA'),
(25, 2876541, 1, '2026-07-21 22:20:57', NULL, 30, 'ACTIVA'),
(26, 2876541, 1, '2026-07-21 22:21:28', '2026-07-21 22:23:42', 30, 'CERRADA'),
(27, 2876541, 1, '2026-07-21 22:24:18', '2026-07-21 22:24:47', 0, 'CERRADA'),
(28, 2876541, 1, '2026-07-21 22:27:47', '2026-07-21 22:38:13', 15, 'CERRADA'),
(29, 2876541, 1, '2026-07-21 22:28:32', '2026-07-21 22:30:18', 15, 'CERRADA'),
(30, 2876541, 2, '2026-07-21 22:39:01', NULL, 15, 'ACTIVA'),
(31, 2876541, 2, '2026-07-21 22:47:37', '2026-07-21 22:48:19', 30, 'CERRADA'),
(32, 2876541, 1, '2026-07-21 22:48:57', NULL, 15, 'ACTIVA'),
(33, 2876541, 1, '2026-07-25 05:32:30', '2026-07-25 05:32:37', 5, 'CERRADA'),
(34, 2876541, 1, '2026-07-25 05:35:40', '2026-07-25 05:35:52', 5, 'CERRADA'),
(35, 2876541, 2, '2026-07-25 18:12:20', '2026-07-25 18:12:28', 25, 'CERRADA'),
(36, 2876541, 1, '2026-07-25 18:16:33', '2026-07-25 18:18:36', 15, 'CERRADA'),
(37, 2876541, 2, '2026-07-25 18:22:43', '2026-07-25 18:24:41', 15, 'CERRADA'),
(38, 2876541, 1, '2026-07-25 18:31:14', '2026-07-25 18:32:23', 5, 'CERRADA'),
(39, 2876541, 1, '2026-07-25 18:32:41', '2026-07-25 18:33:26', 30, 'CERRADA'),
(40, 2876541, 1, '2026-07-25 18:33:35', NULL, 15, 'ACTIVA'),
(41, 2876541, 2, '2026-08-01 14:12:52', '2026-08-01 14:15:13', 15, 'CERRADA');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `aprendiz`
--
ALTER TABLE `aprendiz`
  ADD PRIMARY KEY (`id_aprendiz`),
  ADD UNIQUE KEY `numero_identidad` (`numero_identidad`),
  ADD UNIQUE KEY `serial_nfc` (`serial_nfc`),
  ADD KEY `id_ficha` (`id_ficha`);

--
-- Indices de la tabla `asistencia`
--
ALTER TABLE `asistencia`
  ADD PRIMARY KEY (`id_asistencia`),
  ADD UNIQUE KEY `id_sesion` (`id_sesion`,`id_aprendiz`),
  ADD KEY `id_aprendiz` (`id_aprendiz`),
  ADD KEY `id_instructor_registro` (`id_instructor_registro`);

--
-- Indices de la tabla `competencia`
--
ALTER TABLE `competencia`
  ADD PRIMARY KEY (`id_competencia`);

--
-- Indices de la tabla `ficha`
--
ALTER TABLE `ficha`
  ADD PRIMARY KEY (`id_ficha`),
  ADD KEY `id_instructor_asignado` (`id_instructor_asignado`);

--
-- Indices de la tabla `instructor`
--
ALTER TABLE `instructor`
  ADD PRIMARY KEY (`id_instructor`),
  ADD UNIQUE KEY `usuario` (`usuario`),
  ADD UNIQUE KEY `numero_identidad` (`numero_identidad`),
  ADD UNIQUE KEY `correo` (`correo`);

--
-- Indices de la tabla `sesion_asistencia`
--
ALTER TABLE `sesion_asistencia`
  ADD PRIMARY KEY (`id_sesion`),
  ADD KEY `id_ficha` (`id_ficha`),
  ADD KEY `id_competencia` (`id_competencia`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `aprendiz`
--
ALTER TABLE `aprendiz`
  MODIFY `id_aprendiz` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de la tabla `asistencia`
--
ALTER TABLE `asistencia`
  MODIFY `id_asistencia` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT de la tabla `competencia`
--
ALTER TABLE `competencia`
  MODIFY `id_competencia` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de la tabla `instructor`
--
ALTER TABLE `instructor`
  MODIFY `id_instructor` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `sesion_asistencia`
--
ALTER TABLE `sesion_asistencia`
  MODIFY `id_sesion` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=42;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `aprendiz`
--
ALTER TABLE `aprendiz`
  ADD CONSTRAINT `aprendiz_ibfk_1` FOREIGN KEY (`id_ficha`) REFERENCES `ficha` (`id_ficha`);

--
-- Filtros para la tabla `asistencia`
--
ALTER TABLE `asistencia`
  ADD CONSTRAINT `asistencia_ibfk_1` FOREIGN KEY (`id_sesion`) REFERENCES `sesion_asistencia` (`id_sesion`),
  ADD CONSTRAINT `asistencia_ibfk_2` FOREIGN KEY (`id_aprendiz`) REFERENCES `aprendiz` (`id_aprendiz`),
  ADD CONSTRAINT `asistencia_ibfk_3` FOREIGN KEY (`id_instructor_registro`) REFERENCES `instructor` (`id_instructor`);

--
-- Filtros para la tabla `ficha`
--
ALTER TABLE `ficha`
  ADD CONSTRAINT `ficha_ibfk_1` FOREIGN KEY (`id_instructor_asignado`) REFERENCES `instructor` (`id_instructor`);

--
-- Filtros para la tabla `sesion_asistencia`
--
ALTER TABLE `sesion_asistencia`
  ADD CONSTRAINT `sesion_asistencia_ibfk_1` FOREIGN KEY (`id_ficha`) REFERENCES `ficha` (`id_ficha`),
  ADD CONSTRAINT `sesion_asistencia_ibfk_2` FOREIGN KEY (`id_competencia`) REFERENCES `competencia` (`id_competencia`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
