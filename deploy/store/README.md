# Play Store görselleri ve mağaza metinleri

Bu klasör Play Console'a yüklenecek gerçek dosyaları ve metinleri tutar.
Demo hesap, sahte sayaç veya kurgu içerik kullanılmaz.

## Dosyalar

| Dosya | Boyut | Play alanı |
| --- | --- | --- |
| `../icons/app-icon-512.png` | 512×512 | Uygulama ikonu |
| `feature-graphic-1024x500.png` | 1024×500 | Öne çıkan grafik |
| `screenshots/01-akis.png` | 1080×1920 | Telefon ekran görüntüsü |
| `screenshots/02-kutuphane.png` | 1080×1920 | Telefon ekran görüntüsü |
| `screenshots/03-kitap.png` | 1080×1920 | Telefon ekran görüntüsü |
| `screenshots/04-halkalar.png` | 1080×1920 | Telefon ekran görüntüsü |
| `listing-tr.md` | — | Türkçe mağaza metni |
| `listing-en.md` | — | İngilizce mağaza metni |
| `data-safety.md` | — | Data safety formu cevap taslağı |
| `app-content.md` | — | App content / content rating / hedef kitle cevapları |

Play en az 2, en fazla 8 telefon ekran görüntüsü kabul eder; oran 16:9 ile 9:16
arasında olmalıdır. Buradaki görüntüler tam 9:16'dır.

## Ekran görüntüleri nasıl alındı

- Yerel sunucu (`http://127.0.0.1:8765`) ve **gerçek veritabanı** kullanıldı;
  misafir oturumunda gezilebilen ekranlar seçildi.
- Headless Edge, 540×960 CSS piksel + 2× cihaz ölçeği (1080×1920 piksel),
  mobil kullanıcı aracısı, gizli kaydırma çubuğu.
- Ekranlar: akış, kütüphane (Tasavvuf / Ahlak kategorisi seçili), bir kitabın
  gerçek alıntıları (`Nehcü'l-Belâğa`), halkalar.
- Görüntülerde kişisel veri, e-posta veya özel mesaj yok.

Yeniden üretmek için sunucu açıkken aynı adımlar tekrarlanır; ekran görüntüsü
alma betiği geliştirici makinesinde tutulur, depoya eklenmez.

## Öne çıkan grafik

`feature-graphic-1024x500.png` uygulamanın kendi markasıyla üretildi: krem
parşömen zemin, çift altın çerçeve, logo kemeri ve kitap motifi, `El Messiri`
ile "İlim Halkası", altında "Birlikte ilim yolculuğu" ve tek cümlelik tanıtım.
Fontlar uygulamadaki yerel WOFF2 dosyalarıdır; harici servis kullanılmaz.
