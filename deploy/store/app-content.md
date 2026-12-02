# Play Console — App content formu cevap taslağı

Play Console'da **Policy → App content** bölümündeki bildirimler için hazır
cevaplar. Console'a siz gireceksiniz; bu dosya hangi seçeneğin işaretleneceğini
ve gerekçesini tutar.

## 1. Privacy policy

- URL: `https://<domain>/privacy` (gerçek HTTPS adresi yayına girdikten sonra).
- Uygulama içinde de **Ayarlar → Kişisel verilerim** altından aynı metne erişim var.
- Sayfa giriş gerektirmez ve `/api/privacy` ile aynı veri sorumlusu bilgisini kullanır.

## 2. Ads

- **Uygulamada reklam var mı? → Hayır.**
- Reklam ağı, reklam kimliği (Advertising ID) veya üçüncü taraf analiz SDK'sı yok.

## 3. App access

- Uygulamanın tamamı hesap gerektirmiyor; akış, kütüphane ve halkalar misafir
  olarak gezilebiliyor.
- Seçenek: **"All functionality is available without special access"**.
- Paylaşım, kaydetme ve halkaya katılma gibi işlemler ücretsiz hesap oluşturmayı
  gerektirir; inceleme sırasında gerekirse `review@...` gibi bir demo hesap
  Console'da tanımlanabilir. **Şu an tanımlı değil.**

## 4. Content rating (IARC anketi)

- Kategori: **Books / Reference** (referans, eğitim).
- Kullanıcı içeriği paylaşımı var → **"Users can interact online"** ve
  **"Users can share content"** işaretlenir.
- Şiddet, cinsellik, küfür, kumar, uyuşturucu, korku içeriği yok.
- Konum, kişi listesi, kamera/mikrofon erişimi istenmez.
- Tahmini sonuç: her yaş için uygun (3+ / Everyone).

## 5. Target audience

- Hedef yaş grubu: **18+** seçilmesi önerilir (kullanıcı içeriği ve topluluk
  özellikleri nedeniyle). 13+ seçilirse çocuklara yönelik ek yükümlülükler
  (Families policy) devreye girer.
- Uygulama çocuklara özel olarak tasarlanmadı.
- **"Is your app designed for children?" → Hayır.**

## 6. News app

- **Hayır.** Haber/editoryal yayın uygulaması değildir.

## 7. COVID-19 contact tracing / status

- **Hayır.** Sağlık verisi işlenmez.

## 8. Data safety

Ayrıntılı cevaplar [`data-safety.md`](data-safety.md) dosyasında.

Özet:

- Veriler transit halinde şifrelenir → **Evet** (HTTPS sonrası).
- Kullanıcı silme talebi sunulur → **Evet** (uygulama içi hesap silme + KVKK adresi).
- Üçüncü taraflarla paylaşım → **Hayır**.
- Reklam kimliği → **kullanılmıyor**.

## 9. Government app

- **Hayır.** Resmî bir devlet kurumu uygulaması değildir.

## 10. Financial features

- **Hayır.** Ödeme, kredi, sigorta veya kripto özelliği yok.

## 11. Health

- **Hayır.** Sağlık verisi veya tıbbi cihaz işlevi yok.

## 12. Store settings önerisi

| Alan | Öneri |
| --- | --- |
| Uygulama türü | Uygulama (oyun değil) |
| Kategori | Kitaplar ve Referans |
| Etiketler | Kitap, okuma, topluluk, alıntı, inceleme |
| İletişim e-postası | `cicekaise06@gmail.com` (gerçek kurumsal adres gelince değiştirilecek) |
| Web sitesi | `https://<domain>` |
| Gizlilik politikası | `https://<domain>/privacy` |
| Ülke/bölge | Türkiye öncelikli |
| Ücretsiz | Evet, uygulama içi satın alma yok |
