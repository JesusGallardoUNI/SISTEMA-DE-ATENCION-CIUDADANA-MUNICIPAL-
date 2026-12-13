-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 13-12-2026 a las 20:11:41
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
-- Base de datos: `gobierno_municipal`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `ayuntamiento`
--

CREATE TABLE `ayuntamiento` (
  `id` int(11) NOT NULL,
  `municipio` varchar(50) NOT NULL DEFAULT 'Guadalupe',
  `nombre` varchar(80) NOT NULL,
  `cargo` varchar(30) NOT NULL,
  `correo` varchar(80) NOT NULL,
  `clave` varchar(80) NOT NULL,
  `habilitado` tinyint(1) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `colonias_guadalupe`
--

CREATE TABLE `colonias_guadalupe` (
  `id` int(11) NOT NULL,
  `tipo_asentamiento` varchar(30) NOT NULL,
  `nombre` varchar(60) NOT NULL,
  `codigo_postal` int(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Disparadores `colonias_guadalupe`
--
DELIMITER $$
CREATE TRIGGER `ActualizarNombres` AFTER UPDATE ON `colonias_guadalupe` FOR EACH ROW BEGIN
    UPDATE reportes_colonias
    SET nombre_colonia = NEW.nombre
    WHERE nombre_colonia = OLD.nombre;
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `BorrarNombres` AFTER DELETE ON `colonias_guadalupe` FOR EACH ROW BEGIN
    DELETE FROM reportes_colonias
    WHERE nombre_colonia = OLD.nombre;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `reportes_colonias`
--

CREATE TABLE `reportes_colonias` (
  `id` int(11) NOT NULL,
  `nombre_persona` varchar(60) DEFAULT NULL,
  `telefono_persona` bigint(20) DEFAULT NULL,
  `estado` varchar(15) NOT NULL,
  `municipio` varchar(30) NOT NULL,
  `codigo_postal` int(11) NOT NULL,
  `nombre_colonia` varchar(70) NOT NULL,
  `tipo_reporte` int(11) NOT NULL,
  `especificacion` varchar(70) NOT NULL,
  `descripcion` varchar(500) NOT NULL,
  `nombre_calle` varchar(70) NOT NULL,
  `ubicacion` varchar(75) NOT NULL,
  `imagen` varchar(100) NOT NULL,
  `fecha` date NOT NULL,
  `clave` varchar(30) NOT NULL,
  `resuelto` varchar(15) NOT NULL,
  `descartado` varchar(5) DEFAULT NULL,
  `id_encargado` int(11) DEFAULT NULL,
  `encargado_area` varchar(70) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `reportes_descartados`
--

CREATE TABLE `reportes_descartados` (
  `id` int(11) NOT NULL,
  `id_reporte` int(11) NOT NULL,
  `tipo` varchar(30) NOT NULL,
  `motivo` varchar(150) NOT NULL,
  `encargado` int(5) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `reportes_especificacion`
--

CREATE TABLE `reportes_especificacion` (
  `id` int(11) NOT NULL,
  `seccion` varchar(60) NOT NULL,
  `secretaria_nombre` varchar(60) NOT NULL,
  `problema` varchar(70) NOT NULL,
  `encargado` varchar(70) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `reportes_resueltos`
--

CREATE TABLE `reportes_resueltos` (
  `id` int(11) NOT NULL,
  `clave` varchar(30) NOT NULL,
  `nombre_colonia` varchar(50) NOT NULL,
  `tipo_reporte` int(11) NOT NULL,
  `resuelto` varchar(5) NOT NULL,
  `foto` varchar(100) NOT NULL,
  `costo` decimal(10,2) DEFAULT NULL,
  `descripcion` varchar(200) NOT NULL,
  `fecha_resuelto` date NOT NULL,
  `retraso` int(11) NOT NULL,
  `id_encargado` int(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `secretarias`
--

CREATE TABLE `secretarias` (
  `id` int(11) NOT NULL,
  `nombre_secretaria` varchar(60) NOT NULL,
  `area_encargada` varchar(60) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `secretarias_cuentas`
--

CREATE TABLE `secretarias_cuentas` (
  `id_encargado` int(11) NOT NULL,
  `Nombres` varchar(50) NOT NULL,
  `Apellidos` varchar(50) NOT NULL,
  `Edad` int(11) NOT NULL,
  `Sexo` varchar(15) NOT NULL,
  `FDN` date NOT NULL,
  `Telefono` bigint(20) NOT NULL,
  `Nombre_Secretaria` varchar(50) NOT NULL,
  `Area_Encargada` varchar(70) NOT NULL,
  `Correo` varchar(30) NOT NULL,
  `Acceso` varchar(30) NOT NULL,
  `Administrativo` varchar(10) NOT NULL,
  `RH` varchar(10) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `solicitud_cambios`
--

CREATE TABLE `solicitud_cambios` (
  `id` int(11) NOT NULL,
  `fecha` date NOT NULL,
  `id_empleado` int(11) NOT NULL,
  `nombre` varchar(60) NOT NULL,
  `cargo_actual` varchar(70) NOT NULL,
  `cargo_nuevo` varchar(70) NOT NULL,
  `cambio_permanente` varchar(5) NOT NULL,
  `motivos` varchar(500) NOT NULL,
  `Aprobado` varchar(5) DEFAULT NULL,
  `indicaciones` varchar(300) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `ayuntamiento`
--
ALTER TABLE `ayuntamiento`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `colonias_guadalupe`
--
ALTER TABLE `colonias_guadalupe`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `reportes_colonias`
--
ALTER TABLE `reportes_colonias`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uno` (`clave`),
  ADD KEY `nombre_colonia` (`nombre_colonia`),
  ADD KEY `nombre_colonia_2` (`nombre_colonia`);

--
-- Indices de la tabla `reportes_descartados`
--
ALTER TABLE `reportes_descartados`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `reportes_especificacion`
--
ALTER TABLE `reportes_especificacion`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `reportes_resueltos`
--
ALTER TABLE `reportes_resueltos`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uno` (`clave`);

--
-- Indices de la tabla `secretarias`
--
ALTER TABLE `secretarias`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `secretarias_cuentas`
--
ALTER TABLE `secretarias_cuentas`
  ADD PRIMARY KEY (`id_encargado`);

--
-- Indices de la tabla `solicitud_cambios`
--
ALTER TABLE `solicitud_cambios`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `ayuntamiento`
--
ALTER TABLE `ayuntamiento`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `colonias_guadalupe`
--
ALTER TABLE `colonias_guadalupe`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `reportes_colonias`
--
ALTER TABLE `reportes_colonias`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `reportes_descartados`
--
ALTER TABLE `reportes_descartados`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `reportes_especificacion`
--
ALTER TABLE `reportes_especificacion`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `reportes_resueltos`
--
ALTER TABLE `reportes_resueltos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `secretarias`
--
ALTER TABLE `secretarias`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `secretarias_cuentas`
--
ALTER TABLE `secretarias_cuentas`
  MODIFY `id_encargado` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `solicitud_cambios`
--
ALTER TABLE `solicitud_cambios`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
