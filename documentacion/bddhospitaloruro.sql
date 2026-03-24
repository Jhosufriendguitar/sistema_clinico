-- phpMyAdmin SQL Dump
-- version 4.9.1
-- https://www.phpmyadmin.net/
--
-- Servidor: localhost
-- Tiempo de generación: 02-03-2026 a las 16:09:27
-- Versión del servidor: 8.0.17
-- Versión de PHP: 7.3.10

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET AUTOCOMMIT = 0;
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `bddhospitaloruro`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `admision`
--

CREATE TABLE `admision` (
  `idadmision` int(11) NOT NULL,
  `fecha_entrada` date DEFAULT NULL,
  `hora` datetime DEFAULT NULL,
  `fecha_salida` date DEFAULT NULL,
  `hora_salida` datetime DEFAULT NULL,
  `persona_idpersona` int(11) NOT NULL,
  `institucion_idinstitucion` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Volcado de datos para la tabla `admision`
--

INSERT INTO `admision` (`idadmision`, `fecha_entrada`, `hora`, `fecha_salida`, `hora_salida`, `persona_idpersona`, `institucion_idinstitucion`) VALUES
(2, '2026-01-14', '0000-00-00 00:00:00', NULL, NULL, 10, 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `asignacion_cama`
--

CREATE TABLE `asignacion_cama` (
  `idasignacion_cama` int(11) NOT NULL,
  `detalle` varchar(500) DEFAULT NULL,
  `cama_idcama` int(11) NOT NULL,
  `admision_idadmision` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cama`
--

CREATE TABLE `cama` (
  `idcama` int(11) NOT NULL,
  `descipcino` varchar(45) DEFAULT NULL,
  `estado` varchar(45) DEFAULT NULL,
  `sala_idsala` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cita_medica`
--

CREATE TABLE `cita_medica` (
  `idcita_medica` int(11) NOT NULL,
  `fecha` datetime DEFAULT NULL,
  `detalle` varchar(500) DEFAULT NULL,
  `estado` varchar(45) DEFAULT NULL,
  `empleado_idempleado` int(11) NOT NULL,
  `persona_idpersona` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `consentimiento`
--

CREATE TABLE `consentimiento` (
  `idconsentimiento` int(11) NOT NULL,
  `fecha_consentimiento` date DEFAULT NULL,
  `nombre_procedimiento` varchar(250) DEFAULT NULL,
  `explicacion` varchar(500) DEFAULT NULL,
  `duracion` varchar(45) DEFAULT NULL,
  `medicamentos` text,
  `utilidad` text,
  `beneficios` text,
  `contradicciones` text,
  `riesgos` text,
  `explicacion_clara` text,
  `encargado_idencargado` int(11) NOT NULL,
  `descripcion_operacion_iddescripcion_operacion` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `descripcion_operacion`
--

CREATE TABLE `descripcion_operacion` (
  `iddescripcion_operacion` int(11) NOT NULL,
  `diagnostico_preoperatorio` text,
  `operacion` text,
  `diagnostico_postoperatorio` text,
  `anestesia` text,
  `fecha_inicio` date DEFAULT NULL,
  `horainicio` datetime DEFAULT NULL,
  `fecha_fin` date DEFAULT NULL,
  `hora_fin` datetime DEFAULT NULL,
  `hallasgos_operatorios` varchar(5000) DEFAULT NULL,
  `precedimientos` varchar(5000) DEFAULT NULL,
  `admision_idadmision` int(11) NOT NULL,
  `intervencionistas_idintervencionistas` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `detalle_pagos`
--

CREATE TABLE `detalle_pagos` (
  `iddetalle_pagos` int(11) NOT NULL,
  `transaccion_idtransaccion` int(11) NOT NULL,
  `admision_idadmision` int(11) NOT NULL,
  `esatdo` varchar(45) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `empleado`
--

CREATE TABLE `empleado` (
  `idempleado` int(11) NOT NULL,
  `cargo` varchar(250) DEFAULT NULL,
  `especialidad` varchar(1500) DEFAULT NULL,
  `tipo` varchar(45) DEFAULT NULL,
  `usuario` varchar(45) DEFAULT NULL,
  `contrasenia` varchar(260) DEFAULT NULL,
  `persona_idpersona` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Volcado de datos para la tabla `empleado`
--

INSERT INTO `empleado` (`idempleado`, `cargo`, `especialidad`, `tipo`, `usuario`, `contrasenia`, `persona_idpersona`) VALUES
(1, 'Administrador de Sistemas', 'Tecnologías de Información', 'ADMIN TÉCNICO', 'admin', 'admin123', 1),
(2, 'Médico Cirujano', 'Cirugía General', 'MÉDICO', 'rsanchez', 'medico123', 2),
(3, 'Médico Internista', 'Medicina Interna', 'MÉDICO', 'lmendoza', 'medico123', 3),
(4, 'Médico Pediatra', 'Pediatría', 'MÉDICO', 'cperez', 'medico123', 4),
(5, 'Enfermera Jefe', 'Enfermería General', 'ENFERMERÍA', 'cflores', 'enfermera123', 5),
(6, 'Enfermero', 'Enfermería General', 'ENFERMERÍA', 'jtorrez', 'enfermero123', 6),
(7, 'Enfermera', 'Enfermería General', 'ENFERMERÍA', 'mlopez', 'enfermera123', 7),
(8, 'Química Farmacéutica', 'Farmacia Clínica', 'FARMACIA', 'pvega', 'farmacia123', 8),
(9, 'Químico Farmacéutico', 'Farmacia Clínica', 'FARMACIA', 'mgutierrez', 'farmacia123', 9),
(10, 'Administrador', 'Administración Hospitalaria', 'ADMINISTRATIVO', 'mchoque', 'admin123', 10),
(11, 'Administradora', 'Administración Hospitalaria', 'ADMINISTRATIVO', 'amamani', 'admin123', 11),
(12, 'Cajero', 'Caja y Facturación', 'CAJA', 'prodriguez', 'caja123', 12),
(13, 'Cajera', 'Caja y Facturación', 'CAJA', 'svargas', 'caja123', 13);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `encargado`
--

CREATE TABLE `encargado` (
  `idencargado` int(11) NOT NULL,
  `detalle` varchar(250) DEFAULT NULL,
  `fecha_cargo` date DEFAULT NULL,
  `empleado_idempleado` int(11) NOT NULL,
  `admision_idadmision` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Volcado de datos para la tabla `encargado`
--

INSERT INTO `encargado` (`idencargado`, `detalle`, `fecha_cargo`, `empleado_idempleado`, `admision_idadmision`) VALUES
(1, 'Encargado de admisión', '2026-01-14', 1, 2);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `entrega`
--

CREATE TABLE `entrega` (
  `identrega` int(11) NOT NULL,
  `cantidad` int(11) DEFAULT NULL,
  `venta_idventa` int(11) NOT NULL,
  `medicamento_idmedicamento` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `epicrisis`
--

CREATE TABLE `epicrisis` (
  `idepicrisis` int(11) NOT NULL,
  `fecha_epicrisis` date DEFAULT NULL,
  `datos_egreso` varchar(5000) DEFAULT NULL,
  `estado_egreso` varchar(500) DEFAULT NULL,
  `causa_egreso` varchar(500) DEFAULT NULL,
  `examen_complementario` varchar(5000) DEFAULT NULL,
  `tratamiento_quirurgico` text,
  `tratamiento_medico` text,
  `complicaciones` varchar(250) DEFAULT NULL,
  `pronostico_vital` varchar(250) DEFAULT NULL,
  `pronostico_funcional` varchar(250) DEFAULT NULL,
  `control_tratamiento_a_seguir` text,
  `recomendaciones` text,
  `encargado_idencargado` int(11) NOT NULL,
  `admision_idadmision` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `examen`
--

CREATE TABLE `examen` (
  `idexamen` int(11) NOT NULL,
  `detalle` text,
  `antecedentes_importantes` text,
  `examen_fisico_de_especialidad` text,
  `analisis_de_especialidad` text,
  `diagnostico_de_especialidad` text,
  `admision_idadmision` int(11) NOT NULL,
  `encargado_idencargado` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `familia_responsable`
--

CREATE TABLE `familia_responsable` (
  `idfamilia_responsable` int(11) NOT NULL,
  `parentesco` varchar(150) DEFAULT NULL,
  `admision_idadmision` int(11) NOT NULL,
  `persona_idpersona` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `institucion`
--

CREATE TABLE `institucion` (
  `idinstitucion` int(11) NOT NULL,
  `detalle` varchar(250) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Volcado de datos para la tabla `institucion`
--

INSERT INTO `institucion` (`idinstitucion`, `detalle`) VALUES
(1, 'SIN INSTITUCIÓN');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `interrogatorio`
--

CREATE TABLE `interrogatorio` (
  `idinterrogatorio` int(11) NOT NULL,
  `fecha_interrogatorio` date DEFAULT NULL,
  `diagnostico_de_ingreso` text,
  `examen_fisico_general` text,
  `peso` varchar(45) DEFAULT NULL,
  `estatura` varchar(45) DEFAULT NULL,
  `temperatura_axial` varchar(45) DEFAULT NULL,
  `temperatura_rectal` varchar(45) DEFAULT NULL,
  `pulso` varchar(45) DEFAULT NULL,
  `presion_arterial` varchar(45) DEFAULT NULL,
  `frecuencia_respiratoria` varchar(45) DEFAULT NULL,
  `admision_idadmision` int(11) NOT NULL,
  `encargado_idencargado` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `intervencionistas`
--

CREATE TABLE `intervencionistas` (
  `idintervencionistas` int(11) NOT NULL,
  `detalle` varchar(600) DEFAULT NULL,
  `encargado_idencargado` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `kardex_de_enfermeria`
--

CREATE TABLE `kardex_de_enfermeria` (
  `idkardex_de_enfermeria` int(11) NOT NULL,
  `numero` varchar(45) DEFAULT NULL,
  `medicamento` varchar(1500) DEFAULT NULL,
  `dosis` varchar(45) DEFAULT NULL,
  `frecuencia` varchar(250) DEFAULT NULL,
  `hora` datetime DEFAULT NULL,
  `via` varchar(150) DEFAULT NULL,
  `fecha_dc` date DEFAULT NULL,
  `orden_medica_idorden_medica` int(11) NOT NULL,
  `encargado_idencargado` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `lote`
--

CREATE TABLE `lote` (
  `idlote` int(11) NOT NULL,
  `detalle` varchar(45) DEFAULT NULL,
  `fecha_ingreso` date DEFAULT NULL,
  `fecha_vencimiento` date DEFAULT NULL,
  `cantidad_ingreso` int(11) DEFAULT NULL,
  `estado` varchar(45) DEFAULT NULL,
  `fecha_eliminacion` date DEFAULT NULL,
  `cantidad_eliminada` int(11) DEFAULT NULL,
  `medicamento_idmedicamento` int(11) NOT NULL,
  `tipo_idtipo` int(11) NOT NULL,
  `marca_idmarca` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `marca`
--

CREATE TABLE `marca` (
  `idmarca` int(11) NOT NULL,
  `descripcion` varchar(500) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `medicamento`
--

CREATE TABLE `medicamento` (
  `idmedicamento` int(11) NOT NULL,
  `nombre` varchar(150) DEFAULT NULL,
  `detalle` varchar(500) DEFAULT NULL,
  `cantidad_existente` int(11) DEFAULT NULL,
  `precio` float DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `notas_enfermeria`
--

CREATE TABLE `notas_enfermeria` (
  `idnotas_enfermeria` int(11) NOT NULL,
  `fecha` date DEFAULT NULL,
  `hora` datetime DEFAULT NULL,
  `medicamento_tratamiento` text,
  `observasiones` text,
  `orden_medica_idorden_medica` int(11) NOT NULL,
  `encargado_idencargado` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `orden`
--

CREATE TABLE `orden` (
  `idorden` int(11) NOT NULL,
  `numero` int(11) DEFAULT NULL,
  `detalle` text,
  `orden_medica_idorden_medica` int(11) NOT NULL,
  `medicamento_idmedicamento` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `orden_medica`
--

CREATE TABLE `orden_medica` (
  `idorden_medica` int(11) NOT NULL,
  `fecha_orden` date DEFAULT NULL,
  `hora_horden` datetime DEFAULT NULL,
  `evolucion` text,
  `examen_idexamen` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pabellom`
--

CREATE TABLE `pabellom` (
  `idpabellom` int(11) NOT NULL,
  `descripcion` varchar(45) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `persona`
--

CREATE TABLE `persona` (
  `idpersona` int(11) NOT NULL,
  `documento` varchar(45) DEFAULT NULL,
  `ci` varchar(45) DEFAULT NULL,
  `region` varchar(45) DEFAULT NULL,
  `nombre` varchar(200) DEFAULT NULL,
  `apellido` varchar(200) DEFAULT NULL,
  `fecha_nacimiento` date DEFAULT NULL,
  `edad` int(11) DEFAULT NULL,
  `sexo` varchar(45) DEFAULT NULL,
  `nacionalidad` varchar(45) DEFAULT NULL,
  `estado_civil` varchar(45) DEFAULT NULL,
  `prefesion_ocupasion` varchar(250) DEFAULT NULL,
  `direcion` varchar(1500) DEFAULT NULL,
  `celular` varchar(45) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Volcado de datos para la tabla `persona`
--

INSERT INTO `persona` (`idpersona`, `documento`, `ci`, `region`, `nombre`, `apellido`, `fecha_nacimiento`, `edad`, `sexo`, `nacionalidad`, `estado_civil`, `prefesion_ocupasion`, `direcion`, `celular`) VALUES
(1, 'ADMIN001', '12345678', 'OR', 'Admin', 'Sistema', '1990-01-01', 34, 'M', 'Boliviana', 'SOLTERO', 'Administrador de Sistemas', 'Oficina Central - Av. 6 de Agosto', '70000000'),
(2, 'DOC001', '11111111', 'OR', 'Dr. Roberto', 'Sánchez Vargas', '1970-01-15', 54, 'M', 'Boliviana', 'CASADO', 'Médico Cirujano', 'Av. Heroínas #100', '75111111'),
(3, 'DOC002', '22222222', 'OR', 'Dra. Laura', 'Mendoza Castro', '1980-07-20', 44, 'F', 'Boliviana', 'CASADA', 'Médico Internista', 'Calle Ayacucho #200', '75222222'),
(4, 'DOC003', '33333333', 'OR', 'Dr. Carlos', 'Pérez Rojas', '1975-03-10', 49, 'M', 'Boliviana', 'CASADO', 'Médico Pediatra', 'Av. América #150', '75333333'),
(5, 'ENF001', '44444444', 'OR', 'Lic. Carmen', 'Flores Ríos', '1985-03-10', 39, 'F', 'Boliviana', 'SOLTERA', 'Enfermera Jefe', 'Av. América #300', '75444444'),
(6, 'ENF002', '55555555', 'OR', 'Lic. José', 'Torrez Luna', '1990-09-05', 34, 'M', 'Boliviana', 'SOLTERO', 'Enfermero', 'Calle Junín #400', '75555555'),
(7, 'ENF003', '66666666', 'OR', 'Lic. María', 'López García', '1988-06-15', 36, 'F', 'Boliviana', 'CASADA', 'Enfermera', 'Calle Bolívar #250', '75666666'),
(8, 'FARM01', '77777777', 'OR', 'Q.F. Patricia', 'Vega Rojas', '1988-12-12', 36, 'F', 'Boliviana', 'CASADA', 'Química Farmacéutica', 'Av. Ballivián #500', '75777777'),
(9, 'FARM02', '88888888', 'OR', 'Q.F. Miguel', 'Gutiérrez Soto', '1992-04-20', 32, 'M', 'Boliviana', 'SOLTERO', 'Químico Farmacéutico', 'Calle Sucre #350', '75888888'),
(10, 'ADM001', '99999999', 'OR', 'Lic. Miguel', 'Choque Apaza', '1982-04-18', 42, 'M', 'Boliviana', 'CASADO', 'Administrador', 'Calle Potosí #600', '75999999'),
(11, 'ADM002', '10101010', 'OR', 'Lic. Ana', 'Mamani Quispe', '1987-08-25', 37, 'F', 'Boliviana', 'SOLTERA', 'Administradora', 'Av. Cívica #450', '76101010'),
(12, 'CAJA01', '20202020', 'OR', 'Tec. Pedro', 'Rodríguez Silva', '1995-11-30', 29, 'M', 'Boliviana', 'SOLTERO', 'Cajero', 'Calle Junín #550', '76202020'),
(13, 'CAJA02', '30303030', 'OR', 'Tec. Sofía', 'Vargas Luna', '1993-02-14', 31, 'F', 'Boliviana', 'CASADA', 'Cajera', 'Av. Ballivián #650', '76303030');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `plan_cuenta`
--

CREATE TABLE `plan_cuenta` (
  `idplan_cuenta` int(11) NOT NULL,
  `codigo` varchar(45) DEFAULT NULL,
  `detalle` varchar(250) DEFAULT NULL,
  `tipo_cuenta_idtipo_cuenta` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `quirofano`
--

CREATE TABLE `quirofano` (
  `idquirofano` int(11) NOT NULL,
  `detalle` varchar(250) DEFAULT NULL,
  `estado` varchar(45) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sala`
--

CREATE TABLE `sala` (
  `idsala` int(11) NOT NULL,
  `detalle` varchar(45) DEFAULT NULL,
  `pabellom_idpabellom` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `solicitud_quirofano`
--

CREATE TABLE `solicitud_quirofano` (
  `idsolicitud_quirofano` int(11) NOT NULL,
  `detalle` varchar(250) DEFAULT NULL,
  `motivo` text,
  `estado` varchar(45) DEFAULT NULL,
  `quirofano_idquirofano` int(11) NOT NULL,
  `descripcion_operacion_iddescripcion_operacion` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `tipo`
--

CREATE TABLE `tipo` (
  `idtipo` int(11) NOT NULL,
  `detalle` varchar(500) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `tipo_admision`
--

CREATE TABLE `tipo_admision` (
  `idtipo_admision` int(11) NOT NULL,
  `detalle` varchar(150) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `tipo_cuenta`
--

CREATE TABLE `tipo_cuenta` (
  `idtipo_cuenta` int(11) NOT NULL,
  `descripcion` varchar(250) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `transaccion`
--

CREATE TABLE `transaccion` (
  `idtransaccion` int(11) NOT NULL,
  `numero_recibo` varchar(150) DEFAULT NULL,
  `fecha_registro` datetime DEFAULT NULL,
  `fecha` date DEFAULT NULL,
  `monto` float DEFAULT NULL,
  `detalle` varchar(500) DEFAULT NULL,
  `tipo` varchar(45) DEFAULT NULL,
  `plan_cuenta_idplan_cuenta` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `venta`
--

CREATE TABLE `venta` (
  `idventa` int(11) NOT NULL,
  `detalle` varchar(500) DEFAULT NULL,
  `fecha_hora` datetime DEFAULT NULL,
  `importe_total` float DEFAULT NULL,
  `efectivo_entregado` float DEFAULT NULL,
  `persona_idpersona` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `admision`
--
ALTER TABLE `admision`
  ADD PRIMARY KEY (`idadmision`),
  ADD KEY `fk_admision_persona_idx` (`persona_idpersona`),
  ADD KEY `fk_admision_institucion1_idx` (`institucion_idinstitucion`);

--
-- Indices de la tabla `asignacion_cama`
--
ALTER TABLE `asignacion_cama`
  ADD PRIMARY KEY (`idasignacion_cama`),
  ADD KEY `fk_asignacion_cama_cama1_idx` (`cama_idcama`),
  ADD KEY `fk_asignacion_cama_admision1_idx` (`admision_idadmision`);

--
-- Indices de la tabla `cama`
--
ALTER TABLE `cama`
  ADD PRIMARY KEY (`idcama`),
  ADD KEY `fk_cama_sala1_idx` (`sala_idsala`);

--
-- Indices de la tabla `cita_medica`
--
ALTER TABLE `cita_medica`
  ADD PRIMARY KEY (`idcita_medica`),
  ADD KEY `fk_cita_medica_empleado1_idx` (`empleado_idempleado`),
  ADD KEY `fk_cita_medica_persona1_idx` (`persona_idpersona`);

--
-- Indices de la tabla `consentimiento`
--
ALTER TABLE `consentimiento`
  ADD PRIMARY KEY (`idconsentimiento`),
  ADD KEY `fk_consentimiento_encargado1_idx` (`encargado_idencargado`),
  ADD KEY `fk_consentimiento_descripcion_operacion1_idx` (`descripcion_operacion_iddescripcion_operacion`);

--
-- Indices de la tabla `descripcion_operacion`
--
ALTER TABLE `descripcion_operacion`
  ADD PRIMARY KEY (`iddescripcion_operacion`),
  ADD KEY `fk_descripcion_operacion_admision1_idx` (`admision_idadmision`),
  ADD KEY `fk_descripcion_operacion_intervencionistas1_idx` (`intervencionistas_idintervencionistas`);

--
-- Indices de la tabla `detalle_pagos`
--
ALTER TABLE `detalle_pagos`
  ADD PRIMARY KEY (`iddetalle_pagos`),
  ADD KEY `fk_detalle_pagos_transaccion1_idx` (`transaccion_idtransaccion`),
  ADD KEY `fk_detalle_pagos_admision1_idx` (`admision_idadmision`);

--
-- Indices de la tabla `empleado`
--
ALTER TABLE `empleado`
  ADD PRIMARY KEY (`idempleado`),
  ADD KEY `fk_empleado_persona1_idx` (`persona_idpersona`);

--
-- Indices de la tabla `encargado`
--
ALTER TABLE `encargado`
  ADD PRIMARY KEY (`idencargado`),
  ADD KEY `fk_encargado_empleado1_idx` (`empleado_idempleado`),
  ADD KEY `fk_encargado_admision1_idx` (`admision_idadmision`);

--
-- Indices de la tabla `entrega`
--
ALTER TABLE `entrega`
  ADD PRIMARY KEY (`identrega`),
  ADD KEY `fk_entrega_venta1_idx` (`venta_idventa`),
  ADD KEY `fk_entrega_medicamento1_idx` (`medicamento_idmedicamento`);

--
-- Indices de la tabla `epicrisis`
--
ALTER TABLE `epicrisis`
  ADD PRIMARY KEY (`idepicrisis`),
  ADD KEY `fk_epicrisis_encargado1_idx` (`encargado_idencargado`),
  ADD KEY `fk_epicrisis_admision1_idx` (`admision_idadmision`);

--
-- Indices de la tabla `examen`
--
ALTER TABLE `examen`
  ADD PRIMARY KEY (`idexamen`),
  ADD KEY `fk_examen_admision1_idx` (`admision_idadmision`),
  ADD KEY `fk_examen_encargado1_idx` (`encargado_idencargado`);

--
-- Indices de la tabla `familia_responsable`
--
ALTER TABLE `familia_responsable`
  ADD PRIMARY KEY (`idfamilia_responsable`),
  ADD KEY `fk_familia_responsable_admision1_idx` (`admision_idadmision`),
  ADD KEY `fk_familia_responsable_persona1_idx` (`persona_idpersona`);

--
-- Indices de la tabla `institucion`
--
ALTER TABLE `institucion`
  ADD PRIMARY KEY (`idinstitucion`);

--
-- Indices de la tabla `interrogatorio`
--
ALTER TABLE `interrogatorio`
  ADD PRIMARY KEY (`idinterrogatorio`),
  ADD KEY `fk_interrogatorio_admision1_idx` (`admision_idadmision`),
  ADD KEY `fk_interrogatorio_encargado1_idx` (`encargado_idencargado`);

--
-- Indices de la tabla `intervencionistas`
--
ALTER TABLE `intervencionistas`
  ADD PRIMARY KEY (`idintervencionistas`),
  ADD KEY `fk_intervencionistas_encargado1_idx` (`encargado_idencargado`);

--
-- Indices de la tabla `kardex_de_enfermeria`
--
ALTER TABLE `kardex_de_enfermeria`
  ADD PRIMARY KEY (`idkardex_de_enfermeria`),
  ADD KEY `fk_kardex_de_enfermeria_orden_medica1_idx` (`orden_medica_idorden_medica`),
  ADD KEY `fk_kardex_de_enfermeria_encargado1_idx` (`encargado_idencargado`);

--
-- Indices de la tabla `lote`
--
ALTER TABLE `lote`
  ADD PRIMARY KEY (`idlote`),
  ADD KEY `fk_lote_medicamento1_idx` (`medicamento_idmedicamento`),
  ADD KEY `fk_lote_tipo1_idx` (`tipo_idtipo`),
  ADD KEY `fk_lote_marca1_idx` (`marca_idmarca`);

--
-- Indices de la tabla `marca`
--
ALTER TABLE `marca`
  ADD PRIMARY KEY (`idmarca`);

--
-- Indices de la tabla `medicamento`
--
ALTER TABLE `medicamento`
  ADD PRIMARY KEY (`idmedicamento`);

--
-- Indices de la tabla `notas_enfermeria`
--
ALTER TABLE `notas_enfermeria`
  ADD PRIMARY KEY (`idnotas_enfermeria`),
  ADD KEY `fk_notas_enfermeria_orden_medica1_idx` (`orden_medica_idorden_medica`),
  ADD KEY `fk_notas_enfermeria_encargado1_idx` (`encargado_idencargado`);

--
-- Indices de la tabla `orden`
--
ALTER TABLE `orden`
  ADD PRIMARY KEY (`idorden`),
  ADD KEY `fk_orden_orden_medica1_idx` (`orden_medica_idorden_medica`),
  ADD KEY `fk_orden_medicamento1_idx` (`medicamento_idmedicamento`);

--
-- Indices de la tabla `orden_medica`
--
ALTER TABLE `orden_medica`
  ADD PRIMARY KEY (`idorden_medica`),
  ADD KEY `fk_orden_medica_examen1_idx` (`examen_idexamen`);

--
-- Indices de la tabla `pabellom`
--
ALTER TABLE `pabellom`
  ADD PRIMARY KEY (`idpabellom`);

--
-- Indices de la tabla `persona`
--
ALTER TABLE `persona`
  ADD PRIMARY KEY (`idpersona`);

--
-- Indices de la tabla `plan_cuenta`
--
ALTER TABLE `plan_cuenta`
  ADD PRIMARY KEY (`idplan_cuenta`),
  ADD KEY `fk_plan_cuenta_tipo_cuenta1_idx` (`tipo_cuenta_idtipo_cuenta`);

--
-- Indices de la tabla `quirofano`
--
ALTER TABLE `quirofano`
  ADD PRIMARY KEY (`idquirofano`);

--
-- Indices de la tabla `sala`
--
ALTER TABLE `sala`
  ADD PRIMARY KEY (`idsala`),
  ADD KEY `fk_sala_pabellom1_idx` (`pabellom_idpabellom`);

--
-- Indices de la tabla `solicitud_quirofano`
--
ALTER TABLE `solicitud_quirofano`
  ADD PRIMARY KEY (`idsolicitud_quirofano`),
  ADD KEY `fk_solicitud_quirofano_quirofano1_idx` (`quirofano_idquirofano`),
  ADD KEY `fk_solicitud_quirofano_descripcion_operacion1_idx` (`descripcion_operacion_iddescripcion_operacion`);

--
-- Indices de la tabla `tipo`
--
ALTER TABLE `tipo`
  ADD PRIMARY KEY (`idtipo`);

--
-- Indices de la tabla `tipo_admision`
--
ALTER TABLE `tipo_admision`
  ADD PRIMARY KEY (`idtipo_admision`);

--
-- Indices de la tabla `tipo_cuenta`
--
ALTER TABLE `tipo_cuenta`
  ADD PRIMARY KEY (`idtipo_cuenta`);

--
-- Indices de la tabla `transaccion`
--
ALTER TABLE `transaccion`
  ADD PRIMARY KEY (`idtransaccion`),
  ADD KEY `fk_transaccion_plan_cuenta1_idx` (`plan_cuenta_idplan_cuenta`);

--
-- Indices de la tabla `venta`
--
ALTER TABLE `venta`
  ADD PRIMARY KEY (`idventa`),
  ADD KEY `fk_venta_persona1_idx` (`persona_idpersona`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `admision`
--
ALTER TABLE `admision`
  MODIFY `idadmision` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de la tabla `asignacion_cama`
--
ALTER TABLE `asignacion_cama`
  MODIFY `idasignacion_cama` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `cama`
--
ALTER TABLE `cama`
  MODIFY `idcama` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `cita_medica`
--
ALTER TABLE `cita_medica`
  MODIFY `idcita_medica` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `consentimiento`
--
ALTER TABLE `consentimiento`
  MODIFY `idconsentimiento` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `descripcion_operacion`
--
ALTER TABLE `descripcion_operacion`
  MODIFY `iddescripcion_operacion` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `detalle_pagos`
--
ALTER TABLE `detalle_pagos`
  MODIFY `iddetalle_pagos` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `empleado`
--
ALTER TABLE `empleado`
  MODIFY `idempleado` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT de la tabla `encargado`
--
ALTER TABLE `encargado`
  MODIFY `idencargado` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `entrega`
--
ALTER TABLE `entrega`
  MODIFY `identrega` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `epicrisis`
--
ALTER TABLE `epicrisis`
  MODIFY `idepicrisis` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `examen`
--
ALTER TABLE `examen`
  MODIFY `idexamen` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `familia_responsable`
--
ALTER TABLE `familia_responsable`
  MODIFY `idfamilia_responsable` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `institucion`
--
ALTER TABLE `institucion`
  MODIFY `idinstitucion` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `interrogatorio`
--
ALTER TABLE `interrogatorio`
  MODIFY `idinterrogatorio` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `intervencionistas`
--
ALTER TABLE `intervencionistas`
  MODIFY `idintervencionistas` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `kardex_de_enfermeria`
--
ALTER TABLE `kardex_de_enfermeria`
  MODIFY `idkardex_de_enfermeria` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `lote`
--
ALTER TABLE `lote`
  MODIFY `idlote` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `marca`
--
ALTER TABLE `marca`
  MODIFY `idmarca` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `medicamento`
--
ALTER TABLE `medicamento`
  MODIFY `idmedicamento` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `notas_enfermeria`
--
ALTER TABLE `notas_enfermeria`
  MODIFY `idnotas_enfermeria` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `orden`
--
ALTER TABLE `orden`
  MODIFY `idorden` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `orden_medica`
--
ALTER TABLE `orden_medica`
  MODIFY `idorden_medica` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `pabellom`
--
ALTER TABLE `pabellom`
  MODIFY `idpabellom` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `persona`
--
ALTER TABLE `persona`
  MODIFY `idpersona` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT de la tabla `plan_cuenta`
--
ALTER TABLE `plan_cuenta`
  MODIFY `idplan_cuenta` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `quirofano`
--
ALTER TABLE `quirofano`
  MODIFY `idquirofano` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `sala`
--
ALTER TABLE `sala`
  MODIFY `idsala` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `solicitud_quirofano`
--
ALTER TABLE `solicitud_quirofano`
  MODIFY `idsolicitud_quirofano` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `tipo`
--
ALTER TABLE `tipo`
  MODIFY `idtipo` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `tipo_admision`
--
ALTER TABLE `tipo_admision`
  MODIFY `idtipo_admision` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `tipo_cuenta`
--
ALTER TABLE `tipo_cuenta`
  MODIFY `idtipo_cuenta` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `transaccion`
--
ALTER TABLE `transaccion`
  MODIFY `idtransaccion` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `venta`
--
ALTER TABLE `venta`
  MODIFY `idventa` int(11) NOT NULL AUTO_INCREMENT;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `admision`
--
ALTER TABLE `admision`
  ADD CONSTRAINT `fk_admision_institucion1` FOREIGN KEY (`institucion_idinstitucion`) REFERENCES `institucion` (`idinstitucion`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_admision_persona` FOREIGN KEY (`persona_idpersona`) REFERENCES `persona` (`idpersona`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `asignacion_cama`
--
ALTER TABLE `asignacion_cama`
  ADD CONSTRAINT `fk_asignacion_cama_admision1` FOREIGN KEY (`admision_idadmision`) REFERENCES `admision` (`idadmision`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_asignacion_cama_cama1` FOREIGN KEY (`cama_idcama`) REFERENCES `cama` (`idcama`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `cama`
--
ALTER TABLE `cama`
  ADD CONSTRAINT `fk_cama_sala1` FOREIGN KEY (`sala_idsala`) REFERENCES `sala` (`idsala`);

--
-- Filtros para la tabla `cita_medica`
--
ALTER TABLE `cita_medica`
  ADD CONSTRAINT `fk_cita_medica_empleado1` FOREIGN KEY (`empleado_idempleado`) REFERENCES `empleado` (`idempleado`),
  ADD CONSTRAINT `fk_cita_medica_persona1` FOREIGN KEY (`persona_idpersona`) REFERENCES `persona` (`idpersona`);

--
-- Filtros para la tabla `consentimiento`
--
ALTER TABLE `consentimiento`
  ADD CONSTRAINT `fk_consentimiento_descripcion_operacion1` FOREIGN KEY (`descripcion_operacion_iddescripcion_operacion`) REFERENCES `descripcion_operacion` (`iddescripcion_operacion`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_consentimiento_encargado1` FOREIGN KEY (`encargado_idencargado`) REFERENCES `encargado` (`idencargado`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `descripcion_operacion`
--
ALTER TABLE `descripcion_operacion`
  ADD CONSTRAINT `fk_descripcion_operacion_admision1` FOREIGN KEY (`admision_idadmision`) REFERENCES `admision` (`idadmision`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_descripcion_operacion_intervencionistas1` FOREIGN KEY (`intervencionistas_idintervencionistas`) REFERENCES `intervencionistas` (`idintervencionistas`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `detalle_pagos`
--
ALTER TABLE `detalle_pagos`
  ADD CONSTRAINT `fk_detalle_pagos_admision1` FOREIGN KEY (`admision_idadmision`) REFERENCES `admision` (`idadmision`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_detalle_pagos_transaccion1` FOREIGN KEY (`transaccion_idtransaccion`) REFERENCES `transaccion` (`idtransaccion`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `empleado`
--
ALTER TABLE `empleado`
  ADD CONSTRAINT `fk_empleado_persona1` FOREIGN KEY (`persona_idpersona`) REFERENCES `persona` (`idpersona`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `encargado`
--
ALTER TABLE `encargado`
  ADD CONSTRAINT `fk_encargado_admision1` FOREIGN KEY (`admision_idadmision`) REFERENCES `admision` (`idadmision`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_encargado_empleado1` FOREIGN KEY (`empleado_idempleado`) REFERENCES `empleado` (`idempleado`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `entrega`
--
ALTER TABLE `entrega`
  ADD CONSTRAINT `fk_entrega_medicamento1` FOREIGN KEY (`medicamento_idmedicamento`) REFERENCES `medicamento` (`idmedicamento`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_entrega_venta1` FOREIGN KEY (`venta_idventa`) REFERENCES `venta` (`idventa`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `epicrisis`
--
ALTER TABLE `epicrisis`
  ADD CONSTRAINT `fk_epicrisis_admision1` FOREIGN KEY (`admision_idadmision`) REFERENCES `admision` (`idadmision`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_epicrisis_encargado1` FOREIGN KEY (`encargado_idencargado`) REFERENCES `encargado` (`idencargado`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `examen`
--
ALTER TABLE `examen`
  ADD CONSTRAINT `fk_examen_admision1` FOREIGN KEY (`admision_idadmision`) REFERENCES `admision` (`idadmision`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_examen_encargado1` FOREIGN KEY (`encargado_idencargado`) REFERENCES `encargado` (`idencargado`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `familia_responsable`
--
ALTER TABLE `familia_responsable`
  ADD CONSTRAINT `fk_familia_responsable_admision1` FOREIGN KEY (`admision_idadmision`) REFERENCES `admision` (`idadmision`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_familia_responsable_persona1` FOREIGN KEY (`persona_idpersona`) REFERENCES `persona` (`idpersona`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `interrogatorio`
--
ALTER TABLE `interrogatorio`
  ADD CONSTRAINT `fk_interrogatorio_admision1` FOREIGN KEY (`admision_idadmision`) REFERENCES `admision` (`idadmision`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_interrogatorio_encargado1` FOREIGN KEY (`encargado_idencargado`) REFERENCES `encargado` (`idencargado`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `intervencionistas`
--
ALTER TABLE `intervencionistas`
  ADD CONSTRAINT `fk_intervencionistas_encargado1` FOREIGN KEY (`encargado_idencargado`) REFERENCES `encargado` (`idencargado`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `kardex_de_enfermeria`
--
ALTER TABLE `kardex_de_enfermeria`
  ADD CONSTRAINT `fk_kardex_de_enfermeria_encargado1` FOREIGN KEY (`encargado_idencargado`) REFERENCES `encargado` (`idencargado`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_kardex_de_enfermeria_orden_medica1` FOREIGN KEY (`orden_medica_idorden_medica`) REFERENCES `orden_medica` (`idorden_medica`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `lote`
--
ALTER TABLE `lote`
  ADD CONSTRAINT `fk_lote_marca1` FOREIGN KEY (`marca_idmarca`) REFERENCES `marca` (`idmarca`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_lote_medicamento1` FOREIGN KEY (`medicamento_idmedicamento`) REFERENCES `medicamento` (`idmedicamento`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_lote_tipo1` FOREIGN KEY (`tipo_idtipo`) REFERENCES `tipo` (`idtipo`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `notas_enfermeria`
--
ALTER TABLE `notas_enfermeria`
  ADD CONSTRAINT `fk_notas_enfermeria_encargado1` FOREIGN KEY (`encargado_idencargado`) REFERENCES `encargado` (`idencargado`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_notas_enfermeria_orden_medica1` FOREIGN KEY (`orden_medica_idorden_medica`) REFERENCES `orden_medica` (`idorden_medica`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `orden`
--
ALTER TABLE `orden`
  ADD CONSTRAINT `fk_orden_medicamento1` FOREIGN KEY (`medicamento_idmedicamento`) REFERENCES `medicamento` (`idmedicamento`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_orden_orden_medica1` FOREIGN KEY (`orden_medica_idorden_medica`) REFERENCES `orden_medica` (`idorden_medica`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `orden_medica`
--
ALTER TABLE `orden_medica`
  ADD CONSTRAINT `fk_orden_medica_examen1` FOREIGN KEY (`examen_idexamen`) REFERENCES `examen` (`idexamen`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `plan_cuenta`
--
ALTER TABLE `plan_cuenta`
  ADD CONSTRAINT `fk_plan_cuenta_tipo_cuenta1` FOREIGN KEY (`tipo_cuenta_idtipo_cuenta`) REFERENCES `tipo_cuenta` (`idtipo_cuenta`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `sala`
--
ALTER TABLE `sala`
  ADD CONSTRAINT `fk_sala_pabellom1` FOREIGN KEY (`pabellom_idpabellom`) REFERENCES `pabellom` (`idpabellom`);

--
-- Filtros para la tabla `solicitud_quirofano`
--
ALTER TABLE `solicitud_quirofano`
  ADD CONSTRAINT `fk_solicitud_quirofano_descripcion_operacion1` FOREIGN KEY (`descripcion_operacion_iddescripcion_operacion`) REFERENCES `descripcion_operacion` (`iddescripcion_operacion`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_solicitud_quirofano_quirofano1` FOREIGN KEY (`quirofano_idquirofano`) REFERENCES `quirofano` (`idquirofano`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `transaccion`
--
ALTER TABLE `transaccion`
  ADD CONSTRAINT `fk_transaccion_plan_cuenta1` FOREIGN KEY (`plan_cuenta_idplan_cuenta`) REFERENCES `plan_cuenta` (`idplan_cuenta`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `venta`
--
ALTER TABLE `venta`
  ADD CONSTRAINT `fk_venta_persona1` FOREIGN KEY (`persona_idpersona`) REFERENCES `persona` (`idpersona`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
