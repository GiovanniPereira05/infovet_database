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
VALUES (1, 1, 1, "2026-05-15", "Muito bom esse dataset");
INSERT INTO comentario(id_comentario, id_usuario, id_dataset, data_criacao, mensagem) 
VALUES (2, 1, 2, "2026-05-15", "Muito bom esse dataset tambem");


-- Com IN
SELECT * FROM vw_usuario_telefone
WHERE ddd IN (11, 21);

-- Com BETWEEN
SELECT dataset FROM vw_comentarios_dataset
WHERE data_criacao BETWEEN "2026-01-01" AND "2027-01-01";

-- Com SUM
SELECT usuario, SUM(LENGTH(mensagem)) AS total_caracteres_digitados
FROM vw_comentarios_dataset
GROUP BY usuario;

-- 9 - Consultas com Subquery (SELECT dentro de SELECT)


-- Select para ver todos os usuarios que estão ligados a algum dataset
SELECT nome, email 
FROM usuario 
WHERE id_usuario IN (
    SELECT DISTINCT id_usuario 
    FROM usuario_dataset
);


-- insert para testar o select abaixo
INSERT categoria_modelo VALUES (1,1);

-- Select para nome e descrição dos modelos com a categoria doenças veterinarias
SELECT nome, descricao 
FROM modelo 
WHERE id_modelo IN (
    SELECT id_modelo 
    FROM categoria_modelo 
    WHERE id_categoria = (
        SELECT id_categoria 
        FROM categoria 
        WHERE nome = 'Doenças Veterinárias'
    )
);

-- Select para ver o comentário mais recente
SELECT id_usuario, mensagem, data_criacao
FROM comentario c1
WHERE data_criacao = (
    SELECT MAX(data_criacao) 
    FROM comentario c2 
    WHERE c2.id_usuario = c1.id_usuario
);


-- Select para ver o total de datasets de cada usuario
SELECT 
    nome, 
    (SELECT COUNT(*) 
     FROM usuario_dataset ud 
     WHERE ud.id_usuario = u.id_usuario) AS total_datasets
FROM usuario u;

-- Select para ver os datasets que não possuem arquivos
SELECT nome, descricao 
FROM dataset 
WHERE id_dataset NOT IN (
    SELECT id_dataset 
    FROM dataset_arquivos
);

-- 10 - Criação de Índices (INDEX)

CREATE INDEX idx_usuario_email ON usuario(email);
CREATE INDEX idx_dataset_nome ON dataset(nome);
CREATE INDEX idx_dataset_descricao ON dataset(descricao);
CREATE INDEX idx_usuario_localizacao ON usuario(estado, cidade);
CREATE INDEX idx_comentario_data ON comentario(data_criacao);

-- 11 - Procedures

-- Procedure para verificar os datasets que mais são comentados de cima pra baixo
DELIMITER //

CREATE PROCEDURE proc_datasets_populares()
BEGIN
    SELECT 
        d.nome, 
        COUNT(c.id_comentario) AS total_comentarios
    FROM dataset d
    LEFT JOIN comentario c ON d.id_dataset = c.id_dataset
    GROUP BY d.id_dataset
    ORDER BY total_comentarios DESC
    LIMIT 5;
END //

DELIMITER ;

CALL proc_datasets_populares;





-- Procedure para verificar os dados do usuario pelo nick de usuario 
DELIMITER //

CREATE PROCEDURE proc_perfil_usuario(IN p_usuario VARCHAR(30))
BEGIN
    SELECT nome, email, estado, cidade 
    FROM usuario 
    WHERE usuario = p_usuario;
END //

DELIMITER ;

CALL proc_perfil_usuario("Giovanni");





-- Procedure para verificar os arquivos que são do tipo escrito
DELIMITER //

CREATE PROCEDURE proc_arquivos_por_tipo(IN p_tipo VARCHAR(10))
BEGIN
    SELECT nome, caminho 
    FROM arquivo 
    WHERE tipo = p_tipo;
