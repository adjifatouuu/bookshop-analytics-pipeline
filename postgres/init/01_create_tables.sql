-- Création des tables RAW

CREATE TABLE IF NOT EXISTS category (
    id SERIAL PRIMARY KEY,
    intitule VARCHAR(255),
    created_at TIMESTAMP DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS books (
    id SERIAL PRIMARY KEY,
    category_id INTEGER REFERENCES category(id),
    code VARCHAR(50),
    intitule VARCHAR(255),
    isbn_10 VARCHAR(10),
    isbn_13 VARCHAR(13),
    created_at TIMESTAMP DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS customers (
    id SERIAL PRIMARY KEY,
    code VARCHAR(50),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    created_at TIMESTAMP DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS factures (
    id SERIAL PRIMARY KEY,
    code VARCHAR(50),
    date_edit VARCHAR(8),
    customers_id INTEGER REFERENCES customers(id),
    qte_totale INTEGER,
    total_amount FLOAT,
    total_paid FLOAT,
    created_at TIMESTAMP DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS ventes (
    id SERIAL PRIMARY KEY,
    code VARCHAR(50),
    date_edit VARCHAR(8),
    factures_id INTEGER REFERENCES factures(id),
    books_id INTEGER REFERENCES books(id),
    pu FLOAT,
    qte INTEGER,
    created_at TIMESTAMP DEFAULT NOW()
);