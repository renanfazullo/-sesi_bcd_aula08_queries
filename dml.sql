
DROP DATABASE IF EXISTS gestao_pedidos;
CREATE DATABASE gestao_pedidos;
USE gestao_pedidos;

-- Criação das tabelas

CREATE TABLE produto (
    id INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL
);

CREATE TABLE telefone (
    id INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
    id_cliente INT NOT NULL,
    numero VARCHAR(100) NOT NULL UNIQUE,
    tipo ENUM('Residencial', 'Comercial', 'Celular') NOT NULL
);

CREATE TABLE cliente (
    id INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    cep VARCHAR(11) NOT NULL,
    numero VARCHAR(10),
    complemento VARCHAR(100)
);

CREATE TABLE pedido (
    id INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
    id_cliente INT NOT NULL,
    id_produto INT NOT NULL,
    quantidade INT NOT NULL,
    valor_unitario DECIMAL(10,2) NOT NULL,
    subtotal DECIMAL(10,2) DEFAULT (valor_unitario * quantidade)
);

-- Criação dos relacionamentos

ALTER TABLE telefone
ADD CONSTRAINT fk_telefones
FOREIGN KEY (id_cliente) REFERENCES cliente(id);

ALTER TABLE pedido
ADD CONSTRAINT fk_faz
FOREIGN KEY (id_cliente) REFERENCES cliente(id);

ALTER TABLE pedido
ADD CONSTRAINT fk_possui
FOREIGN KEY (id_produto) REFERENCES produto(id);

-- Cadastro dos clientes

INSERT INTO cliente(nome, complemento, numero, cep) VALUES
("Ana Maria Silva", NULL, "21", "13905-522"),
("Valentina Oliveira", "Ap:19 Bloco:2", "12", "13903-333"),
("Enzo Martins", "Ap: 19", "195B", "13903-235");

INSERT INTO cliente(nome, cep, numero, complemento) VALUES
("Timoteo Matos", "13905-714", "27", "Ap44 bl01"),
("Xeila Teixeira de Souza", "13907-100", NULL, "Fundos"),
("Raul Bispo Filho", "13907-100", "100", NULL),
("Hugo Souza", "13904-906", "9090", "Fundos"),
("Brito Bispo Martim", "13904-906", "1313", NULL),
("Hugo Silva Alves", "13904-452", "1010", NULL),
("Valter Martins", "13904-071", "1245", NULL),
("Antonio Martins", "13905-520", "2345", NULL),
("Zelia Oliveira", "13901-329", "13", NULL),
("Evandro Martins de Oliveira", "13905-682", "17", "BL12 AP44");

-- Cadastro dos telefones

INSERT INTO telefone(id_cliente, numero, tipo) VALUES
(1, "19 99987-8789", "Celular"),
(1, "19 99980-4848", "Celular"),
(2, "19 98450-1212", "Residencial"),
(3, "19 99988-2121", "Celular"),
(3, "19 99777-2222", "Residencial"),
(3, "19 99900-1010", "Comercial");

INSERT INTO telefone(id_cliente, tipo, numero) VALUES
(4, "celular", "19-90952-7709"),
(4, "residencial", "19-86960-6613"),
(5, "celular", "19-59052-5910"),
(5, "residencial", "19-70278-3889"),
(6, "celular", "19-95184-7473"),
(7, "celular", "19-18092-0669"),
(8, "celular", "19-19025-8194"),
(9, "celular", "19-54195-3946"),
(9, "residencial", "19-09467-9337"),
(10, "celular", "19-85553-5217"),
(11, "celular", "19-76827-0808"),
(12, "celular", "19-03094-9372"),
(12, "residencial", "19-87797-0571"),
(12, "comercial", "19-06019-6601"),
(13, "celular", "19-53922-8414");

-- Cadastro dos produtos

INSERT INTO produto(nome) VALUES
("Impressora laser"),
("Impressora deskjet"),
("Impressora matricial"),
("Impressora mobile"),
("Impressora termica"),
("Impressora fotografica"),
("Impressora multifuncional"),
("Impressora sublimatica"),
("Impressora de etiquetas"),
("Impressora 3D"),
("Impressora tanque de tinta"),
("Impressora jato de tinta"),
("Impressora LED"),
("Impressora portatil");

-- Cadastro dos pedidos

INSERT INTO pedido(id_cliente, id_produto, quantidade, valor_unitario) VALUES
(1, 1, 1, 899.90),
(1, 7, 2, 749.90),
(1, 12, 1, 649.90),
(2, 2, 1, 599.90),
(2, 6, 1, 3499.90),
(3, 3, 2, 799.90),
(3, 9, 1, 1299.90),
(3, 11, 1, 1199.90),
(4, 4, 1, 999.90),
(4, 5, 3, 449.90),
(5, 8, 1, 899.90),
(5, 10, 2, 1299.90),
(6, 13, 1, 1599.90),
(6, 14, 2, 499.90),
(7, 1, 1, 899.90),
(7, 6, 1, 3499.90),
(8, 7, 2, 749.90),
(8, 12, 1, 649.90),
(9, 2, 1, 599.90),
(9, 9, 1, 1299.90),
(9, 5, 2, 449.90),
(10, 3, 1, 799.90),
(10, 11, 1, 1199.90),
(11, 4, 2, 999.90),
(11, 10, 1, 1299.90),
(12, 8, 1, 899.90),
(12, 13, 1, 1599.90),
(12, 14, 1, 499.90),
(13, 1, 1, 899.90),
(13, 6, 1, 3499.90),
(13, 12, 2, 649.90);

-- Consultas para conferir os dados

SELECT * FROM cliente;
SELECT * FROM telefone;
SELECT * FROM produto;
SELECT * FROM pedido;
