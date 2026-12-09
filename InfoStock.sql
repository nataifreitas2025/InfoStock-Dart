CREATE DATABASE InfoStock;

USE InfoStock;

CREATE TABLE tabelaProduto (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    marca VARCHAR(100) NOT NULL,
    quantidade INT NOT NULL,
    valor DECIMAL(10,2) NOT NULL
);

INSERT INTO tabelaProduto (nome, marca, quantidade, valor)
VALUES
('Mouse', 'Logitech', 10, 89.90),
('Teclado', 'Dell', 5, 120.00),
('Monitor', 'Samsung', 8, 850.00);

select * from tabelaproduto;