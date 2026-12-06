DROP TABLE IF EXISTS integra CASCADE;
DROP TABLE IF EXISTS utiliza CASCADE;
DROP TABLE IF EXISTS atua CASCADE;
DROP TABLE IF EXISTS escreve CASCADE;
DROP TABLE IF EXISTS dirige CASCADE;
DROP TABLE IF EXISTS equipe CASCADE;
DROP TABLE IF EXISTS funcionario CASCADE;
DROP TABLE IF EXISTS ator CASCADE;
DROP TABLE IF EXISTS roteirista CASCADE;
DROP TABLE IF EXISTS diretor CASCADE;
DROP TABLE IF EXISTS estudio CASCADE;
DROP TABLE IF EXISTS filme CASCADE;
DROP TABLE IF EXISTS nacionalidade CASCADE;

CREATE TABLE nacionalidade (
    id_nacionalidade SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL
);

CREATE TABLE filme (
    id_filme SERIAL PRIMARY KEY,
    titulo VARCHAR NOT NULL,
    datalancamento DATE,
    genero VARCHAR
);

CREATE TABLE diretor (
    id_diretor SERIAL PRIMARY KEY,
    nome VARCHAR(150) NOT NULL,
    data_nascimento DATE,
    email VARCHAR(100),
    telefone VARCHAR(20),
    id_nacionalidade INTEGER REFERENCES nacionalidade(id_nacionalidade)
);

CREATE TABLE roteirista (
    id_roteirista SERIAL PRIMARY KEY,
    nome VARCHAR NOT NULL,
    data_nascimento DATE,
    email VARCHAR,
    telefone VARCHAR,
    id_nacionalidade INTEGER REFERENCES nacionalidade(id_nacionalidade)
);

CREATE TABLE ator (
    id_ator SERIAL PRIMARY KEY,
    nome VARCHAR NOT NULL,
    data_nascimento DATE,
    email VARCHAR,
    telefone VARCHAR,
    id_nacionalidade INTEGER REFERENCES nacionalidade(id_nacionalidade)
);

CREATE TABLE funcionario (
    id_funcionario SERIAL PRIMARY KEY,
    nome VARCHAR NOT NULL,
    data_nascimento DATE,
    email VARCHAR,
    telefone VARCHAR,
    id_nacionalidade INTEGER REFERENCES nacionalidade(id_nacionalidade)
);

CREATE TABLE equipe (
    id_equipe SERIAL PRIMARY KEY,
    tipo VARCHAR NOT NULL,
    id_filme INTEGER REFERENCES filme(id_filme)
);

CREATE TABLE estudio (
    numero INTEGER PRIMARY KEY,
    area FLOAT
);

CREATE TABLE dirige (
    id_diretor INTEGER REFERENCES diretor(id_diretor),
    id_filme INTEGER REFERENCES filme(id_filme)
);

CREATE TABLE escreve (
    id_roteirista INTEGER REFERENCES roteirista(id_roteirista),
    id_filme INTEGER REFERENCES filme(id_filme)
);

CREATE TABLE utiliza (
    numero_estudio INTEGER REFERENCES estudio(numero),
    id_filme INTEGER REFERENCES filme(id_filme)
);

CREATE TABLE atua (
    id_ator INTEGER REFERENCES ator(id_ator),
    id_filme INTEGER REFERENCES filme(id_filme),
    personagem VARCHAR
);

CREATE TABLE integra (
    id_funcionario INTEGER REFERENCES funcionario(id_funcionario),
    id_equipe INTEGER REFERENCES equipe(id_equipe),
    funcao VARCHAR
);

INSERT INTO nacionalidade (nome) VALUES
('Americana'),
('Britânica'),
('Canadense'),
('Brasileira'),
('Francesa'),
('Italiana'),
('Alemã'),
('Espanhola'),
('Japonesa'),
('Sul-Coreana'),
('Mexicana'),
('Argentina'),
('Australiana'),
('Neozelandesa'),
('Irlandesa'),
('Sueca'),
('Dinamarquesa'),
('Indiana'),
('Chinesa'),
('Portuguesa'),
('Colombiana'),
('Chilena'),
('Russa');

