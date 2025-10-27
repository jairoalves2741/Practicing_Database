-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Tempo de geração: 15/09/2025 às 18:13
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
-- Banco de dados: `bd_escola`
--

-- --------------------------------------------------------

--
-- Estrutura para tabela `alunos`
--

CREATE TABLE `alunos` (
  `matricula` varchar(5) NOT NULL,
  `nome` varchar(5) NOT NULL,
  `endereço` varchar(50) NOT NULL,
  `cidade` varchar(30) NOT NULL,
  `CodCurso` char(12) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `alunos`
--

INSERT INTO `alunos` (`matricula`, `nome`, `endereço`, `cidade`, `CodCurso`) VALUES
('100', 'Marco', 'Rua Pegasus de Marte,200', 'São Paulo', '1'),
('101', 'Carlo', 'Rua Pegasus de Marte,210', 'São Paulo', '2'),
('102', 'Paulo', 'Rua Pegasus de Marte,220', 'São Paulo', '2'),
('103', 'Rober', 'Rua Pegasus de Marte,230', 'São Paulo', '3'),
('104', 'Leona', 'Rua Pegasus de Marte,240', 'São Paulo', '1'),
('105', 'Mathe', 'Rua Pegasus de Marte,250', 'São Paulo', '2'),
('106', 'Renat', 'Rua Pegasus de Marte,260', 'São Paulo', '2'),
('107', 'Cláud', 'Rua Pegasus de Marte,270', 'São Paulo', '3'),
('108', 'Cláud', 'Rua Pegasus de Marte,280', 'São Paulo', '3'),
('109', 'Mathe', 'Rua Pegasus de Marte,290', 'São Paulo', '1');

-- --------------------------------------------------------

--
-- Estrutura para tabela `cursos`
--

CREATE TABLE `cursos` (
  `codcurso` char(12) NOT NULL,
  `nome` varchar(50) NOT NULL,
  `coddisc1` char(2) NOT NULL,
  `coddisc2` char(2) NOT NULL,
  `coddisc3` char(2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `cursos`
--

INSERT INTO `cursos` (`codcurso`, `nome`, `coddisc1`, `coddisc2`, `coddisc3`) VALUES
('1', 'Auxiliar de Informatica', '11', '12', '13'),
('2', 'Programador de Computadores', '21', '22', '23'),
('3', 'Tecnico de informatica', '31', '32', '33');

-- --------------------------------------------------------

--
-- Estrutura para tabela `disciplinas`
--

CREATE TABLE `disciplinas` (
  `CodDisciplina` char(2) NOT NULL,
  `NomeDisciplina` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `disciplinas`
--

INSERT INTO `disciplinas` (`CodDisciplina`, `NomeDisciplina`) VALUES
('11', 'Banco de Dados'),
('12', 'Lógica de Programação'),
('13', 'Desenvolvimento de software'),
('21', 'Banco de dados 2'),
('22', 'Desenvolvimento de software 2'),
('23', 'Programação de computadores'),
('31', 'Banco de dados 3'),
('32', 'Programação de computadores 2'),
('33', 'Desenvolvimento de software 3');

--
-- Índices para tabelas despejadas
--

--
-- Índices de tabela `alunos`
--
ALTER TABLE `alunos`
  ADD PRIMARY KEY (`matricula`),
  ADD KEY `CodCurso` (`CodCurso`);

--
-- Índices de tabela `cursos`
--
ALTER TABLE `cursos`
  ADD PRIMARY KEY (`codcurso`),
  ADD KEY `nome` (`nome`,`coddisc1`,`coddisc2`,`coddisc3`),
  ADD KEY `coddisc1` (`coddisc1`,`coddisc2`,`coddisc3`),
  ADD KEY `coddisc2` (`coddisc2`),
  ADD KEY `coddisc3` (`coddisc3`);

--
-- Índices de tabela `disciplinas`
--
ALTER TABLE `disciplinas`
  ADD PRIMARY KEY (`CodDisciplina`);

--
-- Restrições para tabelas despejadas
--

--
-- Restrições para tabelas `alunos`
--
ALTER TABLE `alunos`
  ADD CONSTRAINT `alunos_ibfk_1` FOREIGN KEY (`CodCurso`) REFERENCES `cursos` (`codcurso`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Restrições para tabelas `cursos`
--
ALTER TABLE `cursos`
  ADD CONSTRAINT `cursos_ibfk_1` FOREIGN KEY (`coddisc1`) REFERENCES `disciplinas` (`CodDisciplina`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `cursos_ibfk_2` FOREIGN KEY (`coddisc2`) REFERENCES `disciplinas` (`CodDisciplina`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `cursos_ibfk_3` FOREIGN KEY (`coddisc3`) REFERENCES `disciplinas` (`CodDisciplina`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
