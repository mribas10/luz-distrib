--
-- Archivo generado con SQLiteStudio v3.4.18 el dc. des. 17 12:43:36 2025
--
-- Codificación de texto usada: System
--
PRAGMA foreign_keys = off;
BEGIN TRANSACTION;

-- Tabla: Autors
CREATE TABLE IF NOT EXISTS Autors (id_autor INTEGER PRIMARY KEY AUTOINCREMENT, nom_autor TEXT NOT NULL, cognoms TEXT NOT NULL, telefon INTEGER, pais TEXT);

-- Tabla: Categories
CREATE TABLE IF NOT EXISTS Categories (id_categoria INTEGER PRIMARY KEY AUTOINCREMENT, nom_categoria TEXT NOT NULL);
INSERT INTO Categories (id_categoria, nom_categoria) VALUES (1, 'Ciència');
INSERT INTO Categories (id_categoria, nom_categoria) VALUES (2, 'Filosofia');
INSERT INTO Categories (id_categoria, nom_categoria) VALUES (3, 'Matemàtiques');

-- Tabla: Clients
CREATE TABLE IF NOT EXISTS Clients (id_client INTEGER PRIMARY KEY, nom_client TEXT, cognoms TEXT, adressa TEXT, correu TEXT, telefon NUMERIC);

-- Tabla: Comandes
CREATE TABLE IF NOT EXISTS Comandes (id_comanda INTEGER PRIMARY KEY, id_client INTEGER REFERENCES Clients (id_client), data_alta DATE, data_estat DATE, id_estat NUMERIC REFERENCES Estats (id_estat));

-- Tabla: ComandesDetall
CREATE TABLE IF NOT EXISTS ComandesDetall (id_comanda INTEGER, id_linia INTEGER, id_llibre INTEGER REFERENCES Llibres (id_llibre), quantitat INTEGER, preu REAL, PRIMARY KEY (id_comanda, id_linia));

-- Tabla: Editorials
CREATE TABLE IF NOT EXISTS Editorials (id_editorial INTEGER PRIMARY KEY AUTOINCREMENT, nom_editorial TEXT NOT NULL);
INSERT INTO Editorials (id_editorial, nom_editorial) VALUES (1, 'Planeta');
INSERT INTO Editorials (id_editorial, nom_editorial) VALUES (2, 'Salvat');
INSERT INTO Editorials (id_editorial, nom_editorial) VALUES (3, 'Edb');

-- Tabla: Estats
CREATE TABLE IF NOT EXISTS Estats (id_estat INTEGER PRIMARY KEY, nom_estat TEXT);
INSERT INTO Estats (id_estat, nom_estat) VALUES (1, 'creada');
INSERT INTO Estats (id_estat, nom_estat) VALUES (2, 'en procés');
INSERT INTO Estats (id_estat, nom_estat) VALUES (3, 'demanat a edit');
INSERT INTO Estats (id_estat, nom_estat) VALUES (4, 'preparat');
INSERT INTO Estats (id_estat, nom_estat) VALUES (5, 'enviat');
INSERT INTO Estats (id_estat, nom_estat) VALUES (6, 'tancat');

-- Tabla: Llibres
CREATE TABLE IF NOT EXISTS Llibres (id_llibre INTEGER PRIMARY KEY AUTOINCREMENT, titol TEXT NOT NULL, idioma TEXT, id_autor INTEGER, id_editorial INTEGER, id_categoria INTEGER, stock NUMERIC, stock_minim INTEGER, FOREIGN KEY (id_autor) REFERENCES Autors (id_autor), FOREIGN KEY (id_editorial) REFERENCES Editorials (id_editorial), FOREIGN KEY (id_categoria) REFERENCES Categories (id_categoria));

COMMIT TRANSACTION;
PRAGMA foreign_keys = on;
