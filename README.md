# Kütüphane Veritabanı

Okul kütüphanesini düşünerek kurduğum bir PostgreSQL veritabanı. Kitabı kim aldı, ne zaman getirecek, gecikti mi, cezasını ödedi mi gibi soruların cevabını SQL ile buluyorum.

İlk halinde sadece tablolar ve basit ekleme, silme komutları vardı. Sonra dönüp baktığımda bazı silme komutlarının çalışmadığını gördüm ve projeyi baştan düzenledim.

## Tablolar

```mermaid
erDiagram
    students ||--o{ loans : alir
    staff |o--o{ loans : verir
    books ||--o{ loans : verilir
    loans ||--o{ fines : dogurur
    categories ||--o{ books : icerir
    publishers |o--o{ books : basar
    books ||--o{ book_authors : ""
    authors ||--o{ book_authors : ""
```

## Neleri değiştirdim?

- **Rafta mı, değil mi?** Bunu önceden `available` sütununda elle tutuyordum. Biri güncellemeyi unutursa yanlış bilgi kalıyordu. Şimdi `book_status` görünümü ödünç kayıtlarından hesaplıyor.
- **Aynı kitap iki kişiye verilemiyor.** Geri gelmemiş kitap için ikinci kayıt açılırsa veritabanı izin vermiyor.
- **Gecikme cezası kendiliğinden yazılıyor.** `kitap_iade` fonksiyonu kitabı geri alıyor, geciktiyse gün başına 2 TL ceza ekliyor.
- **Geçmiş silinmiyor.** Kitap almış bir öğrenci silinemiyor, yoksa eski kayıtlar boşa düşerdi.

## Sorgular

| Dosya | Cevapladığı soru |
|---|---|
| `01_en_cok_okunanlar` | En çok hangi kitaplar ödünç alınmış? |
| `02_geciken_kitaplar` | Kimde, kaç gündür geciken kitap var? |
| `03_hic_alinmayanlar` | Hangi kitaplar hiç okunmamış? |
| `04_odenmemis_ceza` | Kimin ne kadar borcu var? |
| `05_aylik_degisim` | Ödünç sayısı aydan aya nasıl değişmiş? |
| `06_kategori_payi` | Hangi tür ne kadar okunuyor? |
| `07_ogrencinin_son_kitabi` | Her öğrenci en son ne almış? |
| `08_ortak_yazarli` | Birden çok yazarı olan kitaplar hangileri? |

Kategori sorgusunun sonucu:

```
 kategori | odunc | yuzde
----------+-------+-------
 Distopya |     6 |  50.0
 Çocuk    |     3 |  25.0
 Roman    |     2 |  16.7
 Bilim    |     1 |   8.3
 Şiir     |     0 |   0.0
```

## Çalıştırmak için

PostgreSQL kurulu olmalı. `01_sema.sql` her çalıştığında `kutuphane` şemasını silip yeniden kurar.

```bash
createdb kutuphane_db
export PGDATABASE=kutuphane_db PGOPTIONS="-c search_path=kutuphane,public"
psql -f 01_sema.sql
psql -f 02_ornek_veri.sql
psql -f sorgular/01_en_cok_okunanlar.sql
```

Kuralları denemek için `psql -f tests/kurallar.sql`. Yaptığı değişiklikleri sonunda geri alıyor.

Örnek verideki öğrenciler, görevliler ve yayınevleri uydurma. Küçük bir veri olduğu için sonuçlar gerçek okuma alışkanlığını göstermez.
