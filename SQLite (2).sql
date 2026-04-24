CREATE TABLE ENDERECO (
    codigo_endereco INT PRIMARY KEY,
    cep VARCHAR(10),
    rua VARCHAR(100),
    numero VARCHAR(10),
    cidade VARCHAR(50),
    bairro VARCHAR(50),
    estado VARCHAR(2)
);

CREATE TABLE CLIENTE (
    cpf VARCHAR(11) PRIMARY KEY,
    nome VARCHAR(100),
    rg VARCHAR(20),
    fk_codigo_endereco INT,
    data_nascimento DATE,
    FOREIGN KEY (fk_codigo_endereco) REFERENCES ENDERECO(codigo_endereco)
);

CREATE TABLE PRODUTO (
    codigo INT PRIMARY KEY,
    nome_produto VARCHAR(100),
    descricao VARCHAR(150),
    quantidade INT,
    preco_unitario DECIMAL(10,2)
);

CREATE TABLE COMPRA (
    fk_cpf_cliente VARCHAR(11),
    fk_codigo_produto INT,
    data_hora_compra DATETIME,
    valor_total_compra DECIMAL(10,2),

    PRIMARY KEY (fk_cpf_cliente, fk_codigo_produto),
    FOREIGN KEY (fk_cpf_cliente) REFERENCES CLIENTE(cpf),
    FOREIGN KEY (fk_codigo_produto) REFERENCES PRODUTO(codigo)
);



INSERT INTO ENDERECO VALUES
(1,'01000-000','Rua A','10','SP','Centro','SP'),
(2,'02000-000','Rua B','20','RJ','Zona Sul','RJ'),
(3,'03000-000','Rua C','30','MG','Centro','MG'),
(4,'04000-000','Rua D','40','BA','Barra','BA'),
(5,'05000-000','Rua E','50','RS','Centro','RS'),
(6,'06000-000','Rua F','60','PR','Centro','PR'),
(7,'07000-000','Rua G','70','SC','Centro','SC'),
(8,'08000-000','Rua H','80','GO','Centro','GO'),
(9,'09000-000','Rua I','90','PE','Centro','PE'),
(10,'10000-000','Rua J','100','CE','Centro','CE');

INSERT INTO CLIENTE VALUES
('11111111111','Ana','123',1,'1995-01-01'),
('22222222222','Bruno','456',2,'1990-02-02'),
('33333333333','Carlos','789',3,'1988-03-03'),
('44444444444','Daniela','321',4,'1992-04-04'),
('55555555555','Eduardo','654',5,'1991-05-05'),
('66666666666','Fernanda','987',6,'1993-06-06'),
('77777777777','Gabriel','147',7,'1994-07-07'),
('88888888888','Helena','258',8,'1996-08-08'),
('99999999999','Igor','369',9,'1997-09-09'),
('00000000000','Juliana','159',10,'1998-10-10');

INSERT INTO PRODUTO VALUES
(1,'Mouse','USB',50,40),
(2,'Teclado','Mecanico',30,120),
(3,'Monitor','24 polegadas',20,900),
(4,'Notebook','i5',10,3500),
(5,'Headset','Gamer',25,150),
(6,'Webcam','HD',15,200),
(7,'Cadeira','Gamer',8,800),
(8,'Mesa','Escritorio',12,500),
(9,'HD','1TB',18,300),
(10,'SSD','480GB',22,350),
(11,'Pendrive','32GB',60,30),
(12,'Impressora','Laser',5,1200),
(13,'Tablet','10 polegadas',9,1000),
(14,'Celular','Smartphone',14,2000),
(15,'Carregador','USB-C',40,80),
(16,'Cabo HDMI','2m',55,35),
(17,'Roteador','WiFi',13,250),
(18,'Switch','8 portas',11,180),
(19,'GPU','RTX',6,4000),
(20,'Fonte','500W',16,220);

INSERT INTO COMPRA VALUES
('11111111111',1,'2026-04-01',250),('22222222222',2,'2026-04-02',180),('33333333333',3,'2026-03-10',300),
('44444444444',4,'2025-12-20',150),('55555555555',5,'2026-04-05',500),('66666666666',6,'2026-04-07',90),
('77777777777',7,'2026-04-10',210),('88888888888',8,'2026-02-11',75),('99999999999',9,'2026-04-15',600),
('00000000000',10,'2026-01-20',130),('11111111111',11,'2026-04-18',220),('22222222222',12,'2026-04-19',80),
('33333333333',13,'2026-03-25',190),('44444444444',14,'2025-11-11',400),('55555555555',15,'2026-04-21',700),
('66666666666',16,'2026-04-22',50),('77777777777',17,'2026-04-23',260),('88888888888',18,'2026-04-24',300),
('99999999999',19,'2026-04-25',120),('00000000000',20,'2026-04-26',450);