-- Ay ay ödünç sayısı ve bir önceki aya göre fark.
WITH aylik AS (
    SELECT DATE_TRUNC('month', loan_date)::date AS ay, COUNT(*) AS adet
    FROM loans
    GROUP BY 1
)
SELECT TO_CHAR(ay, 'YYYY-MM') AS ay,
       adet,
       adet - LAG(adet) OVER (ORDER BY ay) AS fark
FROM aylik
ORDER BY ay;
