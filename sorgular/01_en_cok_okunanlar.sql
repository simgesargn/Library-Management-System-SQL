-- En çok ödünç alınan kitaplar. Eşitlik olursa ikisi de aynı sırada görünür.
SELECT DENSE_RANK() OVER (ORDER BY COUNT(l.id) DESC) AS sira,
       b.title,
       COUNT(l.id) AS odunc_sayisi
FROM books b
JOIN loans l ON l.book_id = b.id
GROUP BY b.id, b.title
ORDER BY sira, b.title;
