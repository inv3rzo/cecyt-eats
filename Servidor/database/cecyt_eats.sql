-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 18-06-2026 a las 19:52:13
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
-- Base de datos: `cecyt_eats`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `detalle_pedidos`
--

CREATE TABLE `detalle_pedidos` (
  `id_detalle` int(11) NOT NULL,
  `id_pedido` int(11) NOT NULL,
  `id_producto` int(11) NOT NULL,
  `cantidad` int(11) NOT NULL,
  `precio_unitario` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `detalle_pedidos`
--

INSERT INTO `detalle_pedidos` (`id_detalle`, `id_pedido`, `id_producto`, `cantidad`, `precio_unitario`) VALUES
(1, 1, 1, 1, 35.00),
(2, 1, 6, 1, 22.00),
(3, 2, 3, 1, 40.00),
(4, 3, 4, 1, 25.00),
(5, 3, 8, 1, 18.00),
(6, 4, 2, 1, 45.00),
(7, 5, 1, 1, 35.00),
(8, 6, 2, 1, 45.00),
(9, 6, 6, 1, 22.00),
(10, 7, 5, 1, 20.00),
(11, 8, 7, 1, 15.00),
(12, 9, 3, 1, 40.00),
(13, 9, 5, 1, 20.00),
(14, 10, 9, 2, 15.00),
(15, 10, 7, 2, 15.00),
(16, 11, 2, 1, 45.00),
(17, 12, 2, 1, 45.00),
(18, 12, 3, 1, 40.00),
(19, 12, 4, 1, 25.00);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pedidos`
--

CREATE TABLE `pedidos` (
  `id_pedido` int(11) NOT NULL,
  `id_usuario` int(11) NOT NULL,
  `fecha_hora` datetime NOT NULL,
  `total` decimal(10,2) NOT NULL,
  `estado_pedido` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `pedidos`
--

INSERT INTO `pedidos` (`id_pedido`, `id_usuario`, `fecha_hora`, `total`, `estado_pedido`) VALUES
(1, 1, '2026-06-01 07:15:00', 57.00, 'Entregado'),
(2, 2, '2026-06-01 07:22:00', 40.00, 'Entregado'),
(3, 3, '2026-06-01 08:40:00', 43.00, 'Entregado'),
(4, 4, '2026-06-01 09:10:00', 45.00, 'Entregado'),
(5, 5, '2026-06-01 09:55:00', 35.00, 'Listo para entrega'),
(6, 6, '2026-06-01 10:02:00', 67.00, 'Preparando'),
(7, 7, '2026-06-01 10:15:00', 20.00, 'Pendiente'),
(8, 8, '2026-06-01 11:30:00', 15.00, 'Pendiente'),
(9, 9, '2026-06-01 11:45:00', 60.00, 'Pendiente'),
(10, 1, '2026-06-01 13:20:00', 40.00, 'Pendiente'),
(11, 15, '0000-00-00 00:00:00', 45.00, ''),
(12, 15, '0000-00-00 00:00:00', 110.00, '');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `productos`
--

CREATE TABLE `productos` (
  `id_producto` int(11) NOT NULL,
  `nombre_producto` varchar(100) NOT NULL,
  `descripcion` text DEFAULT NULL,
  `precio` decimal(10,2) NOT NULL,
  `stock` int(11) NOT NULL,
  `estado_disponible` tinyint(1) NOT NULL DEFAULT 1,
  `imagen` varchar(255) DEFAULT 'https://images.unsplash.com/photo-1546069901-ba9599a7e63c?w=500'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `productos`
--

INSERT INTO `productos` (`id_producto`, `nombre_producto`, `descripcion`, `precio`, `stock`, `estado_disponible`, `imagen`) VALUES
(1, 'Chilaquiles Verdes sencillos', 'Totopos con salsa verde, crema, queso y cebolla', 35.00, 50, 0, '\'/imagenes/chilaquiles.jpeg\''),
(2, 'Chilaquiles Verdes con Pollo', 'Totopos con salsa verde, pollo deshebrado, crema y queso', 45.00, 38, 1, 'https://images.unsplash.com/photo-1546069901-ba9599a7e63c?w=500'),
(3, 'Torta de Milanesa', 'Telera con milanesa de pollo, frijoles, quesillo y aguacate', 40.00, 29, 1, 'https://images.unsplash.com/photo-1546069901-ba9599a7e63c?w=500'),
(4, 'Molletes Sencillos (2 pzas)', 'Pan bolillo con frijoles y queso manchego derretido', 25.00, 34, 1, 'https://images.unsplash.com/photo-1546069901-ba9599a7e63c?w=500'),
(5, 'Sincronizada de Jamón', 'Tortilla de harina con jamón y queso amarillo/manchego', 20.00, 60, 1, 'https://images.unsplash.com/photo-1546069901-ba9599a7e63c?w=500'),
(6, 'Licuado de Plátano (400ml)', 'Licuado con leche entera, plátano y un toque de canela', 22.00, 25, 1, 'https://images.unsplash.com/photo-1546069901-ba9599a7e63c?w=500'),
(7, 'Café Americano (300ml)', 'Café de grano caliente', 15.00, 100, 1, 'https://images.unsplash.com/photo-1546069901-ba9599a7e63c?w=500'),
(8, 'Agua de Jamaica (500ml)', 'Agua fresca natural embotellada en el plantel', 18.00, 45, 1, 'https://images.unsplash.com/photo-1546069901-ba9599a7e63c?w=500'),
(9, 'Papas Preparadas', 'Bolsa de papas fritas con salsa, limón y sal', 15.00, 80, 1, 'https://images.unsplash.com/photo-1546069901-ba9599a7e63c?w=500'),
(10, 'Ensalada de Pollo', 'Lechuga, jitomate, pechuga de pollo a la plancha y aderezo', 48.00, 15, 1, 'https://images.unsplash.com/photo-1546069901-ba9599a7e63c?w=500'),
(11, 'Cuernito de Pavo', 'Pan cuernito con jamón de pavo, queso y jitomate', 30.00, 0, 0, 'https://images.unsplash.com/photo-1546069901-ba9599a7e63c?w=500'),
(12, 'Torta de Jamón', 'Con jitomate, lechuga y crema.', 25.00, 10, 1, ''),
(13, 'Quesadilla de Queso', 'Tortilla de maíz, queso Oaxaca.', 18.00, 0, 0, ''),
(14, 'Arroz con Leche', 'Postre tradicional con canela.', 12.00, 5, 1, ''),
(15, 'Agua de Jamaica', 'Bebida natural, sin azúcar.', 10.00, 20, 1, ''),
(16, 'Tacos de Guisado', '3 tacos con salsa verde.', 35.00, 8, 1, ''),
(17, 'Ensalada César', 'Lechuga, crutones y aderezo.', 28.00, 3, 1, '');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuarios`
--

CREATE TABLE `usuarios` (
  `id_usuario` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `correo` varchar(100) NOT NULL,
  `contrasena` varchar(255) NOT NULL,
  `rol` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `usuarios`
--

INSERT INTO `usuarios` (`id_usuario`, `nombre`, `correo`, `contrasena`, `rol`) VALUES
(1, 'Carlos Mendoza', 'carlos.mendoza@epomex.edu.mx', 'hash_pass_123', 'alumno'),
(2, 'Ana Karen Gómez', 'ana.gomez@epomex.edu.mx', 'hash_pass_456', 'alumno'),
(3, 'Juan Pablo Hernández', 'juan.hernandez@epomex.edu.mx', 'hash_pass_789', 'alumno'),
(4, 'María del Carmen Ruiz', 'maria.ruiz@epomex.edu.mx', 'hash_pass_abc', 'alumno'),
(5, 'Luis Ángel Martínez', 'luis.martinez@epomex.edu.mx', 'hash_pass_def', 'alumno'),
(6, 'Sofía Valeria Torres', 'sofia.torres@epomex.edu.mx', 'hash_pass_ghi', 'alumno'),
(7, 'Diego Armando López', 'diego.lopez@epomex.edu.mx', 'hash_pass_jkl', 'alumno'),
(8, 'Laura Elena Ramírez', 'laura.ramirez@epomex.edu.mx', 'hash_pass_mno', 'alumno'),
(9, 'Jorge Alberto Reyes', 'jorge.reyes@epomex.edu.mx', 'hash_pass_pqr', 'alumno'),
(10, 'Guadalupe Gutiérrez', 'cooperativa.199@epomex.edu.mx', 'admin_secure_2026', 'administrador'),
(11, 'Ramiro Buena', 'ramiro.buena@epomex.edu.mx', 'admin_secure_2027', 'administrador'),
(12, 'jose luis', 'jose@gmail.com', '123345', 'alumno'),
(13, 'luis', 'luis@gamil.com', '$2b$10$Fy0RBWXi/yw3ex5yxycHGOIB9rIcYG7MHCBFCalslElhxK/42zzXa', 'administrador'),
(14, 'salgado', 'salgado@gmail.com', '$2b$10$EA18S45szaPvWUFeARcoduD0TMikI./AYe7EhuZlXUGo0ns6WGcy2', 'administrador'),
(15, 'pepe', 'pepe@gmail.com', '$2b$10$.QSXPva7Ke4NsuZBxCZXeeQfZK6Cp6D188jz736OM6/MklYjG7OuS', 'alumno');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `detalle_pedidos`
--
ALTER TABLE `detalle_pedidos`
  ADD PRIMARY KEY (`id_detalle`),
  ADD KEY `id_pedido` (`id_pedido`),
  ADD KEY `id_producto` (`id_producto`);

--
-- Indices de la tabla `pedidos`
--
ALTER TABLE `pedidos`
  ADD PRIMARY KEY (`id_pedido`),
  ADD KEY `id_usuario` (`id_usuario`);

--
-- Indices de la tabla `productos`
--
ALTER TABLE `productos`
  ADD PRIMARY KEY (`id_producto`);

--
-- Indices de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`id_usuario`),
  ADD UNIQUE KEY `correo` (`correo`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `detalle_pedidos`
--
ALTER TABLE `detalle_pedidos`
  MODIFY `id_detalle` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT de la tabla `pedidos`
--
ALTER TABLE `pedidos`
  MODIFY `id_pedido` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT de la tabla `productos`
--
ALTER TABLE `productos`
  MODIFY `id_producto` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `id_usuario` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `detalle_pedidos`
--
ALTER TABLE `detalle_pedidos`
  ADD CONSTRAINT `detalle_pedidos_ibfk_1` FOREIGN KEY (`id_pedido`) REFERENCES `pedidos` (`id_pedido`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `detalle_pedidos_ibfk_2` FOREIGN KEY (`id_producto`) REFERENCES `productos` (`id_producto`) ON UPDATE CASCADE;

--
-- Filtros para la tabla `pedidos`
--
ALTER TABLE `pedidos`
  ADD CONSTRAINT `pedidos_ibfk_1` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id_usuario`) ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
