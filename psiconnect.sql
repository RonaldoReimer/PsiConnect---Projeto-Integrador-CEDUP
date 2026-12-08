-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Tempo de geração: 18/11/2026 às 23:43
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
-- Banco de dados: `psiconnect`
--

-- --------------------------------------------------------

--
-- Estrutura para tabela `agendamentos`
--

CREATE TABLE `agendamentos` (
  `id` int(11) NOT NULL,
  `paciente_id` int(11) NOT NULL,
  `horario_id` int(11) NOT NULL,
  `status` enum('pendente','aprovado','rejeitado','cancelado','realizado','encerrada') NOT NULL DEFAULT 'pendente',
  `tipo_consulta` enum('presencial','online') NOT NULL DEFAULT 'presencial',
  `link_videoconferencia` varchar(500) DEFAULT NULL,
  `status_videoconferencia` enum('nao_aplicavel','aguardando_link','link_disponivel','encerrada') NOT NULL DEFAULT 'nao_aplicavel',
  `encerrada_em` datetime DEFAULT NULL,
  `status_financeiro` enum('nao_aplicavel','aguardando_pagamento','processando','pago','rejeitado','cancelado','reembolsado','expirado') NOT NULL DEFAULT 'nao_aplicavel',
  `criado_em` timestamp NOT NULL DEFAULT current_timestamp(),
  `atualizado_em` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `agendamentos`
--

INSERT INTO `agendamentos` (`id`, `paciente_id`, `horario_id`, `status`, `tipo_consulta`, `link_videoconferencia`, `status_videoconferencia`, `encerrada_em`, `status_financeiro`, `criado_em`, `atualizado_em`) VALUES
(56, 1, 78, 'encerrada', 'online', NULL, 'encerrada', '2026-11-18 19:16:25', 'nao_aplicavel', '2026-11-18 22:12:35', '2026-11-18 22:16:25'),
(57, 1, 79, 'encerrada', 'online', NULL, 'encerrada', '2026-11-18 19:29:16', 'nao_aplicavel', '2026-11-18 22:28:26', '2026-11-18 22:29:16');

-- --------------------------------------------------------

--
-- Estrutura para tabela `configuracoes_site`
--

CREATE TABLE `configuracoes_site` (
  `id` int(11) NOT NULL,
  `titulo_site` varchar(255) DEFAULT NULL,
  `subtitulo_site` varchar(255) DEFAULT NULL,
  `biografia` text DEFAULT NULL,
  `telefone` varchar(50) DEFAULT NULL,
  `email` varchar(120) DEFAULT NULL,
  `whatsapp` varchar(50) DEFAULT NULL,
  `instagram` varchar(120) DEFAULT NULL,
  `facebook` varchar(120) DEFAULT NULL,
  `linkedin` varchar(120) DEFAULT NULL,
  `endereco` text DEFAULT NULL,
  `faq` longtext DEFAULT NULL,
  `atualizado_em` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `documentos`
--

CREATE TABLE `documentos` (
  `id` int(11) NOT NULL,
  `psicologa_id` int(11) NOT NULL,
  `paciente_id` int(11) NOT NULL,
  `agendamento_id` int(11) DEFAULT NULL,
  `template_id` int(11) DEFAULT NULL,
  `titulo` varchar(255) NOT NULL,
  `tipo` varchar(50) NOT NULL,
  `conteudo` mediumtext NOT NULL,
  `status` varchar(20) DEFAULT 'rascunho',
  `codigo_autenticidade` varchar(64) DEFAULT NULL,
  `data_emissao` datetime DEFAULT NULL,
  `criado_em` timestamp NOT NULL DEFAULT current_timestamp(),
  `atualizado_em` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `documentos`
--

INSERT INTO `documentos` (`id`, `psicologa_id`, `paciente_id`, `agendamento_id`, `template_id`, `titulo`, `tipo`, `conteudo`, `status`, `codigo_autenticidade`, `data_emissao`, `criado_em`, `atualizado_em`) VALUES
(10, 1, 1, NULL, 2, 'DECLARAÇÃO', 'Declaracao', '<p class=\"isSelectedEnd\">Declaro, para os devidos fins, que <strong>ronaldo reimer</strong>, inscrito(a) no CPF sob nº <strong>Não informado</strong>, esteve em atendimento psicológico com <strong>Márcia Oliveira</strong>, Psicóloga, inscrita no Conselho Regional de Psicologia sob nº <strong>12/01234</strong>, na data de <strong>[DATA_SESSAO]</strong>, no período compreendido entre <strong>[HORA_INICIO]</strong> e <strong>[HORA_FIM]</strong>.</p><p class=\"isSelectedEnd\">A presente declaração é emitida a pedido do(a) interessado(a), exclusivamente para fins de comprovação de comparecimento ao atendimento psicológico.</p><p class=\"isSelectedEnd\"><strong>[CIDADE]</strong>, <strong>[DATA_EMISSAO]</strong>.</p><p class=\"isSelectedEnd\">&lt;br&gt;</p><p><strong>Márcia Oliveira</strong><br>Psicóloga — CRP <strong>12/01234</strong><br><strong>[PSICOLOGA_TELEFONE]</strong><br><strong>[PSICOLOGA_EMAIL]</strong></p>', 'emitido', '8252eba41f68cf122979452c04c0f43b1bd63550a6b4575d84c79f8ebe770da7', '2026-10-19 09:47:05', '2026-10-19 12:46:30', '2026-10-19 12:47:05'),
(11, 1, 1, NULL, 2, 'DECLARAÇÃO', 'Declaracao', '<p class=\"isSelectedEnd\">Declaro, para os devidos fins, que <strong>ronaldo reimer</strong>, inscrito(a) no CPF sob nº <strong>Não informado</strong>, esteve em atendimento psicológico com <strong>Márcia Oliveira</strong>, Psicóloga, inscrita no Conselho Regional de Psicologia sob nº <strong>12/01234</strong>, na data de <strong>[DATA_SESSAO]</strong>, no período compreendido entre <strong>[HORA_INICIO]</strong> e <strong>[HORA_FIM]</strong>.</p><p class=\"isSelectedEnd\">A presente declaração é emitida a pedido do(a) interessado(a), exclusivamente para fins de comprovação de comparecimento ao atendimento psicológico.</p><p class=\"isSelectedEnd\"><strong>[CIDADE]</strong>, <strong>[DATA_EMISSAO]</strong>.</p><p class=\"isSelectedEnd\">&lt;br&gt;</p><p><strong>Márcia Oliveira</strong><br>Psicóloga — CRP <strong>12/01234</strong><br><strong>[PSICOLOGA_TELEFONE]</strong><br><strong>[PSICOLOGA_EMAIL]</strong></p>', 'emitido', '46c7a0d19079f4027783ecc3d574fadb5ac7a746173ea630ad26e546a41f5059', '2026-10-20 10:31:50', '2026-10-20 13:31:27', '2026-10-20 13:31:50'),
(12, 1, 1, NULL, 2, 'DECLARAÇÃO', 'Declaracao', '<p class=\"isSelectedEnd\">Declaro, para os devidos fins, que <strong>ronaldo reimer</strong>, inscrito(a) no CPF sob nº <strong>Não informado</strong>, esteve em atendimento psicológico com <strong>Márcia Oliveira</strong>, Psicóloga, inscrita no Conselho Regional de Psicologia sob nº <strong>12/01234</strong>, na data de <strong>[DATA_SESSAO]</strong>, no período compreendido entre <strong>[HORA_INICIO]</strong> e <strong>[HORA_FIM]</strong>.</p><p class=\"isSelectedEnd\">A presente declaração é emitida a pedido do(a) interessado(a), exclusivamente para fins de comprovação de comparecimento ao atendimento psicológico.</p><p class=\"isSelectedEnd\"><strong>[CIDADE]</strong>, <strong>[DATA_EMISSAO]</strong>.</p><p class=\"isSelectedEnd\">&lt;br&gt;</p><p><strong>Márcia Oliveira</strong><br>Psicóloga — CRP <strong>12/01234</strong><br><strong>[PSICOLOGA_TELEFONE]</strong><br><strong>[PSICOLOGA_EMAIL]</strong></p>', 'emitido', 'd3a4ebcd020c5873e9c70decf5a324bf55fa32645c30386fd105957f20f4c574', '2026-10-26 08:51:55', '2026-10-26 11:51:47', '2026-10-26 11:51:55'),
(13, 1, 1, NULL, 2, 'DECLARAÇÃO', 'Declaracao', '<p class=\"isSelectedEnd\">Declaro, para os devidos fins, que <strong>ronaldo reimer</strong>, inscrito(a) no CPF sob nº <strong>Não informado</strong>, esteve em atendimento psicológico com <strong>Márcia Oliveira</strong>, Psicóloga, inscrita no Conselho Regional de Psicologia sob nº <strong>12/01234</strong>, na data de <strong>[DATA_SESSAO]</strong>, no período compreendido entre <strong>[HORA_INICIO]</strong> e <strong>[HORA_FIM]</strong>.</p><p class=\"isSelectedEnd\">A presente declaração é emitida a pedido do(a) interessado(a), exclusivamente para fins de comprovação de comparecimento ao atendimento psicológico.</p><p class=\"isSelectedEnd\"><strong>[CIDADE]</strong>, <strong>[DATA_EMISSAO]</strong>.</p><p class=\"isSelectedEnd\">&lt;br&gt;</p><p><strong>Márcia Oliveira</strong><br>Psicóloga — CRP <strong>12/01234</strong><br><strong>[PSICOLOGA_TELEFONE]</strong><br><strong>[PSICOLOGA_EMAIL]</strong></p>', 'emitido', '0192b6b901110bc1d3ca2946e1967e8b49c7d7f77606c3f76ee89607d8ff1f78', '2026-11-11 17:10:09', '2026-11-11 20:09:53', '2026-11-11 20:10:09'),
(14, 1, 1, NULL, 5, 'LAUDO PSICOLÓGICO', 'Laudo', '<h2>1. Identificação</h2><p class=\"isSelectedEnd\"><strong>Pessoa avaliada:</strong> <span data-placeholder-token=\"true\" class=\"text-token-text-primary cursor-text rounded-sm\">ronaldo reimer</span><br><strong>CPF:</strong> <span data-placeholder-token=\"true\" class=\"text-token-text-primary cursor-text rounded-sm\">Não informado</span><br><strong>Profissional responsável:</strong> <span data-placeholder-token=\"true\" class=\"text-token-text-primary cursor-text rounded-sm\">Márcia Oliveira</span><br><strong>CRP:</strong> <span data-placeholder-token=\"true\" class=\"text-token-text-primary cursor-text rounded-sm\">12/01234</span></p><h2>2. Descrição da demanda</h2><p class=\"isSelectedEnd\">A avaliação psicológica foi realizada em decorrência da seguinte demanda:</p><p class=\"isSelectedEnd\"><strong>[DESCRICAO_DA_DEMANDA]</strong></p><h2>3. Procedimentos e fontes de informação</h2><p class=\"isSelectedEnd\">Para a realização do processo de avaliação psicológica, foram utilizados os seguintes procedimentos, técnicas e fontes de informação:</p><p class=\"isSelectedEnd\"><strong>[PROCEDIMENTOS_E_TECNICAS]</strong></p><p class=\"isSelectedEnd\"><strong>[FONTES_DE_INFORMACAO]</strong></p><p class=\"isSelectedEnd\">Período de realização da avaliação:</p><p class=\"isSelectedEnd\"><strong>[PERIODO_AVALIACAO]</strong></p><h2>4. Análise</h2><p class=\"isSelectedEnd\">A partir da integração e análise dos dados obtidos durante o processo de avaliação psicológica, considerando os métodos e técnicas utilizados, os elementos relevantes identificados foram:</p><p class=\"isSelectedEnd\"><strong>[ANALISE_DOS_RESULTADOS]</strong></p><h2>5. Conclusão</h2><p class=\"isSelectedEnd\">Considerando a demanda apresentada, os procedimentos realizados e os dados analisados, a conclusão técnica do processo de avaliação psicológica é:</p><p class=\"isSelectedEnd\"><strong>[CONCLUSAO_TECNICA]</strong></p><h2>6. Recomendações</h2><p class=\"isSelectedEnd\">Com base nos elementos obtidos e dentro dos limites da avaliação realizada, são apresentadas as seguintes orientações e/ou recomendações:</p><p class=\"isSelectedEnd\"><strong>[RECOMENDACOES]</strong></p><p class=\"isSelectedEnd\">Este documento foi elaborado de acordo com a finalidade específica da avaliação psicológica e contém somente as informações necessárias ao atendimento da demanda apresentada.</p><p class=\"isSelectedEnd\"><strong>[CIDADE]</strong>, <strong>[DATA_EMISSAO]</strong>.</p><p class=\"isSelectedEnd\">&lt;br&gt;</p><p><strong>Márcia Oliveira</strong><br>Psicóloga — CRP <strong>12/01234</strong><br><strong>[PSICOLOGA_TELEFONE]</strong><br><strong>[PSICOLOGA_EMAIL]</strong></p>', 'emitido', '39aee0411d90cb9fe32243f44f48db85ac073489a786225afee6d9b9df561efb', '2026-11-17 09:19:19', '2026-11-17 12:19:10', '2026-11-17 12:19:19'),
(15, 1, 1, NULL, 2, 'DECLARAÇÃO', 'Declaracao', '<p class=\"isSelectedEnd\">Declaro, para os devidos fins, que <strong>ronaldo reimer</strong>, inscrito(a) no CPF sob nº <strong>Não informado</strong>, esteve em atendimento psicológico com <strong>Márcia Oliveira</strong>, Psicóloga, inscrita no Conselho Regional de Psicologia sob nº <strong>12/01234</strong>, na data de <strong>[DATA_SESSAO]</strong>, no período compreendido entre <strong>[HORA_INICIO]</strong> e <strong>[HORA_FIM]</strong>.</p><p class=\"isSelectedEnd\">A presente declaração é emitida a pedido do(a) interessado(a), exclusivamente para fins de comprovação de comparecimento ao atendimento psicológico.</p><p class=\"isSelectedEnd\"><strong>[CIDADE]</strong>, <strong>[DATA_EMISSAO]</strong>.</p><p class=\"isSelectedEnd\">&lt;br&gt;</p><p><strong>Márcia Oliveira</strong><br>Psicóloga — CRP <strong>12/01234</strong><br><strong>[PSICOLOGA_TELEFONE]</strong><br><strong>[PSICOLOGA_EMAIL]</strong></p>', 'emitido', '8e486980fc2e00ec02b00890865b52b4aeff577ba911896cb6d925b98531de69', '2026-11-17 09:24:40', '2026-11-17 12:24:08', '2026-11-17 12:24:40'),
(16, 1, 1, NULL, 2, 'DECLARAÇÃO', 'Declaracao', '<p class=\"isSelectedEnd\">Declaro, para os devidos fins, que <strong>ronaldo reimer</strong>, inscrito(a) no CPF sob nº <strong>Não informado</strong>, esteve em atendimento psicológico com <strong>Márcia Oliveira</strong>, Psicóloga, inscrita no Conselho Regional de Psicologia sob nº <strong>12/01234</strong>, na data de <strong>[DATA_SESSAO]</strong>, no período compreendido entre <strong>[HORA_INICIO]</strong> e <strong>[HORA_FIM]</strong>.</p><p class=\"isSelectedEnd\">A presente declaração é emitida a pedido do(a) interessado(a), exclusivamente para fins de comprovação de comparecimento ao atendimento psicológico.</p><p class=\"isSelectedEnd\"><strong>[CIDADE]</strong>, <strong>[DATA_EMISSAO]</strong>.</p><p class=\"isSelectedEnd\">&lt;br&gt;</p><p><strong>MARCIA OLIVEIRA</strong><br>Psicóloga — CRP <strong>12/01234</strong><br><strong>[PSICOLOGA_TELEFONE]</strong><br><strong>[PSICOLOGA_EMAIL]</strong></p>', 'emitido', '961c6fb44f46c3f3e5023ad282c39fa59595890d24eb6471a4e88293ca65bd80', '2026-11-18 19:25:30', '2026-11-18 22:24:55', '2026-11-18 22:25:30'),
(18, 1, 1, NULL, 4, 'RELATÓRIO PSICOLÓGICO', 'Relatorio', '<h2>1. Identificação</h2><p class=\"isSelectedEnd\"><strong>Pessoa atendida:</strong> <span data-placeholder-token=\"true\" class=\"text-token-text-primary cursor-text rounded-sm\">ronaldo reimer</span><br><strong>CPF:</strong> <span data-placeholder-token=\"true\" class=\"text-token-text-primary cursor-text rounded-sm\">Não informado</span><br><strong>Profissional responsável:</strong> <span data-placeholder-token=\"true\" class=\"text-token-text-primary cursor-text rounded-sm\">Márcia Oliveira Silva</span><br><strong>CRP:</strong> <span data-placeholder-token=\"true\" class=\"text-token-text-primary cursor-text rounded-sm\">12/01234</span></p><h2>2. Descrição da demanda</h2><p class=\"isSelectedEnd\">O presente relatório psicológico foi elaborado a partir da demanda apresentada por <strong>ronaldo reimer</strong>, relacionada a:</p><p class=\"isSelectedEnd\"><strong>[DESCRIÇÃO DA DEMANDA]</strong></p><h2>3. Procedimentos realizados</h2><p class=\"isSelectedEnd\">Durante o período de acompanhamento, foram utilizados os seguintes procedimentos e recursos técnicos, conforme a finalidade do atendimento:</p><p class=\"isSelectedEnd\"><strong>[PROCEDIMENTOS_UTILIZADOS]</strong></p><p class=\"isSelectedEnd\">O período considerado neste relatório compreende:</p><p class=\"isSelectedEnd\"><strong>[PERIODO_ACOMPANHAMENTO]</strong></p><h2>4. Desenvolvimento e acompanhamento</h2><p class=\"isSelectedEnd\">No decorrer do acompanhamento psicológico, foram observados os seguintes aspectos relevantes para a compreensão da demanda:</p><p class=\"isSelectedEnd\"><strong>[DESCRIÇÃO DO ACOMPANHAMENTO]</strong></p><p class=\"isSelectedEnd\"><strong>[ASPECTOS RELEVANTES OBSERVADOS]</strong></p><h2>5. Análise</h2><p class=\"isSelectedEnd\">A partir das informações obtidas durante o processo de acompanhamento e considerando os limites da demanda apresentada, observa-se:</p><p class=\"isSelectedEnd\"><strong>[ANALISE_TECNICA]</strong></p><h2>6. Encaminhamentos e orientações</h2><p class=\"isSelectedEnd\">Considerando os elementos apresentados neste documento, foram realizadas as seguintes orientações e/ou encaminhamentos:</p><p class=\"isSelectedEnd\"><strong>[ORIENTACOES_ENCAMINHAMENTOS]</strong></p><p class=\"isSelectedEnd\">Este relatório contém somente informações pertinentes à finalidade para a qual foi elaborado, preservando o sigilo profissional.</p><p class=\"isSelectedEnd\"><strong>[CIDADE]</strong>, <strong>[DATA_EMISSAO]</strong>.</p><p class=\"isSelectedEnd\">&lt;br&gt;</p><p><strong>Márcia Oliveira Silva</strong><br>Psicóloga — CRP <strong>12/01234</strong><br><strong>[PSICOLOGA_TELEFONE]</strong><br><strong>[PSICOLOGA_EMAIL]</strong></p>', 'emitido', '5c592d34b28aaa8e2aca2d67c7fc75d0c254d6a7b9ab129b54f06c2d3bf1ddff', '2026-11-18 19:42:20', '2026-11-18 22:42:13', '2026-11-18 22:42:20');

-- --------------------------------------------------------

--
-- Estrutura para tabela `documentos_auditoria`
--

CREATE TABLE `documentos_auditoria` (
  `id` int(11) NOT NULL,
  `documento_id` int(11) NOT NULL,
  `usuario_id` int(11) NOT NULL,
  `acao` varchar(50) NOT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `detalhes` text DEFAULT NULL,
  `criado_em` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `documentos_templates`
--

CREATE TABLE `documentos_templates` (
  `id` int(11) NOT NULL,
  `psicologa_id` int(11) NOT NULL,
  `titulo` varchar(255) NOT NULL,
  `tipo` varchar(50) NOT NULL,
  `conteudo` text NOT NULL,
  `criado_em` timestamp NOT NULL DEFAULT current_timestamp(),
  `atualizado_em` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `documentos_templates`
--

INSERT INTO `documentos_templates` (`id`, `psicologa_id`, `titulo`, `tipo`, `conteudo`, `criado_em`, `atualizado_em`) VALUES
(2, 1, 'DECLARAÇÃO', 'Declaracao', '<p class=\"isSelectedEnd\">Declaro, para os devidos fins, que <strong>[PACIENTE_NOME]</strong>, inscrito(a) no CPF sob nº <strong>[PACIENTE_CPF]</strong>, esteve em atendimento psicológico com <strong>[PSICOLOGA_NOME]</strong>, Psicóloga, inscrita no Conselho Regional de Psicologia sob nº <strong>[PSICOLOGA_CRP]</strong>, na data de <strong>[DATA_SESSAO]</strong>, no período compreendido entre <strong>[HORA_INICIO]</strong> e <strong>[HORA_FIM]</strong>.</p><p class=\"isSelectedEnd\">A presente declaração é emitida a pedido do(a) interessado(a), exclusivamente para fins de comprovação de comparecimento ao atendimento psicológico.</p><p class=\"isSelectedEnd\"><strong>[CIDADE]</strong>, <strong>[DATA_EMISSAO]</strong>.</p><p class=\"isSelectedEnd\">&lt;br&gt;</p><p><strong>MARCIA OLIVEIRA</strong><br>Psicóloga — CRP <strong>[PSICOLOGA_CRP]</strong><br><strong>[PSICOLOGA_TELEFONE]</strong><br><strong>[PSICOLOGA_EMAIL]</strong></p>', '2026-09-18 21:54:37', '2026-11-18 22:23:18'),
(3, 1, 'ATESTADO PSICOLÓGICO', 'Atestado', '<p class=\"isSelectedEnd\">Atesto, para os fins cabíveis e a pedido do(a) interessado(a), que <strong>[PACIENTE_NOME]</strong>, inscrito(a) no CPF sob nº <strong>[PACIENTE_CPF]</strong>, foi submetido(a) a processo de avaliação psicológica por mim realizado, considerando a demanda apresentada e os procedimentos técnicos utilizados no contexto profissional.</p><p class=\"isSelectedEnd\">Com base nos elementos obtidos durante o processo de avaliação psicológica, registro que:</p><p class=\"isSelectedEnd\"><strong>[DESCRIÇÃO TÉCNICA DA CONDIÇÃO OU SITUAÇÃO A SER ATESTADA]</strong></p><p class=\"isSelectedEnd\"><strong>[PERÍODO OU RECOMENDAÇÃO, QUANDO TECNICAMENTE PERTINENTE]</strong></p><p class=\"isSelectedEnd\">O presente documento é emitido exclusivamente para a finalidade de:</p><p class=\"isSelectedEnd\"><strong>[FINALIDADE DO ATESTADO]</strong></p><p class=\"isSelectedEnd\">As informações apresentadas restringem-se ao necessário para atender à finalidade deste documento, preservando o sigilo profissional e os direitos da pessoa atendida.</p><p class=\"isSelectedEnd\"><strong>[CIDADE]</strong>, <strong>[DATA_EMISSAO]</strong>.</p><p class=\"isSelectedEnd\"><br></p><p><strong>[PSICOLOGA_NOME]</strong><br>Psicóloga — CRP <strong>[PSICOLOGA_CRP]</strong><br><strong>[PSICOLOGA_TELEFONE]</strong><br><strong>[PSICOLOGA_EMAIL]</strong></p>', '2026-09-18 21:55:01', '2026-09-26 15:57:29'),
(4, 1, 'RELATÓRIO PSICOLÓGICO', 'Relatorio', '<h2>1. Identificação</h2><p class=\"isSelectedEnd\"><strong>Pessoa atendida:</strong> <span data-placeholder-token=\"true\" class=\"text-token-text-primary cursor-text rounded-sm\">[PACIENTE_NOME]</span><br><strong>CPF:</strong> <span data-placeholder-token=\"true\" class=\"text-token-text-primary cursor-text rounded-sm\">[PACIENTE_CPF]</span><br><strong>Profissional responsável:</strong> <span data-placeholder-token=\"true\" class=\"text-token-text-primary cursor-text rounded-sm\">[PSICOLOGA_NOME]</span><br><strong>CRP:</strong> <span data-placeholder-token=\"true\" class=\"text-token-text-primary cursor-text rounded-sm\">[PSICOLOGA_CRP]</span></p><h2>2. Descrição da demanda</h2><p class=\"isSelectedEnd\">O presente relatório psicológico foi elaborado a partir da demanda apresentada por <strong>[PACIENTE_NOME]</strong>, relacionada a:</p><p class=\"isSelectedEnd\"><strong>[DESCRIÇÃO DA DEMANDA]</strong></p><h2>3. Procedimentos realizados</h2><p class=\"isSelectedEnd\">Durante o período de acompanhamento, foram utilizados os seguintes procedimentos e recursos técnicos, conforme a finalidade do atendimento:</p><p class=\"isSelectedEnd\"><strong>[PROCEDIMENTOS_UTILIZADOS]</strong></p><p class=\"isSelectedEnd\">O período considerado neste relatório compreende:</p><p class=\"isSelectedEnd\"><strong>[PERIODO_ACOMPANHAMENTO]</strong></p><h2>4. Desenvolvimento e acompanhamento</h2><p class=\"isSelectedEnd\">No decorrer do acompanhamento psicológico, foram observados os seguintes aspectos relevantes para a compreensão da demanda:</p><p class=\"isSelectedEnd\"><strong>[DESCRIÇÃO DO ACOMPANHAMENTO]</strong></p><p class=\"isSelectedEnd\"><strong>[ASPECTOS RELEVANTES OBSERVADOS]</strong></p><h2>5. Análise</h2><p class=\"isSelectedEnd\">A partir das informações obtidas durante o processo de acompanhamento e considerando os limites da demanda apresentada, observa-se:</p><p class=\"isSelectedEnd\"><strong>[ANALISE_TECNICA]</strong></p><h2>6. Encaminhamentos e orientações</h2><p class=\"isSelectedEnd\">Considerando os elementos apresentados neste documento, foram realizadas as seguintes orientações e/ou encaminhamentos:</p><p class=\"isSelectedEnd\"><strong>[ORIENTACOES_ENCAMINHAMENTOS]</strong></p><p class=\"isSelectedEnd\">Este relatório contém somente informações pertinentes à finalidade para a qual foi elaborado, preservando o sigilo profissional.</p><p class=\"isSelectedEnd\"><strong>[CIDADE]</strong>, <strong>[DATA_EMISSAO]</strong>.</p><p class=\"isSelectedEnd\">&lt;br&gt;</p><p><strong>[PSICOLOGA_NOME]</strong><br>Psicóloga — CRP <strong>[PSICOLOGA_CRP]</strong><br><strong>[PSICOLOGA_TELEFONE]</strong><br><strong>[PSICOLOGA_EMAIL]</strong></p>', '2026-09-18 21:55:38', '2026-09-18 21:55:38'),
(5, 1, 'LAUDO PSICOLÓGICO', 'Laudo', '<h2>1. Identificação</h2><p class=\"isSelectedEnd\"><strong>Pessoa avaliada:</strong> <span data-placeholder-token=\"true\" class=\"text-token-text-primary cursor-text rounded-sm\">[PACIENTE_NOME]</span><br><strong>CPF:</strong> <span data-placeholder-token=\"true\" class=\"text-token-text-primary cursor-text rounded-sm\">[PACIENTE_CPF]</span><br><strong>Profissional responsável:</strong> <span data-placeholder-token=\"true\" class=\"text-token-text-primary cursor-text rounded-sm\">[PSICOLOGA_NOME]</span><br><strong>CRP:</strong> <span data-placeholder-token=\"true\" class=\"text-token-text-primary cursor-text rounded-sm\">[PSICOLOGA_CRP]</span></p><h2>2. Descrição da demanda</h2><p class=\"isSelectedEnd\">A avaliação psicológica foi realizada em decorrência da seguinte demanda:</p><p class=\"isSelectedEnd\"><strong>[DESCRICAO_DA_DEMANDA]</strong></p><h2>3. Procedimentos e fontes de informação</h2><p class=\"isSelectedEnd\">Para a realização do processo de avaliação psicológica, foram utilizados os seguintes procedimentos, técnicas e fontes de informação:</p><p class=\"isSelectedEnd\"><strong>[PROCEDIMENTOS_E_TECNICAS]</strong></p><p class=\"isSelectedEnd\"><strong>[FONTES_DE_INFORMACAO]</strong></p><p class=\"isSelectedEnd\">Período de realização da avaliação:</p><p class=\"isSelectedEnd\"><strong>[PERIODO_AVALIACAO]</strong></p><h2>4. Análise</h2><p class=\"isSelectedEnd\">A partir da integração e análise dos dados obtidos durante o processo de avaliação psicológica, considerando os métodos e técnicas utilizados, os elementos relevantes identificados foram:</p><p class=\"isSelectedEnd\"><strong>[ANALISE_DOS_RESULTADOS]</strong></p><h2>5. Conclusão</h2><p class=\"isSelectedEnd\">Considerando a demanda apresentada, os procedimentos realizados e os dados analisados, a conclusão técnica do processo de avaliação psicológica é:</p><p class=\"isSelectedEnd\"><strong>[CONCLUSAO_TECNICA]</strong></p><h2>6. Recomendações</h2><p class=\"isSelectedEnd\">Com base nos elementos obtidos e dentro dos limites da avaliação realizada, são apresentadas as seguintes orientações e/ou recomendações:</p><p class=\"isSelectedEnd\"><strong>[RECOMENDACOES]</strong></p><p class=\"isSelectedEnd\">Este documento foi elaborado de acordo com a finalidade específica da avaliação psicológica e contém somente as informações necessárias ao atendimento da demanda apresentada.</p><p class=\"isSelectedEnd\"><strong>[CIDADE]</strong>, <strong>[DATA_EMISSAO]</strong>.</p><p class=\"isSelectedEnd\">&lt;br&gt;</p><p><strong>[PSICOLOGA_NOME]</strong><br>Psicóloga — CRP <strong>[PSICOLOGA_CRP]</strong><br><strong>[PSICOLOGA_TELEFONE]</strong><br><strong>[PSICOLOGA_EMAIL]</strong></p>', '2026-09-18 21:56:04', '2026-09-18 21:56:04'),
(6, 1, 'PARECER PSICOLÓGICO', 'Parecer', '<h2>1. Identificação</h2><p class=\"isSelectedEnd\"><strong>Solicitante:</strong> <span data-placeholder-token=\"true\" class=\"text-token-text-primary cursor-text rounded-sm\">[SOLICITANTE]</span><br><strong>Pessoa relacionada à demanda:</strong> <span data-placeholder-token=\"true\" class=\"text-token-text-primary cursor-text rounded-sm\">[PACIENTE_NOME]</span><br><strong>CPF:</strong> <span data-placeholder-token=\"true\" class=\"text-token-text-primary cursor-text rounded-sm\">[PACIENTE_CPF]</span><br><strong>Profissional responsável:</strong> <span data-placeholder-token=\"true\" class=\"text-token-text-primary cursor-text rounded-sm\">[PSICOLOGA_NOME]</span><br><strong>CRP:</strong> <span data-placeholder-token=\"true\" class=\"text-token-text-primary cursor-text rounded-sm\">[PSICOLOGA_CRP]</span></p><h2>2. Demanda</h2><p class=\"isSelectedEnd\">O presente parecer foi solicitado com a finalidade de analisar a seguinte questão:</p><p class=\"isSelectedEnd\"><strong>[DESCRICAO_DA_QUESTAO]</strong></p><h2>3. Fundamentação</h2><p class=\"isSelectedEnd\">Para elaboração deste parecer, foram consideradas as informações e elementos técnicos pertinentes à questão apresentada, incluindo:</p><p class=\"isSelectedEnd\"><strong>[INFORMACOES_CONSIDERADAS]</strong></p><p class=\"isSelectedEnd\"><strong>[PROCEDIMENTOS_REALIZADOS, QUANDO APLICAVEL]</strong></p><p class=\"isSelectedEnd\">A análise foi realizada considerando os conhecimentos técnicos e científicos pertinentes ao tema e os limites das informações disponíveis.</p><h2>4. Análise técnica</h2><p class=\"isSelectedEnd\">Diante dos elementos analisados, apresenta-se a seguinte apreciação técnica:</p><p class=\"isSelectedEnd\"><strong>[ANALISE_TECNICA]</strong></p><h2>5. Conclusão</h2><p class=\"isSelectedEnd\">Considerando a questão apresentada e os elementos técnicos disponíveis, conclui-se:</p><p class=\"isSelectedEnd\"><strong>[CONCLUSAO]</strong></p><p class=\"isSelectedEnd\">O presente parecer limita-se à questão específica para a qual foi solicitado, não devendo ser interpretado além de sua finalidade.</p><p class=\"isSelectedEnd\"><strong>[CIDADE]</strong>, <strong>[DATA_EMISSAO]</strong>.</p><p class=\"isSelectedEnd\">&lt;br&gt;</p><p><strong>[PSICOLOGA_NOME]</strong><br>Psicóloga — CRP <strong>[PSICOLOGA_CRP]</strong><br><strong>[PSICOLOGA_TELEFONE]</strong><br><strong>[PSICOLOGA_EMAIL]</strong></p>', '2026-09-18 21:56:29', '2026-09-18 21:56:29');

-- --------------------------------------------------------

--
-- Estrutura para tabela `horarios_disponiveis`
--

CREATE TABLE `horarios_disponiveis` (
  `id` int(11) NOT NULL,
  `psicologa_id` int(11) NOT NULL,
  `data_hora` datetime NOT NULL,
  `status` enum('livre','ocupado','bloqueado') NOT NULL DEFAULT 'livre',
  `criado_em` timestamp NOT NULL DEFAULT current_timestamp(),
  `atualizado_em` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `horarios_disponiveis`
--

INSERT INTO `horarios_disponiveis` (`id`, `psicologa_id`, `data_hora`, `status`, `criado_em`, `atualizado_em`) VALUES
(78, 1, '2026-11-18 19:20:00', 'ocupado', '2026-11-18 22:12:19', '2026-11-18 22:12:35'),
(79, 1, '2026-11-18 19:30:00', 'ocupado', '2026-11-18 22:28:11', '2026-11-18 22:28:26');

-- --------------------------------------------------------

--
-- Estrutura para tabela `mensagens`
--

CREATE TABLE `mensagens` (
  `id` int(11) NOT NULL,
  `remetente_id` int(11) NOT NULL,
  `destinatario_id` int(11) NOT NULL,
  `mensagem` text NOT NULL,
  `lida` tinyint(1) DEFAULT 0,
  `criado_em` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `mensagens`
--

INSERT INTO `mensagens` (`id`, `remetente_id`, `destinatario_id`, `mensagem`, `lida`, `criado_em`) VALUES
(53, 3, 1, 'v1:DeFymBIkYmVwS9Of6heozd90+AeFJIqlD9mgDqoxDucMIzNbFM7nQvbDv4IuyaSZf/MMkeFwX9iS+Tk5ouM3JKn7HIOGkKo/CSKfY0kIGfLnh726ms6sXQynwGrSQoOpAs7NhtRXrJihF3RSn0IkQc/o', 1, '2026-11-18 22:20:08'),
(54, 1, 3, 'v1:+DDoisBLhNsfs9kqpqGo4ljElTaS/4e1EU/Zol9k9mnB', 1, '2026-11-18 22:21:02'),
(55, 3, 1, 'v1:3Q7bAwqoRYNMpy1B/WNBqY9heHTPYj7YfIKRrv15BXzOOA==', 0, '2026-11-18 22:21:08');

-- --------------------------------------------------------

--
-- Estrutura para tabela `notificacoes`
--

CREATE TABLE `notificacoes` (
  `id` int(11) NOT NULL,
  `usuario_id` int(11) NOT NULL,
  `titulo` varchar(255) NOT NULL,
  `mensagem` text NOT NULL,
  `tipo` varchar(50) NOT NULL,
  `lida` tinyint(1) DEFAULT 0,
  `criado_em` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `notificacoes`
--

INSERT INTO `notificacoes` (`id`, `usuario_id`, `titulo`, `mensagem`, `tipo`, `lida`, `criado_em`) VALUES
(225, 3, 'Nova Solicitação de Consulta', 'v1:9Ent8Mi0+fXxLIY4Pg+kJtYFYxufvBxwP4fvpUThB/nz/cBqMeLmC5RwDCTi8glxgBUaJ0+tbywNR6jatxp4OsDolSYoJlUi', 'Agenda', 0, '2026-11-18 22:12:35'),
(226, 1, 'Consulta Aprovado', 'v1:gIVsQTsYttf1zbvN9Z/bzB3ZI8nBfhsBXYMusJF3bvuPU+20fcdW61XANU0dkOnBl6h9ZX2KWQv0782XukEjJPqqxoEPpFdkvjiXtYEEg+qAmRoMy8GOY5LEiJV4y3q4Qw==', 'Consulta', 1, '2026-11-18 22:12:50'),
(227, 1, 'Pagamento Aprovado', 'v1:JnTOHgtYP5EqytbZ2uu9BNY99DCfbRmUUrthg+p+3+N1Hsh77Lq/Si6pMfS7XfgTMhwSdg7qnWdAd/nUeGmf8rf6fwDmCgI=', 'Financeiro', 1, '2026-11-18 22:13:33'),
(228, 3, 'Pagamento Aprovado', 'v1:V4cysil3udgxInEqxnl5DCj/xRZfhWD8bquKi7lBQF8qh3TeJ12RLB3Xls3KvIbdo+qEdhKJ60AvHDGEE+7NVTGviSsKCVs=', 'Financeiro', 0, '2026-11-18 22:13:33'),
(229, 1, 'Consulta Encerrada', 'v1:vTxZh/ErouihNA+eH0edxAEgRT+cmEuWbKc80P2JVLgDc1/XWjgrzLQCcENoV88F6rIz+8Gl3/6woIQjRNwzZlCCnuzkVlMLMJL3vpEN3+eYbGRlIEOIcrilil68Wrk=', 'Consulta', 1, '2026-11-18 22:16:25'),
(230, 3, 'Nova Solicitação de Consulta', 'v1:Xqzy7p2tSpA1VsdfQJAD5gUTZhEvzOl244CGaKOWc1y+9qb3WrRJBJIVFQ/REpqcXB5NS42lLV+UV8DJKAec86q1/OyjUIVL', 'Agenda', 0, '2026-11-18 22:28:26'),
(231, 1, 'Consulta Aprovado', 'v1:40AAUdVFZiGUaIyhk6yzeAKPVO8AmX/7MGZgX0UXS/HWj5xBsvB9D/fmlqmHuFE0zSfhNWCo53Kx1IDwKcib+NbXCdC5Dt2GnVYxpG4RMVnVpWcKpmjHNw3ZCQbhKnQxSQ==', 'Consulta', 0, '2026-11-18 22:28:34'),
(232, 1, 'Pagamento Aprovado', 'v1:vQnw4YHIEDLeBo56Oe5/CwYkabJhmNmzCTUpcdXJqtBNOzf9yahL/59Gg4mKDSgIqXsV5zL2+5+N63PRfmj4zUIS3G7sK44=', 'Financeiro', 0, '2026-11-18 22:29:08'),
(233, 3, 'Pagamento Aprovado', 'v1:5Ejfi93u91N+FKjPszU+2RSc9a5fk+W7IFhneBpyhYnsgf/IIXGjotlHNyWYC7R/XBpG+fEiCC0uo98mRWSlzyTyGVmDOdc=', 'Financeiro', 0, '2026-11-18 22:29:08'),
(234, 1, 'Consulta Encerrada', 'v1:ElyDiylr3yyW+KMBitRtuRZb1NXcSPu3X4cZ7UorzgKKj9INaacV1BCRSR1qkwgcEoJq+UAPA/6IZvbGwYNkTIjrNewOnOJCjov1s2KvBU2lCrQKMdd2/+H/dhTCAOE=', 'Consulta', 0, '2026-11-18 22:29:16');

-- --------------------------------------------------------

--
-- Estrutura para tabela `observacoes_clinicas`
--

CREATE TABLE `observacoes_clinicas` (
  `id` int(11) NOT NULL,
  `paciente_id` int(11) NOT NULL,
  `psicologa_id` int(11) NOT NULL,
  `agendamento_id` int(11) DEFAULT NULL,
  `observacao` text NOT NULL,
  `criado_em` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `atualizado_em` datetime(3) NOT NULL DEFAULT current_timestamp(3) ON UPDATE current_timestamp(3)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `observacoes_clinicas`
--

INSERT INTO `observacoes_clinicas` (`id`, `paciente_id`, `psicologa_id`, `agendamento_id`, `observacao`, `criado_em`, `atualizado_em`) VALUES
(17, 1, 1, 56, 'v1:FrXezYhkDELaaw0KHslErDMFbK6oiCrxf89+tv8UGZB03yY7CVnFLJOYtQ8Vq6ZkINsJXDA2Rwua1fFwewC/9RwtAmgY4DaZ1HfamQ==', '2026-11-18 19:15:16.624', '2026-11-18 19:21:51.792');

-- --------------------------------------------------------

--
-- Estrutura para tabela `pacientes`
--

CREATE TABLE `pacientes` (
  `id` int(11) NOT NULL,
  `usuario_id` int(11) NOT NULL,
  `telefone` varchar(20) NOT NULL,
  `cpf` varchar(14) DEFAULT NULL,
  `endereco` text DEFAULT NULL,
  `data_nascimento` date NOT NULL,
  `criado_em` timestamp NOT NULL DEFAULT current_timestamp(),
  `atualizado_em` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `pacientes`
--

INSERT INTO `pacientes` (`id`, `usuario_id`, `telefone`, `cpf`, `endereco`, `data_nascimento`, `criado_em`, `atualizado_em`) VALUES
(1, 1, '(48) 93380-9590', NULL, NULL, '2008-05-17', '2026-08-25 11:42:16', '2026-08-25 11:42:16'),
(4, 5, '(48) 48293-9238', NULL, NULL, '2009-04-22', '2026-09-07 12:41:29', '2026-09-07 12:41:29'),
(5, 6, '(74) 48234-9292', NULL, NULL, '2008-05-14', '2026-09-07 13:28:18', '2026-09-07 13:54:30'),
(6, 7, '(48) 99643-2198', NULL, NULL, '1990-03-25', '2026-09-18 20:54:39', '2026-09-18 20:54:39'),
(7, 8, '(48) 99142-9686', NULL, NULL, '2009-04-22', '2026-09-26 19:20:44', '2026-09-26 19:20:44');

-- --------------------------------------------------------

--
-- Estrutura para tabela `pagamentos`
--

CREATE TABLE `pagamentos` (
  `id` int(11) NOT NULL,
  `agendamento_id` int(11) NOT NULL,
  `paciente_id` int(11) NOT NULL,
  `psicologa_id` int(11) NOT NULL,
  `valor` decimal(10,2) NOT NULL,
  `moeda` varchar(3) NOT NULL DEFAULT 'BRL',
  `status` enum('aguardando_pagamento','processando','aprovado','rejeitado','cancelado','reembolsado','expirado') NOT NULL DEFAULT 'aguardando_pagamento',
  `metodo_pagamento` varchar(50) DEFAULT NULL,
  `mercadopago_payment_id` varchar(255) DEFAULT NULL,
  `mercadopago_preference_id` varchar(255) DEFAULT NULL,
  `external_reference` varchar(255) NOT NULL,
  `idempotency_key` varchar(255) NOT NULL,
  `descricao` varchar(500) DEFAULT NULL,
  `dados_externos` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`dados_externos`)),
  `data_criacao` timestamp NOT NULL DEFAULT current_timestamp(),
  `data_atualizacao` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `data_aprovacao` timestamp NULL DEFAULT NULL,
  `criado_em` timestamp NOT NULL DEFAULT current_timestamp(),
  `atualizado_em` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `pagamentos`
--

INSERT INTO `pagamentos` (`id`, `agendamento_id`, `paciente_id`, `psicologa_id`, `valor`, `moeda`, `status`, `metodo_pagamento`, `mercadopago_payment_id`, `mercadopago_preference_id`, `external_reference`, `idempotency_key`, `descricao`, `dados_externos`, `data_criacao`, `data_atualizacao`, `data_aprovacao`, `criado_em`, `atualizado_em`) VALUES
(51, 56, 1, 1, 200.00, 'BRL', 'aprovado', 'account_money', '189326524829', '3655716208-e95b2fe1-a72c-4eed-847b-cb1da9704133', 'agen_56_6afe22d3c6cd3', 'idem_6afe22d3c6cd6', NULL, NULL, '2026-11-18 22:12:35', '2026-11-18 22:13:33', '2026-11-18 22:13:33', '2026-11-18 22:12:35', '2026-11-18 22:13:33'),
(52, 57, 1, 1, 150.00, 'BRL', 'aprovado', 'account_money', '189329319845', '3655716208-ecb0f5c1-c7f9-445f-a5d6-987cfd48b9bc', 'agen_57_6afe268a0a7fe', 'idem_6afe268a0a807', NULL, NULL, '2026-11-18 22:28:26', '2026-11-18 22:29:08', '2026-11-18 22:29:08', '2026-11-18 22:28:26', '2026-11-18 22:29:08');

-- --------------------------------------------------------

--
-- Estrutura para tabela `pagamento_logs`
--

CREATE TABLE `pagamento_logs` (
  `id` int(11) NOT NULL,
  `pagamento_id` int(11) NOT NULL,
  `status_anterior` varchar(50) DEFAULT NULL,
  `status_novo` varchar(50) NOT NULL,
  `evento_externo` varchar(100) DEFAULT NULL,
  `dados_recebidos` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`dados_recebidos`)),
  `observacao` text DEFAULT NULL,
  `criado_em` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `psicologa`
--

CREATE TABLE `psicologa` (
  `id` int(11) NOT NULL,
  `usuario_id` int(11) NOT NULL,
  `crp` varchar(50) DEFAULT NULL,
  `cpf` varchar(14) DEFAULT NULL,
  `telefone` varchar(20) DEFAULT NULL,
  `biografia` text DEFAULT NULL,
  `valor_sessao` decimal(10,2) NOT NULL DEFAULT 0.00,
  `criado_em` timestamp NOT NULL DEFAULT current_timestamp(),
  `atualizado_em` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `psicologa`
--

INSERT INTO `psicologa` (`id`, `usuario_id`, `crp`, `cpf`, `telefone`, `biografia`, `valor_sessao`, `criado_em`, `atualizado_em`) VALUES
(1, 3, '12/01234', '12345678910', '', '', 150.00, '2026-08-31 19:31:48', '2026-11-18 22:27:28'),
(2, 1, NULL, NULL, NULL, NULL, 0.00, '2026-10-27 11:26:37', '2026-10-27 11:26:37'),
(3, 999999, NULL, NULL, NULL, NULL, 0.00, '2026-10-27 11:26:37', '2026-10-27 11:26:37');

-- --------------------------------------------------------

--
-- Estrutura para tabela `recibos`
--

CREATE TABLE `recibos` (
  `id` int(11) NOT NULL,
  `pagamento_id` int(11) NOT NULL,
  `numero_recibo` varchar(50) NOT NULL,
  `data_emissao` datetime NOT NULL,
  `status` enum('emitido','cancelado') NOT NULL DEFAULT 'emitido',
  `criado_em` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `recibos`
--

INSERT INTO `recibos` (`id`, `pagamento_id`, `numero_recibo`, `data_emissao`, `status`, `criado_em`) VALUES
(28, 51, 'REC-2026-556254', '2026-11-18 19:13:33', 'emitido', '2026-11-18 22:13:33'),
(29, 52, 'REC-2026-593997', '2026-11-18 19:29:08', 'emitido', '2026-11-18 22:29:08');

-- --------------------------------------------------------

--
-- Estrutura para tabela `recuperacao_senha`
--

CREATE TABLE `recuperacao_senha` (
  `id` int(11) NOT NULL,
  `usuario_id` int(11) NOT NULL,
  `token` varchar(255) NOT NULL,
  `usado` tinyint(1) DEFAULT 0,
  `criado_em` timestamp NOT NULL DEFAULT current_timestamp(),
  `expira_em` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `recuperacao_senha`
--

INSERT INTO `recuperacao_senha` (`id`, `usuario_id`, `token`, `usado`, `criado_em`, `expira_em`) VALUES
(1, 1, '2c6d4d2ccb18e1ec2a378ae46bdc49756124117b3535680a01c3eb96c04d3611', 1, '2026-08-25 11:42:26', '2026-08-25 09:42:26'),
(2, 1, '84044d6e46cb8d4bd08ff9f3948ead500786f8c3e2bb3a07615a94ce9737837c', 1, '2026-08-25 11:53:42', '2026-08-25 09:53:42'),
(3, 1, 'b33814d542a72720a283ecd0b701604f0d605ae107ec9137dd98c9f1ded78331', 1, '2026-08-25 11:58:18', '2026-08-25 09:58:18'),
(4, 1, '49e6bdb049d5546d5727f8bc5522fb9734670962c5103f21c5acd2d15333f8e3', 1, '2026-08-25 11:58:37', '2026-08-25 09:58:37'),
(5, 1, '7ebd88da789f98020937efd81ba93629725d84fddcc050a128217d04cddb5962', 1, '2026-08-25 12:09:15', '2026-08-25 10:09:15'),
(6, 1, '22a1e61415239d72cfa6e11d077a9b14fbc7d88b5c47f73b5758d916ee2384fa', 1, '2026-08-25 12:20:01', '2026-08-25 10:20:01'),
(7, 1, '899dce5f9e6b1a2ee7f7b1136c23f8deff3e5e111a687e59bae3c99aa767db8b', 1, '2026-08-25 12:20:46', '2026-08-25 10:20:46'),
(8, 1, '4825da6d6e2bdc7993f8c74038ecbcd488c7ad3e9155e29ab80f397a40d62f0e', 1, '2026-08-25 12:21:47', '2026-08-25 10:21:47'),
(9, 1, '1eb308d51c07817947fa9d4017d4dbddd29e3d8f5ffce46b6e84e1e709cd84c5', 1, '2026-08-25 12:22:17', '2026-08-25 10:22:17'),
(10, 1, '0f124eb1826bb1d79daf854b8d6b75a5bc0ba93b3857859b89c6b86fdc3d3f7b', 1, '2026-08-25 12:23:10', '2026-08-25 10:23:10'),
(11, 1, 'd6518213245dd8ecf8074bc274f7fd17fab15f18c6b98d4bb64d1992b45d3b9a', 1, '2026-08-25 12:24:06', '2026-08-25 10:24:06'),
(12, 1, 'd4583f59a5bc61bb45016e6d5dc6c1191be1d55643f6344904c8d06572ffc6c6', 1, '2026-08-25 12:24:50', '2026-08-25 10:24:50'),
(13, 1, '3643b5c5ecf20d4fbb4a7ae063da1f11afa38e82cde8c0944f45f5f9c4cd149d', 1, '2026-08-25 12:31:40', '2026-08-25 10:31:40'),
(14, 1, 'ff94f26a212b8aaf883755deeb51abd1f807c11191550202f791b05b008f2311', 1, '2026-08-25 12:32:47', '2026-08-25 10:32:47'),
(15, 1, '85d94656548fd8452832c108d49160d2b6d36e762b1f8f87c63b4eb9a29b3070', 1, '2026-08-25 12:49:01', '2026-08-25 10:49:01'),
(16, 1, '10ab64d2aee34b6d078caa4bbd7b93650f73c2d1fa0cf1859b2701680528bd79', 1, '2026-08-25 12:49:05', '2026-08-25 10:49:05'),
(17, 1, '2c432550d6f127c14022868f5ec2c50887a5be09f164606022f6eaa8aa328838', 1, '2026-08-25 12:52:22', '2026-08-25 10:52:22'),
(18, 1, 'd336fa8f8a432767f0d11da4d4727f0a91ec127ba6ff16f65ed6b975e3eaece9', 1, '2026-08-25 12:52:43', '2026-08-25 10:52:43'),
(19, 1, '1656f38805bff35ec442ee2bb2d4b93f4cd960ec49ff96c5d28717ac229595ba', 1, '2026-08-25 13:20:23', '2026-08-25 11:20:23'),
(20, 1, 'c820d55a690a0a85436358d04cd451990387c59b7634b6dcb676713c16a7674c', 1, '2026-08-31 13:21:19', '2026-08-31 11:21:19'),
(21, 1, '948ef50d96e7f947e5b08bff6b597b31d67ee5ad82011b362fe30dbb496eb812', 1, '2026-09-17 16:27:28', '2026-09-17 14:27:28'),
(22, 1, '8efc607317d0e310d6e8bc1a3de13d18740444395c520f8654bd0243edea6fb3', 1, '2026-09-18 14:47:17', '2026-09-18 12:47:17'),
(23, 1, '4837ca8bcab6f78ec9c0ee056104eba9833d6d8adcb703d1d773eed94f4fa35d', 1, '2026-09-18 14:48:09', '2026-09-18 12:48:09'),
(24, 1, 'e5b63e5b226acfe2f6f82657228bd69b4b13e43d14182be99a8b3976c57f21e1', 1, '2026-09-18 14:48:16', '2026-09-18 12:48:16'),
(25, 1, '35a27ffd9fa0d2a198aee24ae47da022a165a2f749f1f012f1001a4465fa1029', 1, '2026-09-18 14:56:00', '2026-09-18 12:56:00'),
(26, 1, 'd06d9152819e8be8b270f3720bd2044409af57701a60118029aca044c9f99347', 1, '2026-09-18 15:02:20', '2026-09-18 13:02:20'),
(27, 1, '0f07aa81a64cdf2259d1f3e38951a37d0efdfacc175932bb51e3c157ff5daeef', 1, '2026-09-18 15:05:23', '2026-09-18 13:05:23'),
(28, 7, 'ffcef1126791e56aff060d88640ff587d2f2f4b17be32d0ceb31a7684f9295a8', 0, '2026-09-18 20:54:47', '2026-09-18 18:54:47'),
(29, 8, '9048d1f39e2771fc9349fcf92a77400c94f00dd9c72437097be03f55f65a077a', 0, '2026-09-26 19:21:25', '2026-09-26 17:21:25'),
(30, 1, 'ff4b04cbfbb1298b0ab8eb131dc04a07c61a1edf04ba0c5fc9cf7a3627c78f3a', 1, '2026-10-05 12:09:37', '2026-10-05 10:09:37'),
(31, 1, '8552aea10d2c9b392d6f13e31df1afa0fe156afeed456c6df3dca5ef0d6ae1bd', 1, '2026-10-19 12:06:01', '2026-10-19 10:06:01'),
(32, 1, 'ba56cd9832248be598daa567e700d03f66dc8c136e73f22513acbd3ebc80adc4', 1, '2026-10-20 13:21:41', '2026-10-20 11:21:41'),
(33, 1, '754a7bc995ae305776810d68cf4db52d13dc83e5f1e5a2dca0b81dfb801acb80', 1, '2026-10-26 11:43:36', '2026-10-26 09:43:36'),
(34, 1, '953d95f2820c7824271649d04b3c4659e5682e0ddb2700752024cf1badd068a5', 0, '2026-11-11 20:01:17', '2026-11-11 18:01:17');

-- --------------------------------------------------------

--
-- Estrutura para tabela `sessoes_login`
--

CREATE TABLE `sessoes_login` (
  `id` int(11) NOT NULL,
  `usuario_id` int(11) NOT NULL,
  `token` varchar(255) NOT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `criado_em` timestamp NOT NULL DEFAULT current_timestamp(),
  `expiracao` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `usuarios`
--

CREATE TABLE `usuarios` (
  `id` int(11) NOT NULL,
  `nome` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `senha` varchar(255) NOT NULL,
  `foto_perfil` varchar(255) DEFAULT NULL,
  `tipo` enum('paciente','psicologa') NOT NULL DEFAULT 'paciente',
  `criado_em` timestamp NOT NULL DEFAULT current_timestamp(),
  `atualizado_em` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `usuarios`
--

INSERT INTO `usuarios` (`id`, `nome`, `email`, `senha`, `foto_perfil`, `tipo`, `criado_em`, `atualizado_em`) VALUES
(1, 'ronaldo reimer', 'ronaldoreimerr@gmail.com', '$2y$10$Q9Uvcc1KRdMlZpwzGxl38OG0fPsHV5jb7QVN6t2saw3RrudA.Q67i', 'https://res.cloudinary.com/utnivzpl/image/upload/v1791284545/psiconnect/profile/user_1_1791288124.jpg', 'paciente', '2026-08-25 11:42:16', '2026-10-20 13:22:41'),
(3, 'Márcia Oliveira Silva', 'psicologa@email.com', '$2y$10$Q9Uvcc1KRdMlZpwzGxl38OG0fPsHV5jb7QVN6t2saw3RrudA.Q67i', 'https://res.cloudinary.com/utnivzpl/image/upload/v1792412185/psiconnect/profile/user_3_1792412215.jpg', 'psicologa', '2026-08-25 13:32:00', '2026-11-18 22:27:28');

--
-- Índices para tabelas despejadas
--

--
-- Índices de tabela `agendamentos`
--
ALTER TABLE `agendamentos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `paciente_id` (`paciente_id`),
  ADD KEY `horario_id` (`horario_id`),
  ADD KEY `idx_agendamento_status` (`status`);

--
-- Índices de tabela `configuracoes_site`
--
ALTER TABLE `configuracoes_site`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `documentos`
--
ALTER TABLE `documentos`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `codigo_autenticidade` (`codigo_autenticidade`),
  ADD KEY `psicologa_id` (`psicologa_id`),
  ADD KEY `paciente_id` (`paciente_id`),
  ADD KEY `agendamento_id` (`agendamento_id`),
  ADD KEY `template_id` (`template_id`);

--
-- Índices de tabela `documentos_auditoria`
--
ALTER TABLE `documentos_auditoria`
  ADD PRIMARY KEY (`id`),
  ADD KEY `documento_id` (`documento_id`),
  ADD KEY `usuario_id` (`usuario_id`);

--
-- Índices de tabela `documentos_templates`
--
ALTER TABLE `documentos_templates`
  ADD PRIMARY KEY (`id`),
  ADD KEY `psicologa_id` (`psicologa_id`);

--
-- Índices de tabela `horarios_disponiveis`
--
ALTER TABLE `horarios_disponiveis`
  ADD PRIMARY KEY (`id`),
  ADD KEY `psicologa_id` (`psicologa_id`),
  ADD KEY `idx_horario_status` (`status`);

--
-- Índices de tabela `mensagens`
--
ALTER TABLE `mensagens`
  ADD PRIMARY KEY (`id`),
  ADD KEY `remetente_id` (`remetente_id`),
  ADD KEY `idx_mensagem_destinatario` (`destinatario_id`);

--
-- Índices de tabela `notificacoes`
--
ALTER TABLE `notificacoes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `usuario_id` (`usuario_id`);

--
-- Índices de tabela `observacoes_clinicas`
--
ALTER TABLE `observacoes_clinicas`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uniq_observacoes_agendamento` (`agendamento_id`),
  ADD KEY `psicologa_id` (`psicologa_id`),
  ADD KEY `idx_observacoes_paciente` (`paciente_id`);

--
-- Índices de tabela `pacientes`
--
ALTER TABLE `pacientes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `usuario_id` (`usuario_id`);

--
-- Índices de tabela `pagamentos`
--
ALTER TABLE `pagamentos`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uk_pagamento_agendamento` (`agendamento_id`),
  ADD UNIQUE KEY `uk_pagamento_external_ref` (`external_reference`),
  ADD UNIQUE KEY `uk_pagamento_idempotency` (`idempotency_key`),
  ADD UNIQUE KEY `uk_pagamento_mp_id` (`mercadopago_payment_id`),
  ADD KEY `idx_pagamento_status` (`status`),
  ADD KEY `idx_pagamento_paciente` (`paciente_id`),
  ADD KEY `idx_pagamento_psicologa` (`psicologa_id`),
  ADD KEY `idx_pagamento_criacao` (`data_criacao`),
  ADD KEY `idx_pagamentos_status` (`status`),
  ADD KEY `idx_pagamentos_external_reference` (`external_reference`);

--
-- Índices de tabela `pagamento_logs`
--
ALTER TABLE `pagamento_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_pagamento_log_pagamento` (`pagamento_id`);

--
-- Índices de tabela `psicologa`
--
ALTER TABLE `psicologa`
  ADD PRIMARY KEY (`id`),
  ADD KEY `usuario_id` (`usuario_id`);

--
-- Índices de tabela `recibos`
--
ALTER TABLE `recibos`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `pagamento_id` (`pagamento_id`),
  ADD UNIQUE KEY `numero_recibo` (`numero_recibo`);

--
-- Índices de tabela `recuperacao_senha`
--
ALTER TABLE `recuperacao_senha`
  ADD PRIMARY KEY (`id`),
  ADD KEY `usuario_id` (`usuario_id`),
  ADD KEY `idx_recuperacao_token` (`token`);

--
-- Índices de tabela `sessoes_login`
--
ALTER TABLE `sessoes_login`
  ADD PRIMARY KEY (`id`),
  ADD KEY `usuario_id` (`usuario_id`);

--
-- Índices de tabela `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `idx_usuario_email` (`email`);

--
-- AUTO_INCREMENT para tabelas despejadas
--

--
-- AUTO_INCREMENT de tabela `agendamentos`
--
ALTER TABLE `agendamentos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=58;

--
-- AUTO_INCREMENT de tabela `configuracoes_site`
--
ALTER TABLE `configuracoes_site`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `documentos`
--
ALTER TABLE `documentos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT de tabela `documentos_auditoria`
--
ALTER TABLE `documentos_auditoria`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `documentos_templates`
--
ALTER TABLE `documentos_templates`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT de tabela `horarios_disponiveis`
--
ALTER TABLE `horarios_disponiveis`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=80;

--
-- AUTO_INCREMENT de tabela `mensagens`
--
ALTER TABLE `mensagens`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=56;

--
-- AUTO_INCREMENT de tabela `notificacoes`
--
ALTER TABLE `notificacoes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=235;

--
-- AUTO_INCREMENT de tabela `observacoes_clinicas`
--
ALTER TABLE `observacoes_clinicas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT de tabela `pacientes`
--
ALTER TABLE `pacientes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT de tabela `pagamentos`
--
ALTER TABLE `pagamentos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=53;

--
-- AUTO_INCREMENT de tabela `pagamento_logs`
--
ALTER TABLE `pagamento_logs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `psicologa`
--
ALTER TABLE `psicologa`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de tabela `recibos`
--
ALTER TABLE `recibos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=30;

--
-- AUTO_INCREMENT de tabela `recuperacao_senha`
--
ALTER TABLE `recuperacao_senha`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=35;

--
-- AUTO_INCREMENT de tabela `sessoes_login`
--
ALTER TABLE `sessoes_login`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- Restrições para tabelas despejadas
--

--
-- Restrições para tabelas `documentos`
--
ALTER TABLE `documentos`
  ADD CONSTRAINT `documentos_ibfk_1` FOREIGN KEY (`psicologa_id`) REFERENCES `psicologa` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `documentos_ibfk_2` FOREIGN KEY (`paciente_id`) REFERENCES `pacientes` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `documentos_ibfk_3` FOREIGN KEY (`agendamento_id`) REFERENCES `agendamentos` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `documentos_ibfk_4` FOREIGN KEY (`template_id`) REFERENCES `documentos_templates` (`id`) ON DELETE SET NULL;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
