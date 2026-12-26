-- Kütüphane veritabanı (PostgreSQL)
-- Tekrar çalıştırabilmek için önce eski şemayı siliyorum.
DROP SCHEMA IF EXISTS kutuphane CASCADE;
CREATE SCHEMA kutuphane;
SET search_path TO kutuphane;

CREATE TABLE students (
    id            SERIAL PRIMARY KEY,
    name          VARCHAR(100) NOT NULL,
    surname       VARCHAR(100) NOT NULL,
    email         VARCHAR(100) NOT NULL UNIQUE,
    gsm           VARCHAR(20)  NOT NULL,
    register_date DATE NOT NULL DEFAULT CURRENT_DATE
);

CREATE TABLE staff (
    id       SERIAL PRIMARY KEY,
    name     VARCHAR(100) NOT NULL,
    surname  VARCHAR(100) NOT NULL,
    position VARCHAR(100) NOT NULL,
    email    VARCHAR(100) UNIQUE
);

CREATE TABLE categories (
    id   SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE authors (
    id   SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL
);

CREATE TABLE publishers (
    id   SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE books (
    id             SERIAL PRIMARY KEY,
    title          VARCHAR(200) NOT NULL,
    category_id    INTEGER NOT NULL REFERENCES categories(id),
    publisher_id   INTEGER REFERENCES publishers(id),
    published_year INTEGER CHECK (published_year BETWEEN 1400 AND 2100)
);

-- Bir kitabın birden çok yazarı olabilir. Aynı eşleşme iki kez girilemez.
CREATE TABLE book_authors (
    book_id   INTEGER NOT NULL REFERENCES books(id)   ON DELETE CASCADE,
    author_id INTEGER NOT NULL REFERENCES authors(id) ON DELETE RESTRICT,
    PRIMARY KEY (book_id, author_id)
);

CREATE TABLE loans (
    id          SERIAL PRIMARY KEY,
    student_id  INTEGER NOT NULL REFERENCES students(id),
    book_id     INTEGER NOT NULL REFERENCES books(id),
    staff_id    INTEGER REFERENCES staff(id),
    loan_date   DATE NOT NULL DEFAULT CURRENT_DATE,
    due_date    DATE NOT NULL,
    return_date DATE,
    CHECK (due_date >= loan_date),
    CHECK (return_date IS NULL OR return_date >= loan_date)
);

-- Kitap geri gelmeden ikinci kez ödünç verilemesin.
CREATE UNIQUE INDEX loans_acik_kitap ON loans (book_id) WHERE return_date IS NULL;
CREATE INDEX loans_ogrenci ON loans (student_id);

CREATE TABLE fines (
    id      SERIAL PRIMARY KEY,
    loan_id INTEGER NOT NULL REFERENCES loans(id),
    amount  NUMERIC(6,2) NOT NULL CHECK (amount > 0),
    reason  VARCHAR(20) NOT NULL CHECK (reason IN ('Gecikme', 'Hasar', 'Kayıp')),
    paid    BOOLEAN NOT NULL DEFAULT FALSE,
    UNIQUE (loan_id, reason)
);

-- İlk sürümde books.available diye bir sütun vardı ve elle güncelleniyordu.
-- Rafta olup olmadığı zaten loans tablosundan anlaşılıyor, o yüzden view yaptım.
CREATE VIEW book_status AS
SELECT b.id, b.title, l.id IS NULL AS available, l.due_date
FROM books b
LEFT JOIN loans l ON l.book_id = b.id AND l.return_date IS NULL;

-- Kitabı geri alır, geciktiyse günü 2 TL'den ceza yazar.
CREATE FUNCTION kitap_iade(p_loan_id INTEGER, p_tarih DATE DEFAULT CURRENT_DATE)
RETURNS NUMERIC
LANGUAGE plpgsql
AS $$
DECLARE
    v_son_gun DATE;
    v_ceza    NUMERIC := 0;
BEGIN
    UPDATE loans SET return_date = p_tarih
    WHERE id = p_loan_id AND return_date IS NULL
    RETURNING due_date INTO v_son_gun;

    IF NOT FOUND THEN
        RAISE EXCEPTION 'Açık ödünç kaydı yok: %', p_loan_id;
    END IF;

    IF p_tarih > v_son_gun THEN
        v_ceza := (p_tarih - v_son_gun) * 2;
        INSERT INTO fines (loan_id, amount, reason) VALUES (p_loan_id, v_ceza, 'Gecikme');
    END IF;

    RETURN v_ceza;
END;
$$;
