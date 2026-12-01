CREATE DATABASE Itai;

USE itai;

CREATE TABLE tb_clientes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE
) ENGINE=InnoDB;

CREATE TABLE tb_contas (
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente INT NOT NULL,
    numero_conta VARCHAR(20) NOT NULL UNIQUE,
    agencia VARCHAR(10) NOT NULL,
    saldo DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (id_cliente) REFERENCES tb_clientes(id)
);

CREATE TABLE tb_movimentacoes (
    id_movimentacao INT AUTO_INCREMENT PRIMARY KEY,
    id_contas INT NOT NULL,
    tipo VARCHAR(20) NOT NULL,
    valor DECIMAL(10,2) NOT NULL,
    data_movimentacao DATE,
    FOREIGN KEY (id_contas) REFERENCES tb_contas(id)
) ENGINE=InnoDB;

INSERT INTO tb_clientes (nome, email)
VALUES
('Ana Maria', 'anamaria@gmail.com'),
('Carlos Alexandre ', 'carlosalexandre@exemplo.com'),
('Guilherme Rodrigues', 'guilhermerodrigues@gmail.com'),
('Ana Beatriz Silva', 'anabeatriz@gmail.com'),
('Pedro Henrique Costa', 'pedrohenrique@gmail.com'),
('Mariana Oliveira', 'marianaoliveira@gmail.com'),
('Lucas Fernandes', 'lucasfernandes@gmail.com'),
('Juliana Santos', 'julianasantos@gmail.com'),
('Gabriel Rodrigues', 'gabrielrodrigues@gmail.com'),
('Camila Almeida', 'camilaalmeida@gmail.com'),
('Rafael Martins', 'rafaelmartins@gmail.com'),
('Beatriz Carvalho', 'beatrizcarvalho@gmail.com'),
('Matheus Lima', 'matheuslima@gmail.com'),
('Larissa Souza', 'larissasouza@gmail.com'),
('Felipe Gomes', 'felipegomes@gmail.com'),
('Isabela Ribeiro', 'isabelaribeiro@gmail.com'),
('Bruno Ferreira', 'brunoferreira@gmail.com'),
('Amanda Costa', 'amandacosta@gmail.com'),
('Thiago Barbosa', 'thiagobarbosa@gmail.com'),
('Leticia Pereira', 'leticiapereira@gmail.com'),
('Vinicius Rocha', 'viniciusrocha@gmail.com'),
('Carolina Mendes', 'carolinamendes@gmail.com'),
('Eduardo Nunes', 'eduardonunes@gmail.com'),
('Sofia Moreira', 'sofiamoreira@gmail.com'),
('Gustavo Castro', 'gustavocastro@gmail.com'),
('Manuela Dias', 'manueladias@gmail.com'),
('Leonardo Cardoso', 'leonardocardoso@gmail.com'),
('Clara Monteiro', 'claramonteiro@gmail.com'),
('Daniel Teixeira', 'danielteixeira@gmail.com'),
('Nicole Araujo', 'nicolearaujo@gmail.com'),
('Rodrigo Correia', 'rodrigocorreia@gmail.com'),
('Luiza Batista', 'luizabatista@gmail.com'),
('Samuel Mendes', 'samuelmendes@gmail.com'),
('Isadora Freitas', 'isadorafreitas@gmail.com'),
('Caio Vieira', 'caiovieira@gmail.com'),
('Helena Machado', 'helenamachado@gmail.com'),
('Enzo Lopes', 'enzolopes@gmail.com'),
('Valentina Ramos', 'valentinaramos@gmail.com'),
('Murilo Carvalho', 'muriloc@gmail.com'),
('Yasmin Barbosa', 'yasminbarbosa@gmail.com'),
('Otavio Melo', 'otaviomelo@gmail.com'),
('Rebeca Andrade', 'rebecaandrade@gmail.com'),
('Igor Campos', 'igorcampos@gmail.com'),
('Alice Fonseca', 'alicefonseca@gmail.com'),
('Pablo Moreira', 'pablomoreira@gmail.com'),
('Melissa Cunha', 'melissacunha@gmail.com'),
('Diego Tavares', 'diegotavares@gmail.com'),
('Laura Pires', 'laurapires@gmail.com'),
('Arthur Reis', 'arthurreis@gmail.com'),
('Emanuel Oliveira', 'emanueloliveira@gmail.com'),
('Bianca Farias', 'biancafarias@gmail.com'),
('Nicolas Moura', 'nicolasmoura@gmail.com'),
('Gabriela Neves', 'gabrielaneves@gmail.com'),
('André Carvalho', 'andrecarvalho@gmail.com'),
('Livia Martins', 'liviamartins@gmail.com'),
('Heitor Souza', 'heitorsouza@gmail.com'),
('Maria Eduarda', 'mariaeduarda@gmail.com'),
('Davi Goncalves', 'davigoncalves@gmail.com'),
('Esther Ribeiro', 'estherribeiro@gmail.com'),
('Renan Almeida', 'renanalmeida@gmail.com'),
('Cecilia Santos', 'ceciliasantos@gmail.com'),
('Alexandre Pinto', 'alexandrepinto@gmail.com'),
('Maitê Costa', 'maitecosta@gmail.com'),
('Breno Silva', 'brenosilva@gmail.com'),
('Fernanda Lopes', 'fernandalopes@gmail.com'),
('Joao Pedro', 'joaopedro@gmail.com'),
('Nicole Martins', 'nicolemartins@gmail.com'),
('Marcos Vinicius', 'marcosvinicius@gmail.com'),
('Patricia Gomes', 'patriciagomes@gmail.com'),
('Vitor Hugo', 'vitorhugo@gmail.com'),
('Rafaela Dias', 'rafaeladias@gmail.com'),
('Caua Ferreira', 'cauaferreira@gmail.com'),
('Daniela Rocha', 'danielarocha@gmail.com'),
('Antonio Melo', 'antoniomelo@gmail.com'),
('Priscila Castro', 'priscilacastro@gmail.com'),
('Luiz Felipe', 'luizfelipe@gmail.com'),
('Sabrina Nunes', 'sabrinanunes@gmail.com'),
('Fernando Reis', 'fernandoreis@gmail.com'),
('Tais Monteiro', 'taismonteiro@gmail.com'),
('Ricardo Barbosa', 'ricardobarbosa@gmail.com'),
('Aline Cardoso', 'alinecardoso@gmail.com'),
('Jose Henrique', 'josehenrique@gmail.com'),
('Mirela Vieira', 'mirelavieira@gmail.com'),
('Paulo Roberto', 'pauloroberto@gmail.com'),
('Bruna Machado', 'brunamachado@gmail.com'),
('Cintia Ramos', 'cintiaramos@gmail.com'),
('Marcelo Tavares', 'marcelotavares@gmail.com'),
('Debora Pires', 'deborapires@gmail.com'),
('Alex Sandro', 'alexsandro@gmail.com'),
('Elisa Moura', 'elisamoura@gmail.com'),
('Roberto Cunha', 'robertocunha@gmail.com'),
('Vanessa Fonseca', 'vanessafonseca@gmail.com'),
('Cristiano Lopes', 'cristianolopes@gmail.com'),
('Monica Andrade', 'monicaandrade@gmail.com'),
('Douglas Freitas', 'douglasfreitas@gmail.com'),
('Raquel Batista', 'raquelbatista@gmail.com'),
('Sergio Teixeira', 'sergioteixeira@gmail.com'),
('Nathalia Melo', 'nathaliamelo@gmail.com'),
('Fabio Correia', 'fabiocorreia@gmail.com'),
('Talita Ramos', 'talitaramos@gmail.com'),
('Wesley Dias', 'wesleydias@gmail.com'),
('Cristina Araujo', 'cristinaaraujo@gmail.com'),
('Jonathan Vieira', 'jonathanvieira@gmail.com'),
('Elaine Pereira', 'elainepereira@gmail.com');

