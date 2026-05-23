CREATE TABLE Categorias (
    IdCategoria INT PRIMARY KEY IDENTITY,
    NomeCategoria VARCHAR(60) NOT NULL
);

INSERT INTO Categorias (NomeCategoria) VALUES
('Interior'),
('Exterior'),
('Moveis'),
('Especial'),
('Marcas'),
('Ferramentas'),
('Acessorios');

CREATE TABLE Clientes (
    IdCliente INT PRIMARY KEY IDENTITY,
    NomeCompleto VARCHAR(60) NOT NULL,
    CPF VARCHAR(14),
    CNPJ VARCHAR(18),
    Telefone VARCHAR(25) NOT NULL,
    Endereco VARCHAR(100),
    Cidade VARCHAR(40) NOT NULL,
    Estado VARCHAR(2) NOT NULL,
    Email VARCHAR(40),

    CHECK (
        (CPF IS NOT NULL AND CNPJ IS NULL)
        OR
        (CPF IS NULL AND CNPJ IS NOT NULL)
    )
);

CREATE UNIQUE INDEX UQ_Clientes_CPF
ON Clientes(CPF)
WHERE CPF IS NOT NULL;

CREATE UNIQUE INDEX UQ_Clientes_CNPJ
ON Clientes(CNPJ)
WHERE CNPJ IS NOT NULL;

CREATE TABLE Fornecedores (
    IdFornecedor INT PRIMARY KEY IDENTITY,
    NomeFornecedor VARCHAR(60) NOT NULL,
    CPF VARCHAR(14),
    CNPJ VARCHAR(18),
    Telefone VARCHAR(25) NOT NULL,
    Email VARCHAR(40),

    CHECK (
        (CPF IS NOT NULL AND CNPJ IS NULL)
        OR
        (CPF IS NULL AND CNPJ IS NOT NULL)
    )
);

CREATE UNIQUE INDEX UQ_Fornecedores_CPF
ON Fornecedores(CPF)
WHERE CPF IS NOT NULL;

CREATE UNIQUE INDEX UQ_Fornecedores_CNPJ
ON Fornecedores(CNPJ)
WHERE CNPJ IS NOT NULL;

CREATE TABLE Funcionarios (
    IdFuncionario INT PRIMARY KEY IDENTITY,
    NomeCompleto VARCHAR(60) NOT NULL,
    CPF VARCHAR(14) NOT NULL UNIQUE,
    Cargo VARCHAR(20) NOT NULL,
    Telefone VARCHAR(25) NOT NULL,
    Email VARCHAR(40),
    DataNascimento DATE NOT NULL,
    DataContratacao DATE NOT NULL,
);

CREATE TABLE Produtos (
    IdProduto INT PRIMARY KEY IDENTITY,
    NomeProduto VARCHAR(60) NOT NULL,
    IdCategoria INT NOT NULL,
    Marca VARCHAR(30) NOT NULL,
    Cor VARCHAR(25),
    Litros DECIMAL(6,2),
    Preco DECIMAL(8,2) NOT NULL CHECK (Preco >= 0),
    DataChegada DATE,

    FOREIGN KEY (IdCategoria)
    REFERENCES Categorias(IdCategoria)
);

CREATE TABLE Estoque (
    IdEstoque INT PRIMARY KEY IDENTITY,
    IdProduto INT NOT NULL,
    Quantidade INT NOT NULL CHECK (Quantidade >= 0),
    DataChegada DATE NOT NULL,

    FOREIGN KEY (IdProduto)
    REFERENCES Produtos(IdProduto)
);

CREATE INDEX IX_Produtos_IdCategoria
ON Produtos(IdCategoria);

CREATE INDEX IX_Estoque_IdProduto
ON Estoque(IdProduto);

CREATE TABLE Vendas (
    IdVenda INT PRIMARY KEY IDENTITY,
    IdCliente INT NOT NULL,
    IdFuncionario INT NOT NULL,
    DataVenda DATE NOT NULL DEFAULT GETDATE(),
    FormaPagamento VARCHAR(30) NOT NULL,
    ValorTotal DECIMAL(10,2) NOT NULL CHECK (ValorTotal >= 0),

    FOREIGN KEY (IdCliente)
    REFERENCES Clientes(IdCliente),

    FOREIGN KEY (IdFuncionario)
    REFERENCES Funcionarios(IdFuncionario)
);

