-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Tempo de geração: 30/08/2025 às 04:11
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
-- Banco de dados: `escola`
--

-- --------------------------------------------------------

--
-- Estrutura para tabela `alunos`
--

CREATE TABLE `alunos` (
  `Codaluno` int(5) NOT NULL,
  `Nome` varchar(50) NOT NULL,
  `Endereco` varchar(50) NOT NULL,
  `Telefone` int(20) NOT NULL,
  `Nascimento` date NOT NULL,
  `NomePai` varchar(50) NOT NULL,
  `NomeMae` varchar(50) NOT NULL,
  `NomeResponsavel` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `alunos`
--

INSERT INTO `alunos` (`Codaluno`, `Nome`, `Endereco`, `Telefone`, `Nascimento`, `NomePai`, `NomeMae`, `NomeResponsavel`) VALUES
(3, 'Samuel Mariano', 'Rua Alto da Compadecia - 109', 22365970, '0000-00-00', 'José Mariano', 'Valeria Mariano', 'Valeria Mariano'),
(4, 'Jairo Machado', 'Rua Amaral Correia - 109', 21346958, '0000-00-00', 'João Felipe', 'Ana Fonseca', 'Ana Fonseca'),
(6, 'Flavia Morais', 'Rua Engenheiro Ferreira - 109', 20568903, '0000-00-00', 'Flavio Morais', 'Cintia Morais', 'Cintia Morais'),
(13659, 'Guilheme Morais', 'Rua Alcantara Machado - 109', 27896435, '0000-00-00', 'Aluisio Morais', 'Hosana Morais', 'Hosana Morais'),
(14789, 'Enzo Gabriel', 'Rua Firmino Cruz - 109', 27418738, '0000-00-00', 'Alcides Amaral', 'Josefa Cruz', 'Josefa Cruz'),
(40026, 'Maria Castelo', 'Rua Fernão Dias - 1220', 20649563, '0000-00-00', 'Pedro Castelo', 'Josefa Castelo', 'Josefa Castelo'),
(45796, 'Wellignton Farias', 'Rua Esperantina - 109', 24973596, '0000-00-00', 'Alex Farias', 'Valeria Farias', 'Valeria Farias'),
(46379, 'Mateus Chagas', 'Rua Barão do Maral - 109', 27418738, '0000-00-00', 'Paulo Chagas', 'Paula Chagas', 'Paula Chagas'),
(59996, 'João Vitor Nomais', 'Rua Engenheiro Ferreira - 120', 20003695, '0000-00-00', 'Narcival Nomais', 'Marli Narcival', 'Marli Narcival'),
(78596, 'Ryan Machado', 'Av. Souza Bandeira - 109', 27894635, '0000-00-00', 'Amaral Machado', 'Roberta Machado', 'Roberta Machado'),
(78943, 'Aghata Ludovico', 'Rua Matias Maderal - 109', 25896380, '0000-00-00', 'Ricardo Ludovico', 'Rebeca Ludovico', 'Rebeca Ludovico'),
(78946, 'Matteus Colasso', 'Rua Forte da Juca - 109', 27946102, '0000-00-00', 'Jorge Colasso', 'Gabriela Colasoo', 'Gabriela Colasoo');

-- --------------------------------------------------------

--
-- Estrutura para tabela `cursos`
--

CREATE TABLE `cursos` (
  `CodCurso` int(10) NOT NULL,
  `NomeCurso` varchar(30) NOT NULL,
  `CodProfessor` int(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `cursos`
--

INSERT INTO `cursos` (`CodCurso`, `NomeCurso`, `CodProfessor`) VALUES
(1234, 'MAUTENÇÃO DE HARDWARE & SOFTWA', 15724),
(1253, 'DS - DESENVOLVIMENTO DE SISTEM', 1259),
(54321, 'ADM - ADMINISTTRAÇÃO', 15963);

-- --------------------------------------------------------

--
-- Estrutura para tabela `notas`
--

CREATE TABLE `notas` (
  `CodAlunos` int(5) NOT NULL,
  `CodCurso` int(10) NOT NULL,
  `Nota` int(10) NOT NULL,
  `Ano` varchar(20) NOT NULL,
  `Bimestre` varchar(20) NOT NULL,
  `Observacao` varchar(180) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `notas`
--

INSERT INTO `notas` (`CodAlunos`, `CodCurso`, `Nota`, `Ano`, `Bimestre`, `Observacao`) VALUES
(12345, 54321, 10, '2º MÉDIO', '1º BIMESTRE', 'Parabéns!!'),
(12345, 54321, 9, '2º MÉDIO', '1º BIMESTRE', 'Parabéns!!'),
(54321, 12345, 2, '1º MÉDIO', '1º BIMESTRE', 'Você precisa estudar mais. Boa sorte'),
(36590, 12596, 7, '2º MÉDIO', '1º BIMESTRE', 'Parabéns!!'),
(45960, 12596, 6, '2º MÉDIO', '1º BIMESTRE', 'Muito bom, continue estudando!!'),
(10599, 12596, 10, '2º MÉDIO', '1º BIMESTRE', 'Parabéns!!'),
(45879, 54321, 10, '2º MÉDIO', '1º BIMESTRE', 'Parabéns!!'),
(593, 12593, 1, '1º MÉDIO', '1º BIMESTRE', 'Você precisa estudar mais. Boa sorte'),
(15974, 54321, 9, '1º MÉDIO', '1º BIMESTRE', 'Parabéns!!'),
(48103, 12593, 8, '1º MÉDIO', '1º BIMESTRE', 'Parabéns!!'),
(65930, 12345, 7, '1º MÉDIO', '1º BIMESTRE', 'Muito bom, continue estudando!!');

-- --------------------------------------------------------

--
-- Estrutura para tabela `professor`
--

CREATE TABLE `professor` (
  `CodProfessor` int(20) NOT NULL,
  `Nome` varchar(50) NOT NULL,
  `Endereço` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `professor`
--

INSERT INTO `professor` (`CodProfessor`, `Nome`, `Endereço`) VALUES
(45910, 'Linkon Silva', 'Rua Waldemar Tietz - 459'),
(47896, 'Mauricio Morgan', 'Av. Borbom de Sá - 954'),
(75496, 'Mauricio Albuquerke', 'Rua Horgon Silva - 593'),
(98741, 'Angelo Bastos', 'Rua Mitigal Bens - 159');

--
-- Índices para tabelas despejadas
--

--
-- Índices de tabela `alunos`
--
ALTER TABLE `alunos`
  ADD PRIMARY KEY (`Codaluno`);

--
-- Índices de tabela `cursos`
--
ALTER TABLE `cursos`
  ADD PRIMARY KEY (`CodCurso`);

--
-- Índices de tabela `professor`
--
ALTER TABLE `professor`
  ADD PRIMARY KEY (`CodProfessor`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
