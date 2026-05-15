-- Infovet
-- Giovanni Pereira
-- Matheus Paulo
-- Marcus Vinicius

CREATE DATABASE infovet;
USE infovet; 

-- 2 - Criação da Estrutura (DDL)
CREATE TABLE telefone(
	id_telefone INT PRIMARY KEY NOT NULL AUTO_INCREMENT,	
	ddd VARCHAR(3),
	numero VARCHAR(9)
);


CREATE TABLE usuario(
	id_usuario BIGINT PRIMARY KEY NOT NULL AUTO_INCREMENT,
	nome VARCHAR(100),
	usuario VARCHAR(30),
	email VARCHAR(100),
	id_telefone INT,
	estado VARCHAR(100),
	cidade VARCHAR(100),
	pais VARCHAR(100),
	CONSTRAINT fk_usuario_telefone
		FOREIGN KEY (id_telefone) 
		REFERENCES telefone(id_telefone)
		ON DELETE CASCADE 
		ON UPDATE CASCADE 
);



CREATE TABLE dataset(
	id_dataset BIGINT PRIMARY KEY NOT NULL AUTO_INCREMENT,
	nome VARCHAR(100) NOT NULL,
	descricao VARCHAR(200)
);	

CREATE TABLE usuario_dataset (
	id_usuario BIGINT,
	id_dataset BIGINT,
	PRIMARY KEY (id_usuario, id_dataset),
	FOREIGN KEY (id_usuario) REFERENCES usuario(id_usuario) 	ON DELETE CASCADE ON UPDATE CASCADE,
	FOREIGN KEY (id_dataset) REFERENCES dataset(id_dataset) 	ON DELETE CASCADE ON UPDATE CASCADE
);


CREATE TABLE categoria(
	id_categoria BIGINT PRIMARY KEY NOT NULL AUTO_INCREMENT,
	nome VARCHAR(100) NOT NULL,
	descrição VARCHAR(200)
);

CREATE TABLE modelo (
	id_modelo BIGINT AUTO_INCREMENT PRIMARY KEY,
	nome VARCHAR(100),
	descricao VARCHAR(100)
);	
 
 
CREATE TABLE categoria_modelo (

	id_categoria BIGINT NOT NULL,
	id_modelo BIGINT NOT NULL,

	PRIMARY KEY (id_categoria, id_modelo),
	FOREIGN KEY (id_categoria) REFERENCES categoria(id_categoria) ON DELETE CASCADE ON UPDATE CASCADE,
	FOREIGN KEY (id_modelo) REFERENCES modelo(id_modelo) ON DELETE CASCADE ON UPDATE CASCADE	
);
 
CREATE TABLE dataset_categorias(
	id_dataset BIGINT,
	id_categoria BIGINT,
	PRIMARY KEY(id_dataset, id_categoria),
	FOREIGN KEY(id_dataset) REFERENCES dataset(id_dataset) ON DELETE CASCADE ON UPDATE CASCADE,
	FOREIGN KEY(id_categoria) REFERENCES categoria(id_categoria) ON DELETE CASCADE ON UPDATE CASCADE
);
 
CREATE TABLE arquivo(
	id_arquivo BIGINT PRIMARY KEY NOT NULL AUTO_INCREMENT,
	nome VARCHAR(100) NOT NULL,
	tipo VARCHAR(10) NOT NULL,
	caminho VARCHAR(300) NOT NULL
);

CREATE TABLE dataset_arquivos(
	id_dataset BIGINT,
	id_arquivo BIGINT,
	PRIMARY KEY(id_dataset, id_arquivo),
	FOREIGN KEY(id_dataset) REFERENCES dataset(id_dataset) ON DELETE CASCADE ON UPDATE CASCADE,
	FOREIGN KEY(id_arquivo) REFERENCES arquivo(id_arquivo) ON DELETE CASCADE ON UPDATE CASCADE
);