INSERT INTO diretor (nome, data_nascimento, email, telefone, id_nacionalidade) VALUES
('Christopher Nolan', '1970-07-30', 'nolan@cinema.com', '99991111', 2),
('Lana Wachowski', '1965-06-21', 'lana@cinema.com', '99992222', 1),
('Steven Spielberg', '1946-12-18', 'steven@cinema.com', '99993333', 3),
('Quentin Tarantino', '1963-03-27', 'tarantino@cinema.com', '99990001', 1),
('Martin Scorsese', '1942-11-17', 'scorsese@cinema.com', '99990002', 1),
('Denis Villeneuve', '1967-10-03', 'denis@cinema.com', '99990003', 3),
('Greta Gerwig', '1983-08-04', 'greta@cinema.com', '99990004', 1),
('Bong Joon-ho', '1969-09-14', 'bong@cinema.com', '99990005', 10),
('Fernando Meirelles', '1955-11-09', 'fernando@cinema.com', '99990006', 4),
('Guillermo del Toro', '1964-10-09', 'deltoro@cinema.com', '99990007', 11),
('Alfonso Cuarón', '1961-11-28', 'cuaron@cinema.com', '99990008', 11),
('Hayao Miyazaki', '1941-01-05', 'miyazaki@cinema.com', '99990009', 9),
('Pedro Almodóvar', '1949-09-25', 'pedro@cinema.com', '99990010', 8),
('Ridley Scott', '1937-11-30', 'ridley@cinema.com', '99990011', 2),
('James Cameron', '1954-08-16', 'cameron@cinema.com', '99990012', 3),
('Peter Jackson', '1961-10-31', 'jackson@cinema.com', '99990013', 14),
('George Miller', '1945-03-03', 'miller@cinema.com', '99990014', 13),
('Walter Salles', '1956-04-12', 'walter@cinema.com', '99990015', 4),
('Céline Sciamma', '1978-11-12', 'celine@cinema.com', '99990016', 5),
('Sofia Coppola', '1971-05-14', 'sofia@cinema.com', '99990017', 1),
('David Fincher', '1962-08-28', 'fincher@cinema.com', '99990018', 1),
('Park Chan-wook', '1963-08-23', 'park@cinema.com', '99990019', 10),
('Kátia Lund', '1966-01-01', 'katia@cinema.com', '99990020', 4);

INSERT INTO roteirista (nome, data_nascimento, email, telefone, id_nacionalidade) VALUES
('Christopher Nolan', '1970-07-30', 'nolan@cinema.com', '99991111', 2),
('Lana Wachowski', '1965-06-21', 'lana@cinema.com', '99992222', 1),
('David Koepp', '1963-06-09', 'david@cinema.com', '99994444', 1),
('Quentin Tarantino', '1963-03-27', 'tarantino@cinema.com', '99990001', 1),
('Aaron Sorkin', '1961-06-09', 'sorkin@cinema.com', '99995001', 1),
('Charlie Kaufman', '1958-11-19', 'kaufman@cinema.com', '99995002', 1),
('Bráulio Mantovani', '1963-07-01', 'braulio@cinema.com', '99995003', 4),
('Eric Roth', '1945-03-22', 'ericroth@cinema.com', '99995004', 1),
('Bong Joon-ho', '1969-09-14', 'bong@cinema.com', '99990005', 10),
('Han Jin-won', '1986-05-10', 'han@cinema.com', '99995005', 10),
('Greta Gerwig', '1983-08-04', 'greta@cinema.com', '99990004', 1),
('Noah Baumbach', '1969-09-03', 'noah@cinema.com', '99995006', 1),
('Jon Spaihts', '1970-02-04', 'spaihts@cinema.com', '99995007', 1),
('Jonathan Nolan', '1976-06-06', 'jnolan@cinema.com', '99995008', 2),
('Fran Walsh', '1959-01-10', 'fran@cinema.com', '99995009', 14),
('Philippa Boyens', '1962-01-01', 'philippa@cinema.com', '99995010', 14),
('Hayao Miyazaki', '1941-01-05', 'miyazaki@cinema.com', '99990009', 9),
('Guillermo del Toro', '1964-10-09', 'deltoro@cinema.com', '99990007', 11),
('Murilo Hauser', '1988-03-12', 'murilo@cinema.com', '99995011', 4),
('Heitor Lorega', '1991-09-18', 'heitor@cinema.com', '99995012', 4),
('Andrew Kevin Walker', '1964-08-14', 'walker@cinema.com', '99995013', 1),
('Tony Gilroy', '1956-09-11', 'gilroy@cinema.com', '99995014', 1),
('Taylor Sheridan', '1970-05-21', 'sheridan@cinema.com', '99995015', 1);

