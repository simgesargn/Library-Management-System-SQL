-- Birden fazla yazarı olan kitaplar.
SELECT b.title, STRING_AGG(a.name, ', ' ORDER BY a.name) AS yazarlar
FROM books b
JOIN book_authors ba ON ba.book_id = b.id
JOIN authors a       ON a.id = ba.author_id
GROUP BY b.id, b.title
HAVING COUNT(*) > 1;