END //

DELIMITER ;

INSERT INTO arquivo (nome, tipo, caminho) 
VALUES ('Relatório de Vacinação', '.json', 'drive/docs/vacinas_2024.pdf');


CALL proc_arquivos_por_tipo(".json");





-- Procedure para verificar os telefones de um certo DDD
DELIMITER //

CREATE PROCEDURE proc_buscar_por_ddd(IN p_ddd VARCHAR(3))
BEGIN
    SELECT * FROM telefone WHERE ddd = p_ddd;
END //

DELIMITER ;

CALL proc_buscar_por_ddd(11);


-- Procedure para buscar os usuarios que não moram no brasil
DELIMITER //

CREATE PROCEDURE proc_buscar_internacional()
BEGIN
	SELECT * FROM usuario WHERE pais != "Brasil";
END //

DELIMITER ;

INSERT INTO usuario (nome, usuario, email, id_telefone, estado, cidade, pais)
VALUES ("Derek", "The Rek", "Derek@gmail.com", 7, "FL", "Orlando", "EUA");

CALL proc_buscar_internacional();








-- 12 - Funções

-- Função que valida e formata o telefone
DELIMITER //

CREATE FUNCTION fn_format_tel(p_ddd VARCHAR(3), p_numero VARCHAR(9))
RETURNS VARCHAR(15)
DETERMINISTIC
BEGIN
    SET p_ddd = TRIM(p_ddd);
    SET p_numero = TRIM(p_numero);
    
    IF p_ddd REGEXP '^[0-9]{2}$' AND p_numero REGEXP '^[0-9]{9}$' THEN
        RETURN CONCAT('(', p_ddd, ') ', SUBSTRING(p_numero, 1, 5), '-', SUBSTRING(p_numero, 6, 4));
    ELSE
        RETURN NULL;
    END IF;
END //

DELIMITER ;


-- Função pra padronizar a extensão do arquivo Ex: .csv -> CSV
DELIMITER //

CREATE FUNCTION fn_padroniza_extensao(p_tipo VARCHAR(10))
RETURNS VARCHAR(10)
DETERMINISTIC
BEGIN
    IF LEFT(p_tipo, 1) = '.' THEN
        RETURN UPPER(SUBSTRING(p_tipo, 2));
    ELSE
        RETURN UPPER(p_tipo);
    END IF;
END //

DELIMITER ;


-- Função que retorna a quantidade de datasets que o usuario tem
DELIMITER //

CREATE FUNCTION fn_total_datasets_usuario(p_id_usuario BIGINT)
RETURNS INT
READS SQL DATA
BEGIN
    DECLARE v_total INT;
    SELECT COUNT(*) INTO v_total 
    FROM usuario_dataset 
    WHERE id_usuario = p_id_usuario;
    RETURN v_total;
END //

DELIMITER ;


--  Função que retorna a quantidade de comentários que um dataset possui
DELIMITER //
CREATE FUNCTION fn_total_comentarios_dataset(p_id_dataset BIGINT)
RETURNS INT
READS SQL DATA
BEGIN
    DECLARE v_total INT;
    SELECT COUNT(*) INTO v_total 
    FROM comentario 
    WHERE id_dataset = p_id_dataset;
    RETURN v_total;
END //
DELIMITER ;


-- Função que retorna a quantidade de arquivos estão associados aquele dataset
DELIMITER //
CREATE FUNCTION fn_total_arquivos_dataset(p_id_dataset BIGINT)
RETURNS INT
READS SQL DATA
BEGIN
    DECLARE v_total INT;
    SELECT COUNT(*) INTO v_total 
    FROM dataset_arquivos 
    WHERE id_dataset = p_id_dataset;
    RETURN v_total;
END //
DELIMITER ;




-- 13 - Triggers

