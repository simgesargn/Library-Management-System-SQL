-- Her öğrencinin en son aldığı kitap. Hiç almayan öğrenci boş görünür.
SELECT ogrenci, title, loan_date
FROM (
    SELECT s.id,
           s.name || ' ' || s.surname AS ogrenci,
           b.title,
           l.loan_date,
           ROW_NUMBER() OVER (PARTITION BY s.id ORDER BY l.loan_date DESC, l.id DESC) AS sira
    FROM students s
    LEFT JOIN loans l ON l.student_id = s.id
    LEFT JOIN books b ON b.id = l.book_id
) t
WHERE sira = 1
ORDER BY loan_date DESC NULLS LAST;