CREATE TABLE ItensVendas (
    IdItensVenda INT PRIMARY KEY IDENTITY,
    IdVenda INT NOT NULL,
    IdProduto INT NOT NULL,
    Quantidade INT NOT NULL CHECK (Quantidade >= 0),
    ValorUnitario DECIMAL(10,2) NOT NULL CHECK (ValorUnitario >= 0),

    SubTotal AS (Quantidade * ValorUnitario),

    FOREIGN KEY (IdVenda)
    REFERENCES Vendas(IdVenda),

    FOREIGN KEY (IdProduto)
    REFERENCES Produtos(IdProduto)
);

CREATE TABLE FornecedorProdutos (
    IdFornecedorProduto INT PRIMARY KEY IDENTITY,
    IdFornecedor INT NOT NULL,
    IdProduto INT NOT NULL,
    PrecoFornecedor DECIMAL(10,2) NOT NULL,
    CHECK (PrecoFornecedor >= 0),

    FOREIGN KEY (IdFornecedor)
    REFERENCES Fornecedores(IdFornecedor),

    FOREIGN KEY (IdProduto)
    REFERENCES Produtos(IdProduto)
);

INSERT INTO Produtos
(NomeProduto, IdCategoria, Marca, Cor, Litros, Preco, DataChegada) VALUES
('Tintas Plasticas', 1, 'Basico', NULL, NULL, '49.90', '2026-01-01'),
('Tintas Acrilicas', 1, 'Premium', NULL, NULL, '79.90', '2026-01-01'),
('Massas Corridas', 1, 'Basico', NULL, NULL, '39.90', '2026-01-01'),
('Latex', 1, 'Premium', NULL, NULL, '79.90', '2026-01-01'),
('Vernizes', 2, 'Madeira', NULL, NULL, '59.90','2026-01-01'),
('Tintas Piso', 2, 'Profissional', NULL, NULL, '99.90', '2026-01-01'),
('Esmaltes', 3, 'Sintetico', NULL, NULL, '79.90', '2026-01-01'),
('Tintas Spray', 3, 'Basico', NULL, NULL, '29.90', '2026-01-01'),
('Antimofo', 4, 'Premium', NULL, NULL, '89.90', '2026-01-01'),
('Rolos', 6, 'Parede', NULL, NULL, '19.90', '2026-01-01'),
('Escadas', 6, 'Dobravel', NULL, NULL, '199.90', '2026-01-01'),
('Lixas', 7, 'Grossa', NULL, NULL, '9.90', '2026-01-01'),
('Luvas', 7, 'Pintura', NULL, NULL, '12.90', '2026-01-01'),
('Tinta Brilhante', 1, 'Eucatex', 'Vermelho', '18.00', '249.90', '2026-01-20'),
('Tinta Fosca', 2, 'Suvinil', 'Amarelo', '3.6', '54.90', '2026-01-20'),
('Tinta Acetinado', 2, 'Lukscolor', 'Azul Escuro', '1.0', '19.90', '2026-01-01'),
('Tinta Brilhante', 1, 'Coral', 'Branco', '3.6', '49.90', '2026-01-01');

INSERT INTO Estoque (IdProduto, Quantidade, DataChegada) VALUES
(2, '10', '2026-01-10'),
(3, '15', '2026-05-02'),
(4, '25', '2026-02-02'),
(5, '35', '2026-01-22'),
(6, '04', '2026-03-18'),
(7, '28', '2026-02-23'),
(8, '10', '2026-01-10'),
(9, '15', '2026-01-10'),
(10, '11', '2026-01-05'),
(11, '30', '2026-01-05'),
(12, '08', '2026-01-05'),
(13, '50', '2026-01-05'),
(14, '40', '2026-01-05'),
(15, '14', '2026-01-10'),
(16, '18', '2026-01-10'),
(17, '10', '2026-01-10');

