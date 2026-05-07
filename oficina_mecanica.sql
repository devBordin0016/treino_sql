--Fernando da Silva Bordin
--6° Sem
--CICOMP
--Programação em Banco de dados 

-- Criação de DATABASE--
CREATE DATABASE oficina_mecanica;

-- Tabela Clientes--
CREATE TABLE clientes (
    IdCliente INT PRIMARY KEY,
    Nome VARCHAR(100) NOT NULL,
    Cidade VARCHAR(50) NOT NULL
)

-- Tabela ordens_servico --
CREATE TABLE ordem_servico (
    IdOS INT(11) NOT NULL,
    data_emissao DATE NULL,
    valor_total DECIMAL(11,2) NULL,
    status VARCHAR(50) NULL,
    IdVeiculo INT(11) NULL,
    IdMecanico INT(11) NULL,
    
    PRIMARY KEY (IdOS),
    

    CONSTRAINT veiculos FOREIGN KEY (IdVeiculo) REFERENCES veiculos(id),
    CONSTRAINT mecanicos FOREIGN KEY (IdMecanico) REFERENCES mecanicos(id)
);

-- tabela servicos --
CREATE TABLE servicos (
    IdServico INT AUTOINCREMENT,
    Descricao VARCHAR(100) NOT NULL,
    preco_base DECIMAL(11,2)
);

-- Tabela veículos --
CREATE TABLE veiculos 
( IdVeiculo INT(2) PRIMARY KEY NOT NULL,
    Modelo VARCHAR(100) NOT NULL,
    Ano INT (4) NOT NULL,
    IdCliente INT(2),
    CONSTRAINT clientes FOREIGN KEY (IdCliente) REFERENCES clientes(IdCliente) 
);

-- Tabela Mecanicos --
CREATE TABLE mecanicos ( IdMecanico INT(11) PRIMARY KEY NOT NULL, 
    Nome VARCHAR(100) NOT NULL, 
    Especialidade VARCHAR(50) 
);

--   Tabela itens_servico --

CREATE TABLE itens_servico (
    IdOS INT,
    IdServico INT,
    Quantidade INT(11),
    
    PRIMARY KEY( IdOS, IdServico),
    CONSTRAINT ordens_servico FOREIGN KEY (IdOS) REFERENCES ordens_servico(IdOS),
    CONSTRAINT servicos FOREIGN KEY (IdServico) REFERENCES servicos(IdServico)
);