-- Trigger para colocar automatico a data no comentário se n colocar
DELIMITER // 

CREATE TRIGGER trg__data_comentario
BEFORE INSERT ON comentario_dataset
FOR EACH ROW
BEGIN
    IF NEW.data_criacao IS NULL OR NEW.data_criacao = '0000-00-00' THEN
        SET NEW.data_criacao = CURDATE();
    END IF;
END //

DELIMITER ;



-- Trigger para validar se o email tem @
DELIMITER //

CREATE TRIGGER trg_valida_email
BEFORE INSERT ON usuario
FOR EACH ROW
BEGIN
    IF NEW.email NOT LIKE '%@%' THEN
        SIGNAL SQLSTATE '45000' 
        SET MESSAGE_TEXT = 'Erro: O formato do e-mail inserido é inválido.';
    END IF;
END //

DELIMITER ;



-- Trigger que verifica se está tentando comentar um link
DELIMITER //

CREATE TRIGGER trg_modera_conteudo_comentario
BEFORE INSERT ON comentario
FOR EACH ROW
BEGIN
    IF NEW.mensagem LIKE '%http%' OR NEW.mensagem LIKE '%www.%' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Erro: Não é permitido inserir links ou URLs nos comentários.';
    END IF;
END //

DELIMITER ;


-- Trigger que verifica se o ddd internacional tem tamanho 2 ou não
DELIMITER //

CREATE TRIGGER trg_valida_telefone_internacional
BEFORE INSERT ON usuario
FOR EACH ROW
BEGIN
    DECLARE v_ddd VARCHAR(3);
    
    SELECT ddd INTO v_ddd 
    FROM telefone 
    WHERE id_telefone = NEW.id_telefone;
    
    IF NEW.pais <> 'Brasil' AND LENGTH(v_ddd) <= 2 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Erro: Usuários internacionais devem possuir um formato de telefone/DDI compatível.';
    END IF;
END //

DELIMITER ;


-- Trigger que valida o nickname do usuario não podendo ser curto demais nem ter espaço
DELIMITER //

CREATE TRIGGER trg_valida_usuario
BEFORE INSERT ON usuario
FOR EACH ROW
BEGIN
    -- Verifica tamanho mínimo e espaços
    IF LENGTH(NEW.usuario) < 4 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Erro: O nome de usuário (login) deve ter pelo menos 4 caracteres.';
    ELSEIF NEW.usuario LIKE '% %' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Erro: O nome de usuário não pode conter espaços.';
    END IF;
END //

DELIMITER ;



-- 14 - Triggers que chamam Funções ou Procedures

-- Trigger que chama a função de validar e formatar telefone
DELIMITER //

CREATE TRIGGER trg_formata_telefone
BEFORE INSERT ON telefone
FOR EACH ROW
BEGIN
    IF fn_format_tel(NEW.ddd, NEW.numero) IS NULL THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Erro: DDD deve ter 2 dígitos e número deve ter 9 dígitos numéricos.';
    END IF;
END //

DELIMITER ;


-- Trigger que chama a função de padronizar extensão do arquivo
DELIMITER //

CREATE TRIGGER trg_padroniza_extensao
BEFORE INSERT ON arquivo
FOR EACH ROW
BEGIN
    SET NEW.tipo = fn_padroniza_extensao(NEW.tipo);
END //

DELIMITER ;


-- Trigger que chama a função que retorna a quantidade de datasets que o usuario tem e verifica se já não atingiu o maximo permitido
DELIMITER //

CREATE TRIGGER trg_limite_datasets
BEFORE INSERT ON usuario_dataset
FOR EACH ROW
BEGIN
    IF fn_total_datasets_usuario(NEW.id_usuario) >= 1000 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Erro: Este usuário atingiu o limite máximo de datasets permitidos.';
    END IF;
END //

DELIMITER ;