INSERT INTO Clientes
(NomeCompleto, CPF, CNPJ, Telefone, Endereco, Cidade, Estado, Email) VALUES
('Gustavo Henrique Macedo', '44389784838', NULL, '16999613626', 'Etevaldo Heck Pradela, 253, Bairro Francisco de Paula', 'Pontal', 'SP', 'gustavo.macedo08@gmail.com'),
('Rogerio Vargas Leoneti', '10010101010', NULL, '16909090900', 'Rua A, 100, Bairro Centro', 'Sertaozinho', 'SP', 'rogerio01@gmail.com'),
('Igor Vinicius Moreira', '00001101010', NULL, '17909090900', 'Rua Cem, 1001, Bairro Centro', 'Ribeirão Preto', 'SP', 'igor001@hotmail.com'),
('Bruno Jucelino Falcao', NULL, '01000004000110', '31999999999', 'Avenida Cem, 998 Bairo Lagoinha', 'Belo Horizonte', 'MG', 'bruno.01@hotmail.com'),
('Gabriel Santos Schmeisk', NULL, '01010101000199', '41988010101', 'Travessa um, 2587 Bairro Jardim', 'Curitiba', 'PR', 'gabrielschmeisk@outlook.com'),
('Julio Cezar Filho', '44300085865', NULL, '00999999933', ' Rua Zero 10000, Bairro Av Brasil', 'Ribeirão Preto', 'SP', NULL);

INSERT INTO Fornecedores
(NomeFornecedor, CPF, CNPJ, Telefone, Email) VALUES
('Suvinil', NULL, '09090909000100', '16900000000', 'suvinilfornecedor@hotmail.com'),
('Coral', NULL, '11111111000199', '18990000011', 'coraltintas@hotmail.com'),
('Lukscolor', NULL, '23442343000111', '16999999999', 'lukscolor@hotmail.com'),
('Eucatex', NULL, '32680065430001', '34900840011', 'eucatexf01@hotmail.com'),
('GM Tintas', '00011123434', NULL, '14999111111', 'gmtintas@gmail.com'),
('RL Tintas', '99999923234', NULL, '64990909090', NULL );

INSERT INTO Funcionarios
(NomeCompleto, CPF, Cargo, Telefone, Email, DataNascimento, DataContratacao) VALUES
('João Vales', '00000000000', 'Gerente', '19956454562', 'joaovales@gmail.com', '1994-12-10', '2026-01-04'),
('Roberto Silva Rios', '11111111111', 'Vendedor', '16943534534', 'robertorios@hotmail.com', '1998-08-22', '2026-02-10'),
('Laís Gabrielli Risque', '99993939399', 'Vendedor', '16998523534', 'laisrisque@outlook.com', '1996-08-01', '2026-03-22'),
('Zelia Marques Macedo', '01010010101', 'Auxiliar De Limpeza', '16999000042', NULL, '1998-06-03', '2026-01-06'),
('Caio Henrique Moreira','00909092351', 'Entregador', '16990057543', NULL, '2000-12-20', '2026-04-01'),
('Gustavo Jones Macedo', '44390000011', 'SubGerente', '159090990011', 'gustavojmac@hotmail.com', '1993-01-01', '2026-02-25');


INSERT INTO Vendas
(IdCliente, IdFuncionario, DataVenda, FormaPagamento, ValorTotal) VALUES
( 1, 2, '2026-04-10', 'Cartão Credito', '304.80'),
( 2, 2, '2026-04-10', 'Cheque', '99.80'),
( 3, 3, '2026-04-18', 'Pix', '199.60'),
( 4, 3, '2026-04-19', 'Cartão Credito', '499.80'),
( 6, 3, '2026-04-01', ' Cartão Debito', '79.60');

SELECT * FROM Clientes;
SELECT * FROM Vendas;
SELECT * FROM Produtos;

INSERT INTO ItensVendas
(IdVenda, IdProduto, Quantidade, ValorUnitario) VALUES
(3, 14, 1, '249.90'),
(3, 2, 1, '54.90'),
(4, 17, 2, '49.90'),
(5, 17, 4, '49.90'),
(6, 14, 2, '249.80'),
(7, 16, 4, '19.90');


INSERT INTO FornecedorProdutos
(IdFornecedor, IdProduto, PrecoFornecedor) VALUES
(1, 15, 35.00),
(1, 2, 50.00),
(2, 17, 30.00),
(2, 4, 55.00),
(3, 16, 10.00),
(3, 8, 18.00),
(4, 14, 180.00),
(4, 5, 40.00),
(5, 10, 8.00),
(5, 12, 4.00),
(6, 11, 140.00),
(6, 13, 6.00);

SELECT * FROM Categorias;
SELECT * FROM Clientes;
SELECT * FROM Fornecedores;
SELECT * FROM Funcionarios;
SELECT * FROM Produtos;
SELECT * FROM Estoque;
SELECT * FROM Vendas;
SELECT * FROM ItensVendas;
SELECT * FROM FornecedorProdutos;

