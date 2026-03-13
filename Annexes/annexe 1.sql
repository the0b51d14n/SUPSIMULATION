CREATE DATABASE NewWorld;
USE NewWorld;

CREATE TABLE Pays (
    id_pays INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100),
    continent VARCHAR(50),
    population BIGINT,
    surface FLOAT,
    pib BIGINT,
    regime VARCHAR(50)
);

CREATE TABLE Ville (
    id_ville INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100),
    population INT,
    id_pays INT,
    FOREIGN KEY (id_pays) REFERENCES Pays(id_pays)
);

CREATE TABLE Armee (
    id_armee INT AUTO_INCREMENT PRIMARY KEY,
    nb_soldats INT,
    nb_chars INT,
    nb_avions INT,
    nb_sous_marins INT,
    budget_militaire BIGINT,
    id_pays INT,
    FOREIGN KEY (id_pays) REFERENCES Pays(id_pays)
);

CREATE TABLE Alliance (
    id_alliance INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100),
    date_creation DATE
);

CREATE TABLE Pays_Alliance (
    id_pays INT,
    id_alliance INT,
    PRIMARY KEY (id_pays, id_alliance),
    FOREIGN KEY (id_pays) REFERENCES Pays(id_pays),
    FOREIGN KEY (id_alliance) REFERENCES Alliance(id_alliance)
);

CREATE TABLE Guerre (
    id_guerre INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100),
    date_debut DATE,
    date_fin DATE
);

CREATE TABLE Pays_Guerre (
    id_pays INT,
    id_guerre INT,
    role VARCHAR(50),
    PRIMARY KEY (id_pays, id_guerre),
    FOREIGN KEY (id_pays) REFERENCES Pays(id_pays),
    FOREIGN KEY (id_guerre) REFERENCES Guerre(id_guerre)
);

CREATE TABLE Bataille (
    id_bataille INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100),
    date_bataille DATE,
    id_guerre INT,
    id_ville INT,
    FOREIGN KEY (id_guerre) REFERENCES Guerre(id_guerre),
    FOREIGN KEY (id_ville) REFERENCES Ville(id_ville)
);

CREATE TABLE Ressource (
    id_ressource INT AUTO_INCREMENT PRIMARY KEY,
    type VARCHAR(50),
    quantite INT,
    id_pays INT,
    FOREIGN KEY (id_pays) REFERENCES Pays(id_pays)
);