INSERT INTO tb_contas (id_cliente, numero_conta, agencia, saldo)
VALUES
(1, '100115', '0001', 500.00),
(2, '100116', '0001', 500.00),
(3, '100117', '0001', 500.00),
(4, '100118', '0001', 500.00),
(5, '100119', '0001', 500.00),
(6, '100120', '0001', 500.00),
(7, '100121', '0001', 500.00),
(8, '100122', '0001', 500.00),
(9, '100123', '0001', 500.00),
(10, '100124', '0001', 500.00),
(11, '100125', '0001', 500.00),
(12, '100126', '0001', 500.00),
(13, '100127', '0001', 500.00),
(14, '100128', '0001', 500.00),
(15, '100129', '0001', 500.00),
(16, '100130', '0001', 500.00),
(17, '100131', '0001', 500.00),
(18, '100132', '0001', 500.00),
(19, '100133', '0001', 500.00),
(20, '100134', '0001', 500.00),
(21, '100135', '0001', 500.00),
(22, '100136', '0001', 500.00),
(23, '100137', '0001', 500.00),
(24, '100138', '0001', 500.00),
(25, '100139', '0001', 500.00),
(26, '100140', '0001', 500.00),
(27, '100141', '0001', 500.00),
(28, '100142', '0001', 500.00),
(29, '100143', '0001', 500.00),
(30, '100144', '0001', 500.00),
(31, '100145', '0001', 500.00),
(32, '100146', '0001', 500.00),
(33, '100147', '0001', 500.00),
(34, '100148', '0001', 500.00),
(35, '100149', '0001', 500.00),
(36, '100150', '0001', 500.00),
(37, '100151', '0001', 500.00),
(38, '100152', '0001', 500.00),
(39, '100153', '0001', 500.00),
(40, '100154', '0001', 500.00),
(41, '100155', '0001', 500.00),
(42, '100156', '0001', 500.00),
(43, '100157', '0001', 500.00),
(44, '100158', '0001', 500.00),
(45, '100159', '0001', 500.00),
(46, '100160', '0001', 500.00),
(47, '100161', '0001', 500.00),
(48, '100162', '0001', 500.00),
(49, '100163', '0001', 500.00),
(50, '100164', '0001', 500.00),
(51, '100165', '0001', 500.00),
(52, '100166', '0001', 500.00),
(53, '100167', '0001', 500.00),
(54, '100168', '0001', 500.00),
(55, '100169', '0001', 500.00),
(56, '100170', '0001', 500.00),
(57, '100171', '0001', 500.00),
(58, '100172', '0001', 500.00),
(59, '100173', '0001', 500.00),
(60, '100174', '0001', 500.00),
(61, '100175', '0001', 500.00),
(62, '100176', '0001', 500.00),
(63, '100177', '0001', 500.00),
(64, '100178', '0001', 500.00),
(65, '100179', '0001', 500.00),
(66, '100180', '0001', 500.00),
(67, '100181', '0001', 500.00),
(68, '100182', '0001', 500.00),
(69, '100183', '0001', 500.00),
(70, '100184', '0001', 500.00),
(71, '100185', '0001', 500.00),
(72, '100186', '0001', 500.00),
(73, '100187', '0001', 500.00),
(74, '100188', '0001', 500.00),
(75, '100189', '0001', 500.00),
(76, '100190', '0001', 500.00),
(77, '100191', '0001', 500.00),
(78, '100192', '0001', 500.00),
(79, '100193', '0001', 500.00),
(80, '100194', '0001', 500.00),
(81, '100195', '0001', 500.00),
(82, '100196', '0001', 500.00),
(83, '100197', '0001', 500.00),
(84, '100198', '0001', 500.00),
(85, '100199', '0001', 500.00),
(86, '100200', '0001', 500.00),
(87, '100201', '0001', 500.00),
(88, '100202', '0001', 500.00),
(89, '100203', '0001', 500.00),
(90, '100204', '0001', 500.00),
(91, '100205', '0001', 500.00),
(92, '100206', '0001', 500.00),
(93, '100207', '0001', 500.00),
(94, '100208', '0001', 500.00),
(95, '100209', '0001', 500.00),
(96, '100210', '0001', 500.00),
(97, '100211', '0001', 500.00),
(98, '100212', '0001', 500.00),
(99, '100213', '0001', 500.00),
(100, '100214', '0001', 500.00),
(101, '100215', '0001', 500.00),
(102, '100216', '0001', 500.00),
(103, '100217', '0001', 500.00),
(104, '100218', '0001', 500.00);

