-- Hangi kategori ne kadar okunuyor? Hiç okunmayan kategori de 0 ile listede kalır.
SELECT c.name AS kategori,
       COUNT(l.id) AS odunc,
       ROUND(100.0 * COUNT(l.id) / SUM(COUNT(l.id)) OVER (), 1) AS yuzde
FROM categories c
LEFT JOIN books b ON b.category_id = c.id
LEFT JOIN loans l ON l.book_id = b.id
GROUP BY c.id, c.name
ORDER BY odunc DESC, kategori;