INSERT INTO ator (nome, data_nascimento, email, telefone, id_nacionalidade) VALUES
('Leonardo DiCaprio', '1974-11-11', 'leo@cinema.com', '88881111', 1),
('Joseph Gordon-Levitt', '1981-02-17', 'joseph@cinema.com', '88882222', 1),
('Keanu Reeves', '1964-09-02', 'keanu@cinema.com', '88883333', 1),
('Carrie-Anne Moss', '1967-08-21', 'carrie@cinema.com', '88884444', 1),
('Sam Neill', '1947-09-14', 'sam@cinema.com', '88885555', 2),
('Laura Dern', '1967-02-10', 'laura@cinema.com', '88886666', 1),
('Cillian Murphy', '1976-05-25', 'cillian@cinema.com', '88880001', 15),
('Margot Robbie', '1990-07-02', 'margot@cinema.com', '88880002', 13),
('Ryan Gosling', '1980-11-12', 'ryan@cinema.com', '88880003', 3),
('Timothée Chalamet', '1995-12-27', 'timothee@cinema.com', '88880004', 1),
('Zendaya', '1996-09-01', 'zendaya@cinema.com', '88880005', 1),
('Wagner Moura', '1976-06-27', 'wagner@cinema.com', '88880006', 4),
('Fernanda Torres', '1965-09-15', 'fernanda@cinema.com', '88880007', 4),
('Selton Mello', '1972-12-30', 'selton@cinema.com', '88880008', 4),
('Song Kang-ho', '1967-01-17', 'song@cinema.com', '88880009', 10),
('Brad Pitt', '1963-12-18', 'brad@cinema.com', '88880010', 1),
('Morgan Freeman', '1937-06-01', 'morgan@cinema.com', '88880011', 1),
('Samuel L. Jackson', '1948-12-21', 'samuel@cinema.com', '88880012', 1),
('Uma Thurman', '1970-04-29', 'uma@cinema.com', '88880013', 1),
('Matthew McConaughey', '1969-11-04', 'matthew@cinema.com', '88880014', 1),
('Anne Hathaway', '1982-11-12', 'anne@cinema.com', '88880015', 1),
('Elijah Wood', '1981-01-28', 'elijah@cinema.com', '88880016', 1),
('Ian McKellen', '1939-05-25', 'ian@cinema.com', '88880017', 2),
('Alexandre Rodrigues', '1983-05-21', 'alexandre@cinema.com', '88880018', 4),
('Seu Jorge', '1970-06-08', 'seujorge@cinema.com', '88880019', 4),
('Charlize Theron', '1975-08-07', 'charlize@cinema.com', '88880020', 1);

INSERT INTO filme (titulo, datalancamento, genero) VALUES
('Inception', '2010-07-16', 'Ficção Científica'),
('The Matrix', '1999-03-31', 'Ficção Científica'),
('Jurassic Park', '1993-06-11', 'Aventura'),
('Interstellar', '2014-11-07', 'Ficção Científica'),
('Oppenheimer', '2023-07-21', 'Drama Histórico'),
('Pulp Fiction', '1994-10-14', 'Crime'),
('Duna', '2021-10-22', 'Ficção Científica'),
('Duna: Parte Dois', '2024-03-01', 'Ficção Científica'),
('Barbie', '2023-07-21', 'Comédia'),
('Parasita', '2019-05-30', 'Suspense'),
('Cidade de Deus', '2002-08-30', 'Drama'),
('O Labirinto do Fauno', '2006-10-11', 'Fantasia'),
('A Viagem de Chihiro', '2001-07-20', 'Animação'),
('Gladiador', '2000-05-05', 'Ação'),
('Titanic', '1997-12-19', 'Romance'),
('O Senhor dos Anéis: A Sociedade do Anel', '2001-12-19', 'Fantasia'),
('Mad Max: Estrada da Fúria', '2015-05-15', 'Ação'),
('Ainda Estou Aqui', '2024-11-07', 'Drama'),
('Seven: Os Sete Crimes Capitais', '1995-09-22', 'Suspense'),
('A Rede Social', '2010-10-01', 'Drama'),
('Era Uma Vez em... Hollywood', '2019-07-26', 'Comédia Dramática'),
('Blade Runner 2049', '2017-10-06', 'Ficção Científica'),
('O Regresso', '2015-12-25', 'Aventura');

