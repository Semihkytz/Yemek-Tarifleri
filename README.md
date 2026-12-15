# 🍽️ Yemek Tarifleri

Flutter'ın temel widget'larını ve sayfalar arası geçişi öğrenmek için yaptığım küçük bir mobil uygulama (ders ödevi).

<p>
  <img src="ekran-goruntuleri/liste.jpg" alt="Tarif listesi" width="240">
  <img src="ekran-goruntuleri/detay.jpg" alt="Mercimek Çorbası tarif detayı" width="240">
</p>

## Neler var?

- **Alt gezinme çubuğu:** "Ana Sayfa" ve "Tarifler" sekmeleri (`BottomNavigationBar`).
- **Tarif listesi:** Mercimek Çorbası, Mantı, İmambayıldı gibi tarifler `ListView` ile listeleniyor.
- **Tarif ekleme:** sağ alttaki **+** butonu bir diyalog açıyor, yazılan tarif `setState` ile listeye ekleniyor.
- **Tarif detayı:** bir tarife dokununca `Navigator.push` ile görsel, hazırlama süresi ve yapılışın gösterildiği detay sayfası açılıyor.

Kullanılan widget'lar: `Scaffold`, `AppBar`, `ListView`, `ListTile`, `AlertDialog`, `TextField`, `Image.network`, `Row`, `Column`, `Container`, `SingleChildScrollView`.

## Planlanan

- Profil sekmesi: kullanıcının kaydettiği tarifler.
- Tarifleri kalıcı olarak saklamak (şu an uygulama kapanınca eklenenler siliniyor).
- Açık/koyu temaya uygun daha sade bir tasarım.

## Çalıştırma

```bash
git clone https://github.com/Semihkytz/Yemek-Tarifleri.git
cd Yemek-Tarifleri
flutter pub get
flutter run
```

## Lisans

[MIT](LICENSE)