CREATE TABLE comentario(
	id_comentario BIGINT PRIMARY KEY NOT NULL AUTO_INCREMENT,
	id_usuario BIGINT NOT NULL,
	id_dataset BIGINT,
	id_modelo BIGINT,
	data_criacao DATE NOT NULL,
	mensagem VARCHAR(500) NOT NULL,
	
   FOREIGN KEY (id_usuario) REFERENCES usuario(id_usuario) ON DELETE CASCADE ON UPDATE CASCADE,
   FOREIGN KEY (id_dataset) REFERENCES dataset(id_dataset) ON DELETE CASCADE ON UPDATE CASCADE,
   FOREIGN KEY (id_modelo) REFERENCES modelo(id_modelo) ON DELETE CASCADE ON UPDATE CASCADE
        
);

CREATE TABLE comentario_dataset(
	id_comentario_dataset BIGINT PRIMARY KEY NOT NULL AUTO_INCREMENT,
	id_usuario BIGINT NOT NULL,
	id_dataset BIGINT NOT NULL,
	data_criacao DATE NOT NULL,
	mensagem VARCHAR(500) NOT NULL,
	
   FOREIGN KEY (id_usuario) REFERENCES usuario(id_usuario) ON DELETE CASCADE ON UPDATE CASCADE,
   FOREIGN KEY (id_dataset) REFERENCES dataset(id_dataset) ON DELETE CASCADE ON UPDATE CASCADE 
);

CREATE TABLE comentario_modelo(
	id_comentario_dataset BIGINT PRIMARY KEY NOT NULL AUTO_INCREMENT,
	id_usuario BIGINT NOT NULL,
	id_modelo BIGINT NOT NULL,
	data_criacao DATE NOT NULL,
	mensagem VARCHAR(500) NOT NULL,
	
   FOREIGN KEY (id_usuario) REFERENCES usuario(id_usuario) ON DELETE CASCADE ON UPDATE CASCADE,
   FOREIGN KEY (id_modelo) REFERENCES modelo(id_modelo) ON DELETE CASCADE ON UPDATE CASCADE  
);

-- 3 - Inserção de Dados (INSERT)
INSERT INTO telefone (ddd, numero) VALUES ('11','999111111');
INSERT INTO telefone (ddd, numero) VALUES ('11','988222222');
INSERT INTO telefone (ddd, numero) VALUES ('21','977333333');
INSERT INTO telefone (ddd, numero) VALUES ('31','966444444');
INSERT INTO telefone (ddd, numero) VALUES ('41','955555555');
INSERT INTO telefone (ddd, numero) VALUES ('51','944666666');
INSERT INTO telefone (ddd, numero) VALUES ('61','933777777');
INSERT INTO telefone (ddd, numero) VALUES ('71','922888888');
INSERT INTO telefone (ddd, numero) VALUES ('81','911999999');
INSERT INTO telefone (ddd, numero) VALUES ('91','900000000');

INSERT INTO usuario (nome,usuario,email,id_telefone,estado,cidade,pais)
VALUES ('Giovanni Abreu','giovanni','gio@email.com',1,'SP','São Paulo','Brasil');

INSERT INTO usuario (nome,usuario,email,id_telefone,estado,cidade,pais)
VALUES ('Ana Lima','analima','ana@email.com',2,'RJ','Rio de Janeiro','Brasil');

INSERT INTO usuario (nome,usuario,email,id_telefone,estado,cidade,pais)
VALUES ('Carlos Silva','carlos','carlos@email.com',3,'MG','Belo Horizonte','Brasil');

INSERT INTO usuario (nome,usuario,email,id_telefone,estado,cidade,pais)
VALUES ('Julia Rocha','julia','julia@email.com',4,'PR','Curitiba','Brasil');

INSERT INTO usuario (nome,usuario,email,id_telefone,estado,cidade,pais)
VALUES ('Pedro Souza','pedro','pedro@email.com',5,'RS','Porto Alegre','Brasil');