INSERT INTO tb_movimentacoes (id_contas, tipo, valor)
VALUES
(1, 'DEPOSITO', 1500.00),
(2, 'DEPOSITO', 800.00),
(3, 'SAQUE', 250.00),
(4, 'PIX', 120.00),
(5, 'DEPOSITO', 2300.00),
(6, 'SAQUE', 500.00),
(7, 'PIX', 75.50),
(8, 'DEPOSITO', 950.00),
(9, 'SAQUE', 100.00),
(10, 'PIX', 350.00),
(11, 'DEPOSITO', 1800.00),
(12, 'SAQUE', 420.00),
(13, 'PIX', 200.00),
(14, 'DEPOSITO', 3000.00),
(15, 'SAQUE', 150.00),
(16, 'PIX', 90.00),
(17, 'DEPOSITO', 650.00),
(18, 'SAQUE', 300.00),
(19, 'PIX', 450.00),
(20, 'DEPOSITO', 1200.00),
(21, 'SAQUE', 80.00),
(22, 'PIX', 175.00),
(23, 'DEPOSITO', 2700.00),
(24, 'SAQUE', 600.00),
(25, 'PIX', 50.00),
(26, 'DEPOSITO', 900.00),
(27, 'SAQUE', 350.00),
(28, 'PIX', 220.00),
(29, 'DEPOSITO', 4000.00),
(30, 'SAQUE', 180.00);

