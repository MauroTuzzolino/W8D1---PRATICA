-- ======================================================
-- LABORATORIO MYSQL
-- Gestione Store e Aree Geografiche
-- ======================================================
-- Questo script crea uno schema semplice con due tabelle:
-- REGION  -> contiene le informazioni sulle aree geografiche
-- STORE   -> contiene gli store dell'azienda
-- Uno store appartiene ad una sola regione
-- Una regione può avere più store
-- ======================================================


-- ======================================================
-- 1. CREAZIONE DATABASE
-- ======================================================

DROP DATABASE IF EXISTS store_management;

CREATE DATABASE store_management;

USE store_management;



-- ======================================================
-- 2. CREAZIONE TABELLA REGION
-- ======================================================
-- Questa tabella contiene le informazioni sulle aree geografiche

CREATE TABLE Region (

    id_region INT AUTO_INCREMENT PRIMARY KEY,
    city VARCHAR(100) NOT NULL,
    region_name VARCHAR(100) NOT NULL,
    geographic_area VARCHAR(100)

);



-- ======================================================
-- 3. CREAZIONE TABELLA STORE
-- ======================================================
-- Ogni store appartiene ad una regione
-- relazione uno-a-molti (Region -> Store)

CREATE TABLE Store (

    id_store INT AUTO_INCREMENT PRIMARY KEY,
    store_name VARCHAR(100) NOT NULL,
    opening_date DATE,
    address VARCHAR(150),
    id_region INT,

    CONSTRAINT fk_store_region
        FOREIGN KEY (id_region)
        REFERENCES Region(id_region)
        ON DELETE SET NULL
        ON UPDATE CASCADE

);



-- ======================================================
-- 4. INSERIMENTO DATI NELLA TABELLA REGION
-- ======================================================

INSERT INTO Region (city, region_name, geographic_area)
VALUES
('Milano', 'Lombardia', 'Nord'),
('Roma', 'Lazio', 'Centro'),
('Napoli', 'Campania', 'Sud');



-- ======================================================
-- 5. INSERIMENTO DATI NELLA TABELLA STORE
-- ======================================================

INSERT INTO Store (store_name, opening_date, address, id_region)
VALUES
('Tech Store Milano', '2018-05-10', 'Via Torino 12', 1),
('Mega Shop Roma', '2020-03-15', 'Via del Corso 45', 2),
('Smart Market Napoli', '2019-11-20', 'Via Toledo 30', 3),
('Digital Point Milano', '2022-01-10', 'Corso Buenos Aires 90', 1);



-- ======================================================
-- 6. VISUALIZZAZIONE DATI
-- ======================================================

-- Visualizza tutte le regioni
SELECT * FROM Region;

-- Visualizza tutti gli store
SELECT * FROM Store;



-- ======================================================
-- 7. JOIN TRA STORE E REGION
-- ======================================================
-- Mostra gli store con la loro area geografica

SELECT
    s.store_name,
    s.address,
    r.city,
    r.region_name,
    r.geographic_area
FROM Store s
JOIN Region r
ON s.id_region = r.id_region;



-- ======================================================
-- 8. OPERAZIONI DI UPDATE
-- ======================================================

-- Modifica il nome di uno store

UPDATE Store
SET store_name = 'Super Tech Store Milano'
WHERE id_store = 1;


-- Modifica la regione di uno store

UPDATE Store
SET id_region = 2
WHERE id_store = 4;



-- ======================================================
-- 9. OPERAZIONI DI DELETE
-- ======================================================

-- Eliminazione di uno store

DELETE FROM Store
WHERE id_store = 3;


-- Eliminazione di una regione
-- (gli store collegati avranno id_region = NULL grazie a ON DELETE SET NULL)

DELETE FROM Region
WHERE id_region = 2;



-- ======================================================
-- 10. VERIFICA FINALE DATI
-- ======================================================

SELECT * FROM Region;
SELECT * FROM Store;



-- ======================================================
-- FINE SCRIPT
-- ======================================================