-- Trigger que chama a função que retorna a quantidade de arquivos num dataset e verifica se não atingiu um limite estipulado 
DELIMITER //
CREATE TRIGGER trg_limite_arquivos_dataset
BEFORE INSERT ON dataset_arquivos
FOR EACH ROW
BEGIN
    IF fn_total_arquivos_dataset(NEW.id_dataset) >= 100 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Erro: Este dataset já atingiu o limite máximo de 100 arquivos associados.';
    END IF;
END //
DELIMITER ;

-- Trigger que valida se o dataset associado ao novo comentário já não passou do limite aceitável usando a função 'fn_total_comentarios_dataset'
DELIMITER //
CREATE TRIGGER trg_limite_comentarios_dataset
BEFORE INSERT ON comentario
FOR EACH ROW
BEGIN
    IF fn_total_comentarios_dataset(NEW.id_dataset) >= 5000 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Erro: Esta base de dados atingiu o limite máximo de 5000 comentários.';
    END IF;
END //
DELIMITER ;

-- 15 - Transações

START TRANSACTION;

INSERT INTO telefone (ddd, numero) 
VALUES ('11', '912345678');

SET @ultimo_tel = LAST_INSERT_ID();

INSERT INTO usuario (nome, usuario, email, id_telefone, estado, cidade, pais)
VALUES ('Marcos Vinicius', 'marcosv', 'marcos@email.com', @ultimo_tel, 'SP', 'São Paulo', 'Brasil');

COMMIT;



START TRANSACTION;

INSERT INTO dataset (nome, descricao)
VALUES ('Doenças Aviárias', 'Dados clínicos de aves domésticas');

SET @ultimo_dataset = LAST_INSERT_ID();

INSERT INTO usuario_dataset (id_usuario, id_dataset)
VALUES (1, @ultimo_dataset);

COMMIT;



START TRANSACTION;

INSERT INTO comentario (
    id_usuario,
    id_dataset,
    data_criacao,
    mensagem
)
VALUES (
    1,
    1,
    CURDATE(),
    'Dataset muito útil para pesquisas veterinárias.'
);

COMMIT;



START TRANSACTION;

INSERT INTO arquivo (nome, tipo, caminho)
VALUES ('Base_Aves', '.csv', 'datasets/aves/base_aves.csv');

SET @ultimo_arquivo = LAST_INSERT_ID();

INSERT INTO dataset_arquivos (id_dataset, id_arquivo)
VALUES (1, @ultimo_arquivo);

COMMIT;



START TRANSACTION;

INSERT INTO categoria (nome, descrição)
VALUES ('Dermatologia', 'Doenças e tratamentos dermatológicos');

SET @ultima_categoria = LAST_INSERT_ID();

INSERT INTO categoria_modelo (id_categoria, id_modelo)
VALUES (@ultima_categoria, 1);

COMMIT;

/*
-- 16 - Backups do Banco de Dados

-- Backups pra fazer no terminal
Backup 1 - Backup Completo do banco
mysqldump -u root infovet > C:\Users\aluno\Downloads\testeBackups\backup_completo_infovet.sql


-- Backup 2 - Backup apenas da estrutura (sem registros)
mysqldump -u root --no-data infovet > C:\Users\aluno\Downloads\testeBackups\backup_estrutura_infovet.sql


-- Backup 3 - Backup apenas dos dados (sem CREATE TABLE)
mysqldump -u root --no-create-info infovet > C:\Users\aluno\Downloads\testeBackups\backup_dados_infovet.sql


-- Backup 4 - Backup Parcial de tabelas específicas
mysqldump -u root infovet usuario telefone dataset > C:\Users\aluno\Downloads\testeBackups\backup_parcial_usuarios_datasets.sql


-- Backup 5 - Backup Parcial de comentários
mysqldump -u root infovet comentario comentario_dataset comentario_modelo > C:\Users\aluno\Downloads\testeBackups\backup_comentarios.sql
*/