-- consultas

SELECT * FROM tb_movimentacoes;
SELECT * FROM tb_clientes;
SELECT * FROM tb_contas;

SELECT id, id_cliente, numero_conta
FROM tb_contas;

-- consultar junto com os nomes
SELECT
    tb_clientes.nome,
    tb_contas.numero_conta,
    tb_contas.agencia,
    tb_contas.saldo
FROM tb_clientes
INNER JOIN tb_contas
    ON tb_clientes.id = tb_contas.id_cliente;

-- exemplo ROLLBACK
START TRANSACTION;

UPDATE tb_contas
SET saldo = saldo + 500.00
WHERE id = 0001;

ROLLBACK;

-- exemplo COMMIT

INSERT INTO tb_movimentacoes
(id_contas, tipo, valor, data_movimentacao)
VALUES
(0001, 'DEPOSITO', 500.00, CURRENT_DATE);

COMMIT;

-- exemplo ROLLBACK.2
START TRANSACTION;

UPDATE tb_contas
SET saldo = saldo - 200.00
WHERE id = 0002;

ROLLBACK;

-- TRIGGERS, gerar registro e alteração de produtos

CREATE TABLE auditoria_contas (
    id INT AUTO_INCREMENT PRIMARY KEY,
    usuario_conexao VARCHAR(288) NOT NULL,
    operacao VARCHAR(10) NOT NULL,
    conta_id INT NOT NULL,
    dados_antigos JSON,
    dados_novos JSON,
    data_hora DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- USER() identifica a conta/host que abriu a conexao.
-- Dentro de trigger, CURRENT_USER() identifica o DEFINER.
-- OLD = valores anteriores; NEW = valores novos.

CREATE TRIGGER trg_contas_ai
AFTER INSERT ON tb_contas
FOR EACH ROW
    INSERT INTO auditoria_contas
        (usuario_conexao, operacao, conta_id, dados_novos)
    VALUES (
        USER(), 'INSERT', NEW.id,
        JSON_OBJECT('id_cliente', NEW.id_cliente,
                    'numero_conta', NEW.numero_conta,
                    'agencia', NEW.agencia,
                    'saldo', NEW.saldo)
    );

CREATE TRIGGER trg_contas_au
AFTER UPDATE ON tb_contas
FOR EACH ROW
    INSERT INTO auditoria_contas
        (usuario_conexao, operacao, conta_id, dados_antigos, dados_novos)
    VALUES (
        USER(), 'UPDATE', NEW.id,
        JSON_OBJECT('id_cliente', OLD.id_cliente,
                    'numero_conta', OLD.numero_conta,
                    'agencia', OLD.agencia,
                    'saldo', OLD.saldo),
        JSON_OBJECT('id_cliente', NEW.id_cliente,
                    'numero_conta', NEW.numero_conta,
                    'agencia', NEW.agencia,
                    'saldo', NEW.saldo)
    );

-- Como iniciar transação usando START TRANACTION

START TRANSACTION;

INSERT INTO tb_movimentacoes (id_contas, tipo, valor, data_movimentacao)
VALUES (7, 'DEPOSITO', 100.00, CURDATE());

UPDATE tb_contas
SET saldo = saldo + 100.00
WHERE id = 7;

COMMIT;

-- review auditoria

SELECT * FROM auditoria_contas;

-- transferencia

CREATE TABLE tb_transferencias (
    id_transferencia INT AUTO_INCREMENT PRIMARY KEY,
    conta_origem     INT NOT NULL,
    conta_destino    INT NOT NULL,
    valor            DECIMAL(10,2) NOT NULL,
    data_hora        DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (conta_origem)  REFERENCES tb_contas(id),
    FOREIGN KEY (conta_destino) REFERENCES tb_contas(id),
    CHECK (valor > 0),
    CHECK (conta_origem <> conta_destino)
) ENGINE=InnoDB;


--    Procedure que faz a transferência de forma segura, tudo acontece dentro de UMA transação, ou tudo dá certo (COMMIT), ou (ROLLBACK).

SET @origem  = 1;       -- conta que envia
SET @destino = 2;       -- conta que recebe
SET @valor   = 200.00;  -- valor da transferencia

START TRANSACTION;

-- Debita e credita no MESMO comando, o WHERE so deixa acontecer se a origem tiver saldo, o valor for positivo e as contas forem diferentes.

UPDATE tb_contas AS o
JOIN tb_contas AS d ON d.id = @destino
SET o.saldo = o.saldo - @valor,
    d.saldo = d.saldo + @valor
WHERE o.id = @origem
  AND o.saldo >= @valor
  AND @valor > 0
  AND @origem <> @destino;

-- ROW_COUNT() diz quantas linhas o UPDATE alterou, 2 = deu certo (origem e destino) / 0 = nao aconteceu

SET @ok = ROW_COUNT();

INSERT INTO tb_movimentacoes (id_contas, tipo, valor, data_movimentacao)
SELECT @origem, 'TRANSF_ENVIADA', @valor, CURDATE() FROM DUAL WHERE @ok = 2
UNION ALL
SELECT @destino, 'TRANSF_RECEBIDA', @valor, CURDATE() FROM DUAL WHERE @ok = 2;

COMMIT;

-- mostra o resultado
SELECT IF(@ok = 2,
          'Transferencia realizada',
          'Transferencia NAO realizada: saldo insuficiente, valor invalido ou conta inexistente')
       AS resultado;

SELECT id, numero_conta, saldo FROM tb_contas WHERE id IN (@origem, @destino);

-- testes

-- transferencia valida
SET @origem = 1;  SET @destino = 2;  SET @valor = 200.00;

-- saldo insuficiente (deve mostrar "NAO realizada")
SET @origem = 3;  SET @destino = 4;  SET @valor = 99999.00;

-- mesma conta (deve mostrar "NAO realizada")
SET @origem = 5;  SET @destino = 5;  SET @valor = 10.00;

-- conferir o resultado
SELECT id, numero_conta, saldo FROM tb_contas WHERE id IN (1, 2);
SELECT * FROM tb_transferencias;
SELECT * FROM tb_movimentacoes WHERE tipo LIKE 'TRANSF%';
