PRAGMA foreign_keys = OFF;

CREATE TABLE IF NOT EXISTS marka (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    nev TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS modell (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    marka_id INTEGER,
    nev TEXT NOT NULL,
    FOREIGN KEY (marka_id) REFERENCES marka(id)
);

CREATE TABLE IF NOT EXISTS felhasznalo (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    nev TEXT NOT NULL,
    email TEXT NOT NULL UNIQUE,
    szerepkor TEXT,
    telefon TEXT,
    varos TEXT
);

CREATE TABLE IF NOT EXISTS auto (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    alvazszam TEXT,
    modell_id INTEGER,
    feltolto_id INTEGER,
    kategoria TEXT,
    uzemanyag TEXT,
    valto TEXT,
    szin TEXT,
    allapot TEXT,
    evjarat INTEGER,
    ar INTEGER,
    km_ora INTEGER,
    teljesitmeny INTEGER,
    hengerurtartalom INTEGER,
    leiras TEXT,
    kep TEXT,
    kiemelt INTEGER DEFAULT 0,
    FOREIGN KEY (modell_id) REFERENCES modell(id),
    FOREIGN KEY (feltolto_id) REFERENCES felhasznalo(id)
);

CREATE TABLE IF NOT EXISTS ajanlat (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    auto_id INTEGER,
    felhasznalo_id INTEGER,
    osszeg INTEGER,
    statusz TEXT,
    uzenet TEXT,
    datum TEXT,
    FOREIGN KEY (auto_id) REFERENCES auto(id),
    FOREIGN KEY (felhasznalo_id) REFERENCES felhasznalo(id)
);

CREATE TABLE IF NOT EXISTS feltoltes (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    felhasznalo_id INTEGER,
    osszeg INTEGER,
    feltoltesi_datum TEXT,
    auto_id INTEGER,
    FOREIGN KEY (felhasznalo_id) REFERENCES felhasznalo(id),
    FOREIGN KEY (auto_id) REFERENCES auto(id)
);

CREATE TABLE IF NOT EXISTS vasarlas (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    auto_id INTEGER,
    vasarlo_id INTEGER,
    elado_id INTEGER,
    vegosszeg INTEGER,
    datum TEXT
);

INSERT INTO marka (id, nev) VALUES
    (1, 'BMW'),
    (2, 'Audi'),
    (3, 'Mercedes-Benz'),
    (4, 'Toyota'),
    (5, 'Volkswagen');

INSERT INTO modell (id, marka_id, nev) VALUES
    (1, 1, '320d'),
    (2, 1, 'X5'),
    (3, 2, 'A4'),
    (4, 3, 'C-Class'),
    (5, 4, 'Corolla');

INSERT INTO felhasznalo (id, nev, email, szerepkor, telefon, varos) VALUES
    (1, 'Admin Felhasználó', 'admin@autotrade.hu', 'admin', '06301234567', 'Budapest'),
    (2, 'Kovács Péter', 'kovacs.peter@email.hu', 'elado', '06209876543', 'Debrecen'),
    (3, 'Nagy Anna', 'nagy.anna@email.hu', 'vasarlo', '06705551234', 'Szeged');

INSERT INTO auto (id, alvazszam, modell_id, feltolto_id, kategoria, uzemanyag, valto, szin, allapot, evjarat, ar, km_ora, teljesitmeny, hengerurtartalom, leiras, kep, kiemelt) VALUES
    (1, 'WBA8E9C50HK123456', 1, 2, 'szemelyauto', 'dizel', 'automatikus', 'Fekete', 'hasznalt', 2018, 6500000, 145000, 190, 1995, 'Szép állapotú, szervizkönyves BMW 320d.', NULL, 1),
    (2, 'WAUZZZ8K9JA123456', 3, 2, 'szemelyauto', 'benzin', 'manualis', 'Fehér', 'hasznalt', 2019, 7200000, 89000, 150, 1984, 'Egy tulajdonos, garázsból.', NULL, 0);

INSERT INTO ajanlat (id, auto_id, felhasznalo_id, osszeg, statusz, uzenet, datum) VALUES
    (1, 1, 3, 6200000, 'folyamatban', 'Érdekelne az autó, tudunk alkudni?', '2026-11-23 08:38:42');

INSERT INTO feltoltes (id, felhasznalo_id, osszeg, feltoltesi_datum, auto_id) VALUES
    (1, 2, 0, '2026-01-15', 1),
    (2, 2, 0, '2026-02-01', 2);

PRAGMA foreign_keys = ON;
