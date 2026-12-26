-- Rafta bekleyen, hiç ödünç alınmamış kitaplar.
SELECT b.title, c.name AS kategori
FROM books b
JOIN categories c ON c.id = b.category_id
WHERE NOT EXISTS (SELECT 1 FROM loans l WHERE l.book_id = b.id)
ORDER BY b.title;
