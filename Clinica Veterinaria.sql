CREATE TABLE `tutor` (
  `id` uuid PRIMARY KEY,
  `nome` varchar(255) NOT NULL,
  `CPF` varchar(255) UNIQUE NOT NULL,
  `tel` varchar(255) NOT NULL,
  `email` varchar(255) UNIQUE,
  `endereco` varchar(255) NOT NULL
);

CREATE TABLE `veterinario` (
  `id` uuid PRIMARY KEY,
  `nome` varchar(255) NOT NULL,
  `CRMV` varchar(255) NOT NULL,
  `especialidade` varchar(255) UNIQUE NOT NULL,
  `tel` varchar(255) UNIQUE NOT NULL,
  `email` varchar(255) UNIQUE
);

CREATE TABLE `animal` (
  `id` uuid PRIMARY KEY,
  `id_tutor` uuid NOT NULL,
  `nome` varchar(255) NOT NULL,
  `data_nas` date NOT NULL,
  `raca` varchar(255) NOT NULL,
  `cor` varchar(255) NOT NULL,
  `sexo` char NOT NULL,
  `porte` varchar(255) NOT NULL,
  `peso` varchar(255) NOT NULL
);

CREATE TABLE `consulta` (
  `id` uuid PRIMARY KEY,
  `id_vet` uuid NOT NULL,
  `id_animal` uuid NOT NULL,
  `data` date NOT NULL,
  `hora` time UNIQUE NOT NULL,
  `sintomas_obs` varchar(255) NOT NULL,
  `diagnosticos` varchar(255) NOT NULL
);

CREATE TABLE `tratamento` (
  `id` uuid PRIMARY KEY,
  `id_consulta` uuid NOT NULL,
  `orientacoes_especificas` text NOT NULL,
  `duracao` date NOT NULL,
  `instrucoes_uso` text NOT NULL
);

CREATE TABLE `receita` (
  `id` uuid PRIMARY KEY,
  `id_trat` uuid NOT NULL,
  `id_medicamento` uuid NOT NULL
);

CREATE TABLE `medicamento` (
  `id` uuid PRIMARY KEY,
  `nome` varchar(255) UNIQUE NOT NULL,
  `data_fab` date NOT NULL,
  `data_ven` date NOT NULL,
  `fabricante` varchar(255) NOT NULL
);

CREATE TABLE `vacina` (
  `id` uuid PRIMARY KEY,
  `id_vet` uudi NOT NULL,
  `id_pet` uuid NOT NULL,
  `id_medicamen` uuid NOT NULL,
  `nome_vac` varchar(255) UNIQUE NOT NULL,
  `fabricante` varchar(255) UNIQUE NOT NULL,
  `lote` varchar(255) NOT NULL,
  `validade` date NOT NULL
);

ALTER TABLE `animal` ADD FOREIGN KEY (`id_tutor`) REFERENCES `tutor` (`id`);

ALTER TABLE `consulta` ADD FOREIGN KEY (`id_vet`) REFERENCES `veterinario` (`id`);

ALTER TABLE `consulta` ADD FOREIGN KEY (`id_animal`) REFERENCES `animal` (`id`);

ALTER TABLE `tratamento` ADD FOREIGN KEY (`id_consulta`) REFERENCES `consulta` (`id`);

ALTER TABLE `receita` ADD FOREIGN KEY (`id_trat`) REFERENCES `tratamento` (`id`);

ALTER TABLE `receita` ADD FOREIGN KEY (`id_medicamento`) REFERENCES `medicamento` (`id`);

ALTER TABLE `vacina` ADD FOREIGN KEY (`id_vet`) REFERENCES `veterinario` (`id`);

ALTER TABLE `vacina` ADD FOREIGN KEY (`id_pet`) REFERENCES `animal` (`id`);

ALTER TABLE `vacina` ADD FOREIGN KEY (`id_medicamen`) REFERENCES `medicamento` (`id`);