INSERT INTO dataset (nome,descricao) VALUES
('Doenças Caninas','Dataset sobre doenças em cães'),
('Doenças Felinas','Dados clínicos de gatos'),
('Vacinação Animal','Histórico de vacinação'),
('Parasitas Veterinários','Parasitas comuns em animais'),
('Exames Clínicos','Resultados laboratoriais'),
('Tumores Animais','Dados de oncologia veterinária'),
('Alimentação Animal','Nutrição e dieta'),
('Raças de Cachorro','Dados sobre raças'),
('Raças de Gato','Dados sobre felinos'),
('Cirurgias Veterinárias','Procedimentos cirúrgicos');

INSERT INTO categoria (nome,descrição) VALUES
('Doenças','Dados de doenças veterinárias'),
('Vacinação','Controle de vacinas'),
('Nutrição','Alimentação animal'),
('Raças','Informações de raça'),
('Cirurgia','Procedimentos cirúrgicos'),
('Parasitas','Estudo de parasitas'),
('Oncologia','Câncer em animais'),
('Exames','Diagnósticos clínicos'),
('Comportamento','Dados comportamentais'),
('Genética','Estudos genéticos');

INSERT INTO modelo (nome,descricao) VALUES
('Modelo Diagnóstico','IA para diagnóstico'),
('Modelo Previsão','Previsão de doenças'),
('Modelo Nutrição','Recomendação alimentar'),
('Modelo Raças','Classificação de raça'),
('Modelo Cirurgia','Previsão cirúrgica'),
('Modelo Parasitas','Detecção de parasitas'),
('Modelo Oncologia','Diagnóstico de tumores'),
('Modelo Exames','Interpretação de exames'),
('Modelo Genética','Análise genética'),
('Modelo Comportamento','Análise comportamental');

INSERT INTO usuario_dataset (id_usuario, id_dataset) VALUES (1,1);
INSERT INTO usuario_dataset (id_usuario, id_dataset) VALUES (1,2);
INSERT INTO usuario_dataset (id_usuario, id_dataset) VALUES (2,1);
INSERT INTO usuario_dataset (id_usuario, id_dataset) VALUES (3,3);
INSERT INTO usuario_dataset (id_usuario, id_dataset) VALUES (4,2);

-- 4 - Atualização de Dados (UPDATE)
UPDATE usuario
SET cidade='Ferraz de Vasconcelos'
WHERE usuario='giovanni';

UPDATE dataset
SET descricao='Dataset atualizado sobre doenças em cães'
WHERE nome='Doenças Caninas';

UPDATE categoria
SET nome='Doenças Veterinárias'
WHERE id_categoria=1;

UPDATE modelo
SET descricao='Modelo IA para diagnóstico clínico'
WHERE nome='Modelo Diagnóstico';

UPDATE usuario
SET cidade='São Paulo'
WHERE usuario='pedro';


-- 5 - Remoção de Dados (DELETE)
DELETE FROM comentario
WHERE id_comentario=1;
DELETE FROM usuario_dataset
WHERE id_usuario=3;
DELETE FROM dataset_categorias
WHERE id_categoria=2;
DELETE FROM modelo
WHERE nome='Modelo Genética';
DELETE FROM telefone
WHERE id_telefone=10;

-- 6 - Consultas com INNER JOIN
-- Usuario e seu telefone
SELECT 
    u.nome,
    u.usuario,
    u.email,
    t.ddd,
    t.numero
FROM usuario u
INNER JOIN telefone t
ON u.id_telefone = t.id_telefone;


-- Usuario e dataset
SELECT 
    u.nome AS usuario,
    d.nome AS dataset
FROM usuario u
INNER JOIN usuario_dataset ud 
ON u.id_usuario = ud.id_usuario
INNER JOIN dataset d 
ON ud.id_dataset = d.id_dataset;

-- Dataset e categoria
SELECT 
    d.nome AS dataset,
    c.nome AS categoria
