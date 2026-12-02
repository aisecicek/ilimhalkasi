# Play Console — Data safety cevap taslağı

Bu dosya, Play Console'daki **Data safety** formunu doldururken kullanılacak
taslaktır. Gerçek domain, KVKK metni ve hukuki onaydan sonra son kez kontrol edin.

## Genel

- Uygulama hesap oluşturmadan da gezilebilir.
- Reklam yok; üçüncü taraf analiz/izleme SDK'sı yok.
- Veriler yalnızca uygulamanın kendi sunucusunda işlenir.
- Ödeme, konum, kişiler, SMS, takvim, sağlık veya finans verisi toplanmaz.
- Kitap kapakları sunucu üzerinden Open Library / Archive.org'dan alınır; kullanıcı
  verisi bu üçüncü taraflara gönderilmez.

## Toplanan veriler

| Play kategorisi | Veri | Amaç | Zorunlu mu? |
| --- | --- | --- | --- |
| Kişisel bilgiler | E-posta adresi | Hesap yönetimi, giriş, doğrulama, şifre sıfırlama | Evet (hesap için) |
| Kişisel bilgiler | Ad / görünen ad | Profil ve topluluk özellikleri | Evet (hesap için) |
| Kişisel bilgiler | Kullanıcı kimliği | Hesap, oturum, içerik ilişkileri | Evet (hesap için) |
| Fotoğraflar ve videolar | Profil fotoğrafı, halka/meclis fotoğrafı | Profil ve topluluk görselleri | Hayır |
| Mesajlar | Uygulama içi mesajlar, meclis mesajları | Mesajlaşma özelliği | Hayır |
| Uygulama etkinliği | Alıntı, inceleme, yorum, beğeni, kaydetme, takip, raf, liste | Topluluk ve kişiselleştirme | Hayır |
| Uygulama etkinliği | Dil, tema, yazı boyutu, bildirim tercihleri | Cihaz tercihleri | Hayır |

## Paylaşım

- **Veriler üçüncü taraflarla paylaşılmıyor.**
- Sunucu barındırma sağlayıcısı yalnızca veriyi işleyen altyapı olarak düşünülmeli;
  Play formunda "shared" olarak işaretlenmez.
- Kitap kapağı istekleri kullanıcı hesabı veya e-postası içermez.

## Güvenlik

- Veriler transit halinde HTTPS ile şifrelenir (yayın domaini açıldıktan sonra).
- Şifreler PBKDF2 ile tuzlanmış özet olarak saklanır; düz metin şifre tutulmaz.
- Oturum çerezi `HttpOnly` ve `SameSite=Lax`.
- Kullanıcı uygulama içinden verisini JSON olarak dışa aktarabilir ve hesabını silebilir.

## Silme

- Uygulama içi: **Ayarlar → Kişisel verilerim → Hesabımı sil**.
- Hesap silme, kullanıcı içeriğini ve kişisel verileri kaldırır; yasal saklama
  yükümlülüğü olan kayıtlar ayrı tutulur.
- Silme talebi için ayrıca KVKK başvuru adresi kullanılabilir.

## Formda dikkat

- "Is all of the user data collected by your app encrypted in transit?" → **Evet**
  (HTTPS yayına geçtikten sonra).
- "Do you provide a way for users to request that their data is deleted?" → **Evet**.
- "Do you share user data with third parties?" → **Hayır**.
- "Does your app collect or share any of the required user data types?" → **Evet**
  (hesap ve kullanıcı içeriği için).
- Reklam kimliği kullanılmadığı için "Advertising ID" seçilmez.
