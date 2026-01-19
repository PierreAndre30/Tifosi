CREATE DATABASE IF NOT EXISTS tifosi
  DEFAULT CHARACTER SET utf8mb4
  DEFAULT COLLATE utf8mb4_unicode_ci;

CREATE USER IF NOT EXISTS 'tifosi'@'localhost'
  IDENTIFIED BY 'motdepasse_secure!';

GRANT ALL PRIVILEGES ON tifosi.* TO 'tifosi'@'localhost';
FLUSH PRIVILEGES;

USE tifosi;

CREATE TABLE marque (
    id_marque INT PRIMARY KEY,
    nom VARCHAR(45) NOT NULL UNIQUE
);

CREATE TABLE boisson (
    id_boisson INT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    id_marque INT NOT NULL,
    FOREIGN KEY (id_marque) REFERENCES marque(id_marque)
);

CREATE TABLE ingredient (
    id_ingredient INT PRIMARY KEY,
    nom VARCHAR(45) NOT NULL UNIQUE
);

CREATE TABLE focaccia (
    id_focaccia INT PRIMARY KEY,
    nom VARCHAR(45) NOT NULL,
    prix DECIMAL(5,2) NOT NULL CHECK (prix >= 0)
);

CREATE TABLE menu (
    id_menu INT PRIMARY KEY,
    prix DECIMAL(5,2) NOT NULL CHECK (prix >= 0)
);

CREATE TABLE client (
    id_client INT PRIMARY KEY,
    nom VARCHAR(45) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    code_postal INT NOT NULL
);

CREATE TABLE menu_focaccia (
    id_menu INT,
    id_focaccia INT,
    PRIMARY KEY (id_menu, id_focaccia),
    FOREIGN KEY (id_menu) REFERENCES menu(id_menu),
    FOREIGN KEY (id_focaccia) REFERENCES focaccia(id_focaccia)
);

CREATE TABLE focaccia_ingredient (
    id_focaccia INT,
    id_ingredient INT,
    quantite INT NOT NULL CHECK (quantite > 0),
    PRIMARY KEY (id_focaccia, id_ingredient),
    FOREIGN KEY (id_focaccia) REFERENCES focaccia(id_focaccia),
    FOREIGN KEY (id_ingredient) REFERENCES ingredient(id_ingredient)
);

CREATE TABLE menu_boisson (
    id_menu INT,
    id_boisson INT,
    PRIMARY KEY (id_menu, id_boisson),
    FOREIGN KEY (id_menu) REFERENCES menu(id_menu),
    FOREIGN KEY (id_boisson) REFERENCES boisson(id_boisson)
);

CREATE TABLE achat (
    id_client INT,
    id_menu INT,
    date_achat DATE NOT NULL,
    PRIMARY KEY (id_client, id_menu, date_achat),
    FOREIGN KEY (id_client) REFERENCES client(id_client),
    FOREIGN KEY (id_menu) REFERENCES menu(id_menu)
);
