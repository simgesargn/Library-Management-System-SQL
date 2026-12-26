-- Kişilerin hepsi uydurma, e-postalar example.com, telefonlar kullanılmayan numaralar.
SET search_path TO kutuphane;

INSERT INTO students (name, surname, email, gsm, register_date) VALUES
    ('Deniz',  'Örnek',  'deniz@example.com',  '+900000000001', '2026-01-12'),
    ('Ece',    'Deneme', 'ece@example.com',    '+900000000002', '2026-01-20'),
    ('Mert',   'Temsil', 'mert@example.com',   '+900000000003', '2026-02-03'),
    ('Zeynep', 'Misal',  'zeynep@example.com', '+900000000004', '2026-02-18'),
    ('Kerem',  'Taslak', 'kerem@example.com',  '+900000000005', '2026-03-09'),
    ('Nil',    'Kurgu',  'nil@example.com',    '+900000000006', '2026-04-01');

INSERT INTO staff (name, surname, position, email) VALUES
    ('Aslı', 'Raf',   'Kütüphaneci', 'asli@example.com'),
    ('Onur', 'Kayıt', 'Görevli',     'onur@example.com');

INSERT INTO categories (name) VALUES ('Roman'), ('Distopya'), ('Çocuk'), ('Bilim'), ('Şiir');

INSERT INTO authors (name) VALUES
    ('Charles Dickens'), ('Victor Hugo'), ('Roald Dahl'), ('George Orwell'),
    ('Antoine de Saint-Exupéry'), ('Terry Pratchett'), ('Neil Gaiman'), ('Carl Sagan');

INSERT INTO publishers (name) VALUES ('Yayınevi A'), ('Yayınevi B'), ('Yayınevi C');

INSERT INTO books (title, category_id, publisher_id, published_year) VALUES
    ('Büyük Umutlar',                1, 1, 1861),
    ('Sefiller',                     1, 2, 1862),
    ('Charlie''nin Çikolata Fabrikası', 3, 3, 1964),
    ('1984',                         2, 1, 1949),
    ('Küçük Prens',                  3, 2, 1943),
    ('Hayvan Çiftliği',              2, 1, 1945),
    ('Kıyamet Gösterisi',            1, 3, 1990),
    ('Kozmos',                       4, 2, 1980);

INSERT INTO book_authors (book_id, author_id) VALUES
    (1,1), (2,2), (3,3), (4,4), (5,5), (6,4), (7,6), (7,7), (8,8);

INSERT INTO loans (student_id, book_id, staff_id, loan_date, due_date, return_date) VALUES
    (1, 4, 1, '2026-02-02', '2026-02-16', '2026-02-14'),
    (2, 5, 1, '2026-02-05', '2026-02-19', '2026-02-25'),
    (3, 4, 2, '2026-02-20', '2026-03-06', '2026-03-06'),
    (1, 6, 1, '2026-03-01', '2026-03-15', '2026-03-20'),
    (4, 5, 2, '2026-03-03', '2026-03-17', '2026-03-10'),
    (2, 4, 1, '2026-03-10', '2026-03-24', '2026-03-23'),
    (5, 1, 2, '2026-03-12', '2026-03-26', '2026-04-05'),
    (4, 7, 1, '2026-04-02', '2026-04-16', '2026-04-15'),
    (1, 5, 1, '2026-04-06', '2026-04-20', '2026-04-18'),
    (3, 8, 2, '2026-04-10', '2026-04-24', NULL),
    (2, 6, 1, '2026-04-20', '2026-05-04', NULL),
    (5, 4, 2, '2026-05-02', '2026-05-16', NULL);

INSERT INTO fines (loan_id, amount, reason, paid) VALUES
    (2, 12, 'Gecikme', TRUE),
    (4, 10, 'Gecikme', FALSE),
    (7, 20, 'Gecikme', FALSE),
    (7, 35, 'Hasar',   TRUE);
