-- Tablonun izin vermemesi gereken şeyleri deniyorum. Biri bile geçerse dosya hata verir.
SET search_path TO kutuphane;
BEGIN;

DO $$
BEGIN
    BEGIN
        INSERT INTO loans (student_id, book_id, due_date) VALUES (1, 8, CURRENT_DATE + 14);
        RAISE EXCEPTION 'HATA: dışarıdaki kitap ikinci kez verildi';
    EXCEPTION WHEN unique_violation THEN NULL;
    END;

    BEGIN
        INSERT INTO loans (student_id, book_id, loan_date, due_date) VALUES (1, 2, '2026-05-10', '2026-05-01');
        RAISE EXCEPTION 'HATA: son gün ödünç gününden önce olabildi';
    EXCEPTION WHEN check_violation THEN NULL;
    END;

    BEGIN
        INSERT INTO fines (loan_id, amount, reason) VALUES (1, -5, 'Hasar');
        RAISE EXCEPTION 'HATA: eksi ceza yazıldı';
    EXCEPTION WHEN check_violation THEN NULL;
    END;

    BEGIN
        DELETE FROM students WHERE id = 1;
        RAISE EXCEPTION 'HATA: ödünç geçmişi olan öğrenci silindi';
    EXCEPTION WHEN foreign_key_violation THEN NULL;
    END;

    -- 24 Nisan'da gelmesi gereken kitap 29 Nisan'da geliyor: 5 gün, 10 TL
    ASSERT kitap_iade(10, '2026-04-29') = 10, 'gecikme cezası yanlış';
    ASSERT (SELECT available FROM book_status WHERE id = 8), 'iade edilen kitap rafta görünmüyor';
    ASSERT (SELECT COUNT(*) FROM fines WHERE loan_id = 10) = 1, 'ceza kaydı yok';

    -- Zamanında gelene ceza yok
    ASSERT kitap_iade(12, '2026-05-16') = 0, 'zamanında iadeye ceza yazıldı';

    BEGIN
        PERFORM kitap_iade(12);
        RAISE EXCEPTION 'HATA: aynı kitap iki kez iade edildi';
    EXCEPTION WHEN raise_exception THEN
        IF SQLERRM LIKE 'HATA%' THEN RAISE; END IF;
    END;
END;
$$;

ROLLBACK;
\echo Kurallar tamam
