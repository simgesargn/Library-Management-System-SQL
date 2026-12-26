-- Süresi geçtiği halde geri gelmeyenler.
-- Örnek veri sabit kaldığı için tarihi elle verdim, gerçekte CURRENT_DATE olur.
SELECT s.name || ' ' || s.surname AS ogrenci,
       b.title,
       l.due_date,
       DATE '2026-05-10' - l.due_date AS geciken_gun
FROM loans l
JOIN students s ON s.id = l.student_id
JOIN books b    ON b.id = l.book_id
WHERE l.return_date IS NULL
  AND l.due_date < DATE '2026-05-10'
ORDER BY geciken_gun DESC;