INSERT INTO dirige (id_diretor, id_filme) VALUES
(1, 1),
(2, 2),
(3, 3),
(1, 4),
(1, 5),
(4, 6),
(6, 7),
(6, 8),
(7, 9),
(8, 10),
(9, 11),
(23, 11),
(10, 12),
(12, 13),
(14, 14),
(15, 15),
(16, 16),
(17, 17),
(18, 18),
(21, 19),
(21, 20),
(4, 21),
(6, 22),
(11, 23);

INSERT INTO escreve (id_roteirista, id_filme) VALUES
(1, 1),
(2, 2),
(3, 3),
(1, 4),
(14, 4),
(1, 5),
(4, 6),
(13, 7),
(13, 8),
(11, 9),
(12, 9),
(9, 10),
(10, 10),
(7, 11),
(18, 12),
(17, 13),
(8, 14),
(22, 15),
(15, 16),
(16, 16),
(23, 17),
(19, 18),
(20, 18),
(21, 19),
(5, 20);

INSERT INTO atua (id_ator, id_filme, personagem) VALUES
(1, 1, 'Cobb'),
(2, 1, 'Arthur'),
(3, 2, 'Neo'),
(4, 2, 'Trinity'),
(5, 3, 'Alan Grant'),
(6, 3, 'Ellie Sattler'),
(7, 1, 'Robert Fischer'),
(20, 4, 'Joseph Cooper'),
(21, 4, 'Amelia Brand'),
(7, 5, 'J. Robert Oppenheimer'),
(18, 6, 'Jules Winnfield'),
(19, 6, 'Mia Wallace'),
(10, 7, 'Paul Atreides'),
(11, 7, 'Chani'),
(10, 8, 'Paul Atreides'),
(11, 8, 'Chani'),
(8, 9, 'Barbie'),
(9, 9, 'Ken'),
(15, 10, 'Ki-taek'),
(24, 11, 'Buscapé'),
(25, 11, 'Mané Galinha'),
(1, 15, 'Jack Dawson'),
(22, 16, 'Frodo Bolseiro'),
(23, 16, 'Gandalf'),
(26, 17, 'Imperatriz Furiosa'),
(13, 18, 'Eunice Paiva'),
(14, 18, 'Rubens Paiva'),
(16, 19, 'Detetive David Mills'),
(17, 19, 'Detetive William Somerset'),
(1, 21, 'Rick Dalton'),
(16, 21, 'Cliff Booth');

INSERT INTO estudio (numero, area) VALUES
(101, 1500.50),
(102, 2200.00),
(103, 850.00),
(104, 1200.00),
(105, 3100.75),
(106, 950.20),
(107, 1800.00),
(108, 2500.50),
(109, 600.00),
(110, 4000.00),
(201, 1100.00),
(202, 1450.30),
(203, 1900.00),
(204, 2750.00),
(205, 3300.00),
(206, 780.50),
(207, 1620.00),
(208, 2100.00),
(301, 500.00),
(302, 890.00),
(303, 1340.00),
(304, 2890.00),
(305, 3600.00);

