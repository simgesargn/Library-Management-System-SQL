-- Öğrenci başına toplam ve ödenmemiş ceza.
SELECT s.name || ' ' || s.surname AS ogrenci,
       SUM(f.amount) AS toplam,
       COALESCE(SUM(f.amount) FILTER (WHERE NOT f.paid), 0) AS odenmemis
FROM fines f
JOIN loans l    ON l.id = f.loan_id
JOIN students s ON s.id = l.student_id
GROUP BY s.id, s.name, s.surname
ORDER BY odenmemis DESC, ogrenci;
