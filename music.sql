-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Tempo de geração: 27/10/2025 às 18:30
-- Versão do servidor: 10.4.32-MariaDB
-- Versão do PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Banco de dados: `music`
--

-- --------------------------------------------------------

--
-- Estrutura para tabela `cds`
--

CREATE TABLE `cds` (
  `Codigo` int(11) NOT NULL,
  `Nome_cd` varchar(50) NOT NULL,
  `DataCompra` date NOT NULL,
  `ValorPago` decimal(10,2) NOT NULL,
  `LocalCompra` varchar(50) NOT NULL,
  `Album` varchar(5) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `cds`
--

INSERT INTO `cds` (`Codigo`, `Nome_cd`, `DataCompra`, `ValorPago`, `LocalCompra`, `Album`) VALUES
(1, 'Roberto Carlos', '1990-01-27', 20.00, 'Feira de Domingo', 'não'),
(2, 'Legião Urbana', '1998-02-20', 20.00, 'Feira de Domingo', 'não'),
(3, 'Ivete Sangalo', '2010-03-22', 20.00, 'Feira de Domingo', 'não'),
(4, 'Anitta', '2015-04-29', 20.00, 'Feira de Domingo', 'não'),
(5, 'Chico Buarque', '2000-05-27', 20.00, 'Feira de Domingo', 'não');

-- --------------------------------------------------------

--
-- Estrutura para tabela `musics`
--

CREATE TABLE `musics` (
  `CodigoCD` int(11) NOT NULL,
  `Numero_musica` int(11) NOT NULL,
  `Nome_musica` varchar(50) NOT NULL,
  `Artista` varchar(50) NOT NULL,
  `Tempo` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `musics`
--

INSERT INTO `musics` (`CodigoCD`, `Numero_musica`, `Nome_musica`, `Artista`, `Tempo`) VALUES
(1, 1, 'Emoções', 'Roberto Carlos', '00:05:10'),
(1, 2, 'Detalhes', 'Roberto Carlos', '00:05:10'),
(1, 3, 'Cama e Mesa', 'Roberto Carlos', '00:05:10'),
(2, 1, 'Tempo Perdido', 'Legião Urbana', '00:05:10'),
(2, 2, 'Pais e Filhos', 'Legião Urbana', '00:05:10'),
(2, 3, 'Que País É Este', 'Legião Urbana', '00:05:10'),
(3, 1, 'Festa', 'Ivete Sangalo', '00:05:10'),
(3, 2, 'Sorte Grande', 'Ivete Sangalo', '00:05:10'),
(3, 3, 'Se Eu Não Te Amasse', 'Ivete Sangalo', '00:05:10'),
(4, 1, 'Bang', 'Anitta', '00:05:10'),
(4, 2, 'Show das Poderosas', 'Anitta', '00:05:10'),
(4, 3, 'Meiga e Abusada', 'Anitta', '00:05:10'),
(5, 1, 'A Banda', 'Chico Buarque', '00:05:10'),
(5, 2, 'Construção', 'Chico Buarque', '00:05:10'),
(5, 3, 'Cálice', 'Chico Buarque', '00:05:10');

--
-- Índices para tabelas despejadas
--

--
-- Índices de tabela `cds`
--
ALTER TABLE `cds`
  ADD PRIMARY KEY (`Codigo`);

--
-- Índices de tabela `musics`
--
ALTER TABLE `musics`
  ADD KEY `CodigoCD` (`CodigoCD`);

--
-- Restrições para tabelas despejadas
--

--
-- Restrições para tabelas `musics`
--
ALTER TABLE `musics`
  ADD CONSTRAINT `musics_ibfk_1` FOREIGN KEY (`CodigoCD`) REFERENCES `cds` (`Codigo`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
