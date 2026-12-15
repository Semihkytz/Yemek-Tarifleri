# 🍽️ Yemek Tarifleri

Flutter ile yazdığım tarif uygulaması. Ders ödevi olarak başladı; sonra fotoğraflı, aranabilir ve favorili bir uygulamaya dönüştürdüm.

<p>
  <img src="ekran-goruntuleri/ana.jpg" alt="Keşfet ekranı: günün tarifi ve hızlı tarifler" width="240">
  <img src="ekran-goruntuleri/liste.jpg" alt="Tarif listesi: arama ve kategori filtreleri" width="240">
  <img src="ekran-goruntuleri/detay.jpg" alt="İmambayıldı tarif detayı ve malzeme listesi" width="240">
</p>

## Neler var?

- **Keşfet:** her gün değişen "günün tarifi", 30 dakika ve altındaki hızlı tarifler, kategoriler.
- **Tarifler:** fotoğraflı tarif kartları, tarif adına ya da malzemeye göre arama (ör. "patlıcan"), Çorba / Ana Yemek / Zeytinyağlı / Kahvaltı / Tatlı filtreleri.
- **Tarif detayı:** süre, zorluk ve porsiyon bilgisi, alınan malzemeleri işaretleyebildiğin liste, numaralı yapılış adımları.
- **Favoriler:** kalbe dokunduğun tarifler ayrı sekmede toplanır, sekme ikonunda sayısı görünür.
- **Tarif ekleme:** ad, süre ve kategori soran, doğrulamalı bir form (diyalog).

Tüm sayfalar tek bir `ChangeNotifier` (`TarifDeposu`) üzerinden aynı veriyi kullanıyor; bir sayfada favoriye eklenen tarif diğerlerinde de hemen güncelleniyor.

## Dosyalar

| Dosya | İçerik |
|---|---|
| `lib/tarif.dart` | `Tarif` modeli, tarif verileri ve `TarifDeposu` |
| `lib/AnaSayfa.dart` | Keşfet sekmesi |
| `lib/list.dart` | Tarif listesi, arama, filtre ve ekleme formu |
| `lib/tarif_detay.dart` | Tarif detay sayfası |
| `lib/favoriler.dart` | Favoriler sekmesi |
| `lib/ortak.dart` | Ortak bileşenler (tarif kartı, favori butonu, renkler) |

## Planlanan

- Eklenen tarifleri ve favorileri kalıcı saklamak (şu an uygulama kapanınca sıfırlanıyor).
- Eklenen tarife fotoğraf, malzeme ve adım ekleyebilmek.
- Koyu tema.

## Çalıştırma

```bash
git clone https://github.com/Semihkytz/Yemek-Tarifleri.git
cd Yemek-Tarifleri
flutter pub get
flutter run
```

Testler: `flutter test`

Tarif fotoğrafları [Unsplash](https://unsplash.com) lisansıyla kullanılıyor.

## Lisans

[MIT](LICENSE)
