DROP DATABASE IF EXISTS NewWorld;
CREATE DATABASE NewWorld;
USE NewWorld;

CREATE TABLE Pays (
    id_pays INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    continent VARCHAR(50) NOT NULL,
    population BIGINT,
    surface FLOAT,
    pib BIGINT,
    regime VARCHAR(50)
);

CREATE TABLE Ville (
    id_ville INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    population INT,
    id_pays INT NOT NULL,
    FOREIGN KEY (id_pays) REFERENCES Pays(id_pays)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

CREATE TABLE Armee (
    id_armee INT AUTO_INCREMENT PRIMARY KEY,
    nb_soldats INT,
    nb_chars INT,
    nb_avions INT,
    nb_sous_marins INT,
    budget_militaire BIGINT,
    id_pays INT UNIQUE NOT NULL,
    FOREIGN KEY (id_pays) REFERENCES Pays(id_pays)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

CREATE TABLE Alliance (
    id_alliance INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    date_creation DATE
);

CREATE TABLE Pays_Alliance (
    id_pays INT NOT NULL,
    id_alliance INT NOT NULL,
    PRIMARY KEY (id_pays, id_alliance),
    FOREIGN KEY (id_pays) REFERENCES Pays(id_pays)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    FOREIGN KEY (id_alliance) REFERENCES Alliance(id_alliance)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

CREATE TABLE Guerre (
    id_guerre INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    date_debut DATE NOT NULL,
    date_fin DATE
);

CREATE TABLE Pays_Guerre (
    id_pays INT NOT NULL,
    id_guerre INT NOT NULL,
    role VARCHAR(50) NOT NULL,
    PRIMARY KEY (id_pays, id_guerre),
    FOREIGN KEY (id_pays) REFERENCES Pays(id_pays)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    FOREIGN KEY (id_guerre) REFERENCES Guerre(id_guerre)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

CREATE TABLE Bataille (
    id_bataille INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    date_bataille DATE NOT NULL,
    id_guerre INT NOT NULL,
    id_ville INT NOT NULL,
    FOREIGN KEY (id_guerre) REFERENCES Guerre(id_guerre)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    FOREIGN KEY (id_ville) REFERENCES Ville(id_ville)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

CREATE TABLE Ressource (
    id_ressource INT AUTO_INCREMENT PRIMARY KEY,
    type VARCHAR(50) NOT NULL,
    quantite INT,
    id_pays INT NOT NULL,
    FOREIGN KEY (id_pays) REFERENCES Pays(id_pays)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);