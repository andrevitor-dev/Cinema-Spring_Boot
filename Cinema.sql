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
('Canadense');

INSERT INTO diretor (nome, data_nascimento, email, telefone, id_nacionalidade) VALUES
('Christopher Nolan', '1970-07-30', 'nolan@cinema.com', '99991111', 2),
('Lana Wachowski', '1965-06-21', 'lana@cinema.com', '99992222', 1),
('Steven Spielberg', '1946-12-18', 'steven@cinema.com', '99993333', 3);

INSERT INTO roteirista (nome, data_nascimento, email, telefone, id_nacionalidade) VALUES
('Christopher Nolan', '1970-07-30', 'nolan@cinema.com', '99991111', 2),
('Lana Wachowski', '1965-06-21', 'lana@cinema.com', '99992222', 1),
('David Koepp', '1963-06-09', 'david@cinema.com', '99994444', 1);

INSERT INTO ator (nome, data_nascimento, email, telefone, id_nacionalidade) VALUES
('Leonardo DiCaprio', '1974-11-11', 'leo@cinema.com', '88881111', 1),
('Joseph Gordon-Levitt', '1981-02-17', 'joseph@cinema.com', '88882222', 1),
('Keanu Reeves', '1964-09-02', 'keanu@cinema.com', '88883333', 1),
('Carrie-Anne Moss', '1967-08-21', 'carrie@cinema.com', '88884444', 1),
('Sam Neill', '1947-09-14', 'sam@cinema.com', '88885555', 2),
('Laura Dern', '1967-02-10', 'laura@cinema.com', '88886666', 1);

INSERT INTO filme (titulo, datalancamento, genero) VALUES
('Inception', '2010-07-16', 'Ficção Científica'),
('The Matrix', '1999-03-31', 'Ficção Científica'),
('Jurassic Park', '1993-06-11', 'Aventura');

INSERT INTO dirige (id_diretor, id_filme) VALUES
(1, 1),
(2, 2),
(3, 3);

INSERT INTO escreve (id_roteirista, id_filme) VALUES
(1, 1),
(2, 2),
(3, 3);

INSERT INTO atua (id_ator, id_filme, personagem) VALUES
(1, 1, 'Cobb'),
(2, 1, 'Arthur'),
(3, 2, 'Neo'),
(4, 2, 'Trinity'),
(5, 3, 'Alan Grant'),
(6, 3, 'Ellie Sattler');

INSERT INTO estudio (numero, area) VALUES
(101, 1500.50),
(102, 2200.00),
(103, 850.00);

INSERT INTO funcionario (nome, data_nascimento, email, telefone, id_nacionalidade) VALUES
('Alice Silva', '1988-03-15', 'alice@cinema.com', '77771111', 1),
('Bruno Souza', '1990-07-22', 'bruno@cinema.com', '77772222', 1),
('Carlos Oliver', '1985-11-05', 'carlos@cinema.com', '77773333', 2),
('Diana Prince', '1993-01-30', 'diana@cinema.com', '77774444', 1);

INSERT INTO equipe (tipo, id_filme) VALUES
('Maquiagem', 1),
('Figurino', 1),
('Efeitos Visuais', 2),
('Cenografia', 3);

INSERT INTO utiliza (id_filme, numero_estudio) VALUES
(1, 102),
(2, 101),
(3, 103);

INSERT INTO integra (id_equipe, id_funcionario, funcao) VALUES
(1, 1, 'Maquiadora Chefe'),
(2, 2, 'Costureiro Assistente'),
(3, 3, 'Supervisor de CGI'),
(4, 4, 'Designer de Cenários');