INSERT INTO funcionario (nome, data_nascimento, email, telefone, id_nacionalidade) VALUES
('Alice Silva', '1988-03-15', 'alice@cinema.com', '77771111', 1),
('Bruno Souza', '1990-07-22', 'bruno@cinema.com', '77772222', 1),
('Carlos Oliver', '1985-11-05', 'carlos@cinema.com', '77773333', 2),
('Diana Prince', '1993-01-30', 'diana@cinema.com', '77774444', 1),
('Eduardo Lima', '1982-04-12', 'eduardo@cinema.com', '77770001', 4),
('Fernanda Costa', '1991-08-19', 'fernanda.c@cinema.com', '77770002', 4),
('Gabriel Santos', '1987-12-03', 'gabriel@cinema.com', '77770003', 4),
('Helena Martins', '1995-02-25', 'helena@cinema.com', '77770004', 20),
('Igor Pereira', '1980-06-14', 'igor@cinema.com', '77770005', 4),
('Juliana Alves', '1992-09-09', 'juliana@cinema.com', '77770006', 4),
('Lucas Mendes', '1989-01-17', 'lucas@cinema.com', '77770007', 3),
('Mariana Rocha', '1994-05-28', 'mariana@cinema.com', '77770008', 5),
('Nicolas Cageiro', '1979-10-11', 'nicolas@cinema.com', '77770009', 6),
('Olivia Castro', '1996-03-04', 'olivia@cinema.com', '77770010', 8),
('Paulo Nunes', '1984-07-30', 'paulo@cinema.com', '77770011', 4),
('Renata Dias', '1990-11-21', 'renata@cinema.com', '77770012', 12),
('Sergio Ramos', '1986-02-15', 'sergio@cinema.com', '77770013', 8),
('Tatiana Vaz', '1993-08-08', 'tatiana@cinema.com', '77770014', 4),
('Ulisses Gomes', '1981-12-29', 'ulisses@cinema.com', '77770015', 7),
('Vanessa Lins', '1997-04-16', 'vanessa@cinema.com', '77770016', 4),
('William Bonner', '1975-09-02', 'william@cinema.com', '77770017', 1),
('Yasmin Braga', '1998-06-20', 'yasmin@cinema.com', '77770018', 4),
('Zeca Pagode', '1978-01-05', 'zeca@cinema.com', '77770019', 4),
('Kenji Sato', '1988-10-25', 'kenji@cinema.com', '77770020', 9);

INSERT INTO equipe (tipo, id_filme) VALUES
('Maquiagem', 1),
('Figurino', 1),
('Efeitos Visuais', 2),
('Cenografia', 3),
('Fotografia', 4),
('Som e Áudio', 4),
('Pirotecnia', 5),
('Edição e Montagem', 6),
('Direção de Arte', 7),
('Efeitos Visuais', 8),
('Figurino', 9),
('Maquiagem', 9),
('Cenografia', 10),
('Fotografia', 11),
('Maquiagem', 12),
('Animação 2D', 13),
('Dublês', 14),
('Efeitos Visuais', 15),
('Figurino', 16),
('Dublês', 17),
('Direção de Arte', 18),
('Som e Áudio', 19),
('Edição e Montagem', 20),
('Fotografia', 22);

INSERT INTO utiliza (id_filme, numero_estudio) VALUES
(1, 102),
(2, 101),
(3, 103),
(4, 105),
(4, 110),
(5, 107),
(6, 104),
(7, 108),
(8, 110),
(9, 204),
(10, 106),
(11, 109),
(12, 201),
(13, 301),
(14, 205),
(15, 305),
(16, 208),
(17, 304),
(18, 202),
(19, 203),
(20, 206),
(21, 207),
(22, 303),
(23, 302);

INSERT INTO integra (id_equipe, id_funcionario, funcao) VALUES
(1, 1, 'Maquiadora Chefe'),
(2, 2, 'Costureiro Assistente'),
(3, 3, 'Supervisor de CGI'),
(4, 4, 'Designer de Cenários'),
(5, 5, 'Diretor de Fotografia'),
(6, 6, 'Engenheira de Som'),
(7, 7, 'Especialista em Explosivos'),
(8, 8, 'Editora Chefe'),
(9, 9, 'Diretor de Arte'),
(10, 10, 'Artista 3D Sênior'),
(11, 11, 'Figurinista Principal'),
(12, 12, 'Maquiadora de Caracterização'),
(13, 13, 'Arquiteto de Set'),
(14, 14, 'Operadora de Câmera'),
(15, 15, 'Especialista em Próteses'),
(16, 24, 'Ilustrador Chefe'),
(17, 17, 'Coordenador de Dublês'),
(18, 18, 'Modeladora Digital'),
(19, 19, 'Alfaiate de Época'),
(20, 20, 'Dublê de Ação'),
(21, 21, 'Pesquisador Histórico'),
(22, 22, 'Microfonista'),
(23, 23, 'Colorista'),
(24, 5, 'Consultor de Iluminação'),
(1, 12, 'Assistente de Maquiagem'),
(10, 3, 'Consultor de Efeitos');