FROM dataset d
INNER JOIN dataset_categorias dc
ON d.id_dataset = dc.id_dataset
INNER JOIN categoria c
ON dc.id_categoria = c.id_categoria;


-- Categoria e modelo
SELECT 
    c.nome AS categoria,
    m.nome AS modelo
FROM categoria c
INNER JOIN categoria_modelo cm
ON c.id_categoria = cm.id_categoria
INNER JOIN modelo m
ON cm.id_modelo = m.id_modelo;


-- Comentario, usuario e dataset
SELECT 
    u.nome AS usuario,
    d.nome AS dataset,
    c.mensagem,
    c.data_criacao
FROM comentario c
INNER JOIN usuario u
ON c.id_usuario = u.id_usuario
INNER JOIN dataset d
ON c.id_dataset = d.id_dataset;


-- 7 - Criação de Views a partir das Junções
-- View usuario e telefone
CREATE VIEW vw_usuario_telefone AS
SELECT 
    u.nome,
    u.usuario,
    t.ddd,
    t.numero
FROM usuario u
INNER JOIN telefone t
ON u.id_telefone = t.id_telefone;


-- View usuario e dataset
CREATE VIEW vw_usuario_dataset AS
SELECT 
    u.nome AS usuario,
    d.nome AS dataset
FROM usuario u
INNER JOIN usuario_dataset ud
ON u.id_usuario = ud.id_usuario
INNER JOIN dataset d
ON ud.id_dataset = d.id_dataset;


-- View dataset e categoria
CREATE VIEW vw_dataset_categoria AS
SELECT 
    d.nome AS dataset,
    c.nome AS categoria
FROM dataset d
INNER JOIN dataset_categorias dc
ON d.id_dataset = dc.id_dataset
INNER JOIN categoria c
ON dc.id_categoria = c.id_categoria;


-- View categoria e modelo
CREATE VIEW vw_categoria_modelo AS
SELECT 
    c.nome AS categoria,
    m.nome AS modelo
FROM categoria c
INNER JOIN categoria_modelo cm
ON c.id_categoria = cm.id_categoria
INNER JOIN modelo m
ON cm.id_modelo = m.id_modelo;


-- View comentarios e dataset
CREATE VIEW vw_comentarios_dataset AS
SELECT 
    u.nome AS usuario,
    d.nome AS dataset,
    c.mensagem,
    c.data_criacao
FROM comentario c
INNER JOIN usuario u
ON c.id_usuario = u.id_usuario
INNER JOIN dataset d
ON c.id_dataset = d.id_dataset;

-- 8 - Consultas a partir das Views

-- Com COUNT
SELECT usuario, 
		COUNT(dataset) AS total_datasets
FROM vw_usuario_dataset
GROUP BY usuario
ORDER BY total_datasets DESC; 

-- Com MAX, MIN e AVG
SELECT
MIN(LENGTH(mensagem)) AS menor_comentario,
MAX(LENGTH(mensagem)) AS maior_comentario,
AVG(LENGTH(mensagem)) AS media_comentario
FROM vw_comentarios_dataset;


-- inserts pra testar o select acima
INSERT INTO comentario(id_comentario, id_usuario, id_dataset, data_criacao, mensagem) 
VALUES (1, 1, 1, "2026-05-15", "Muito bom esse dataset")
INSERT INTO comentario(id_comentario, id_usuario, id_dataset, data_criacao, mensagem) 
VALUES (2, 1, 2, "2026-05-15", "Muito bom esse dataset tambem")


-- Com IN
SELECT * FROM vw_usuario_telefone
WHERE ddd IN (11, 21)

-- Com BETWEEN
SELECT dataset FROM vw_comentarios_dataset
WHERE data_criacao BETWEEN "2026-01-01" AND "2027-01-01";

-- Com SUM
SELECT usuario, SUM(LENGTH(mensagem)) AS total_caracteres_digitados
FROM vw_comentarios_dataset
GROUP BY usuario;

-- 9 - Consultas com Subquery (SELECT dentro de SELECT)
