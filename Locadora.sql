CREATE DATABASE Locadora

Use Locadora

CREATE TABLE Diretores (
id INT PRIMARY KEY IDENTITY,
Nome VARCHAR (200) NOT NULL UNIQUE

);

CREATE TABLE Generos (
id INT PRIMARY KEY IDENTITY,
Nome VARCHAR(200) NOT NULL UNIQUE
);

CREATE TABLE Filme (
Id INT PRIMARY KEY IDENTITY,
Titulo VARCHAR(150) NOT NULL,
Ano INT,
IdDiretor INT,
FOREIGN KEY (IdDiretor)
     REFERENCES Diretores(Id)
     );

     CREATE TABLE FilmesGeneros (
     Id INT PRIMARY KEY IDENTITY,
     IdFilme INT,
     IdGenero INT,
     FOREIGN KEY ( IdFilme )
     REFERENCES Filmes (Id),
     FOREIGN KEY (IdGenero),
     REFERENCES Generos(Id),
     );