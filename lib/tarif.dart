import 'package:flutter/material.dart';

/// Bir tarifin tüm bilgileri.
class Tarif {
  final String ad;
  final String kategori;
  final int sureDk;
  final int porsiyon;
  final String zorluk;
  final String? resim; // assets/tarifler/... ya da null (kullanıcının eklediği tarifler)
  final String ozet;
  final List<String> malzemeler;
  final List<String> adimlar;

  const Tarif({
    required this.ad,
    required this.kategori,
    required this.sureDk,
    required this.porsiyon,
    required this.zorluk,
    required this.ozet,
    required this.malzemeler,
    required this.adimlar,
    this.resim,
  });
}

const List<String> kategoriler = ['Tümü', 'Çorba', 'Ana Yemek', 'Zeytinyağlı', 'Kahvaltı', 'Tatlı'];

IconData kategoriIkonu(String kategori) {
  switch (kategori) {
    case 'Çorba':
      return Icons.soup_kitchen_outlined;
    case 'Ana Yemek':
      return Icons.dinner_dining_outlined;
    case 'Zeytinyağlı':
      return Icons.eco_outlined;
    case 'Kahvaltı':
      return Icons.egg_alt_outlined;
    case 'Tatlı':
      return Icons.cake_outlined;
    default:
      return Icons.restaurant_menu;
  }
}

/// Uygulamanın tek veri kaynağı: tarif listesi ve favoriler.
/// ChangeNotifier sayesinde bir sayfada yapılan değişiklik (favori, yeni tarif) diğer sayfalara da yansır.
class TarifDeposu extends ChangeNotifier {
  final List<Tarif> _tarifler = List.of(_baslangicTarifleri);
  final Set<String> _favoriler = {'Sütlaç'};

  List<Tarif> get tarifler => List.unmodifiable(_tarifler);
  List<Tarif> get favoriler => _tarifler.where((t) => _favoriler.contains(t.ad)).toList();

  bool favoriMi(Tarif t) => _favoriler.contains(t.ad);

  void favoriDegistir(Tarif t) {
    if (!_favoriler.remove(t.ad)) _favoriler.add(t.ad);
    notifyListeners();
  }

  void ekle(Tarif t) {
    _tarifler.insert(0, t);
    notifyListeners();
  }

  List<Tarif> filtrele({String arama = '', String kategori = 'Tümü'}) {
    final q = arama.trim().toLowerCase();
    return _tarifler.where((t) {
      final kategoriUyar = kategori == 'Tümü' || t.kategori == kategori;
      final aramaUyar = q.isEmpty ||
          t.ad.toLowerCase().contains(q) ||
          t.malzemeler.any((m) => m.toLowerCase().contains(q));
      return kategoriUyar && aramaUyar;
    }).toList();
  }
}

final TarifDeposu depo = TarifDeposu();

const List<Tarif> _baslangicTarifleri = [
  Tarif(
    ad: 'Mercimek Çorbası',
    kategori: 'Çorba',
    sureDk: 30,
    porsiyon: 4,
    zorluk: 'Kolay',
    resim: 'assets/tarifler/mercimek.jpg',
    ozet: 'Kırmızı mercimek, soğan ve havuçla pürüzsüz, klasik bir çorba.',
    malzemeler: [
      '1,5 su bardağı kırmızı mercimek',
      '1 adet kuru soğan',
      '1 adet havuç',
      '1 yemek kaşığı un',
      '2 yemek kaşığı tereyağı',
      '6 su bardağı sıcak su',
      'Tuz, kimyon, pul biber',
    ],
    adimlar: [
      'Mercimekleri suyu berraklaşana kadar yıkayın.',
      'Tereyağında doğranmış soğanı ve havucu 3-4 dakika kavurun, unu ekleyip 1 dakika daha karıştırın.',
      'Mercimeği ve sıcak suyu ekleyin, mercimekler dağılana kadar yaklaşık 20 dakika pişirin.',
      'Blenderdan geçirip tuz ve kimyonla tatlandırın.',
      'Üzerine pul biberli tereyağı gezdirerek limonla servis edin.',
    ],
  ),
  Tarif(
    ad: 'Mantı',
    kategori: 'Ana Yemek',
    sureDk: 90,
    porsiyon: 4,
    zorluk: 'Zor',
    resim: 'assets/tarifler/manti.jpg',
    ozet: 'Kıymalı küçük bohçalar, sarımsaklı yoğurt ve salçalı tereyağı sosuyla.',
    malzemeler: [
      '3 su bardağı un',
      '1 adet yumurta',
      '1 su bardağı ılık su',
      '250 g kıyma',
      '1 adet rendelenmiş soğan',
      '2 su bardağı yoğurt, 2 diş sarımsak',
      '2 yemek kaşığı tereyağı, 1 tatlı kaşığı salça',
    ],
    adimlar: [
      'Un, yumurta, su ve tuzla sert bir hamur yoğurup 20 dakika dinlendirin.',
      'Kıymayı soğan, tuz ve karabiberle yoğurun.',
      'Hamuru ince açın, küçük kareler kesip ortalarına harç koyun ve bohça şeklinde kapatın.',
      'Mantıları kaynayan tuzlu suda yüzeye çıkana kadar haşlayın.',
      'Sarımsaklı yoğurt ve salçalı tereyağı sosuyla servis edin.',
    ],
  ),
  Tarif(
    ad: 'İmambayıldı',
    kategori: 'Zeytinyağlı',
    sureDk: 60,
    porsiyon: 4,
    zorluk: 'Orta',
    resim: 'assets/tarifler/imambayildi.jpg',
    ozet: 'Soğan ve domatesle doldurulmuş, zeytinyağında pişen patlıcanlar.',
    malzemeler: [
      '4 adet orta boy patlıcan',
      '3 adet kuru soğan',
      '4 diş sarımsak',
      '2 adet domates',
      '2 adet sivri biber',
      'Yarım su bardağı zeytinyağı',
      'Maydanoz, tuz, şeker',
    ],
    adimlar: [
      'Patlıcanları alacalı soyup tuzlu suda 15 dakika bekletin, kurulayıp hafifçe kızartın.',
      'Soğanları piyazlık doğrayıp zeytinyağında sarımsak ve biberle yumuşatın.',
      'Doğranmış domatesi, tuzu ve bir tutam şekeri ekleyip 5 dakika pişirin, maydanozu katın.',
      'Patlıcanları ortadan yarıp harcı doldurun, üzerlerine domates dilimi koyun.',
      'Yarım bardak suyla kısık ateşte 30 dakika pişirip soğuk servis edin.',
    ],
  ),
  Tarif(
    ad: 'Menemen',
    kategori: 'Kahvaltı',
    sureDk: 15,
    porsiyon: 2,
    zorluk: 'Kolay',
    resim: 'assets/tarifler/menemen.jpg',
    ozet: 'Biber, domates ve yumurtayla tek tavada hızlı bir kahvaltı.',
    malzemeler: [
      '3 adet yumurta',
      '2 adet domates',
      '3 adet sivri biber',
      '2 yemek kaşığı tereyağı ya da zeytinyağı',
      'Tuz, pul biber',
    ],
    adimlar: [
      'Biberleri doğrayıp yağda 3 dakika soteleyin.',
      'Rendelenmiş domatesi ekleyip suyunu çekene kadar pişirin.',
      'Yumurtaları kırın, beyazı pişene kadar hafifçe karıştırın.',
      'Tuz ve pul biberle tatlandırıp sıcak servis edin.',
    ],
  ),
  Tarif(
    ad: 'Sütlaç',
    kategori: 'Tatlı',
    sureDk: 50,
    porsiyon: 6,
    zorluk: 'Orta',
    resim: 'assets/tarifler/sutlac.jpg',
    ozet: 'Fırında üzeri kızartılmış, pirinçli klasik süt tatlısı.',
    malzemeler: [
      '1 litre süt',
      'Yarım su bardağı pirinç',
      '1 su bardağı şeker',
      '2 yemek kaşığı pirinç unu',
      '1 paket vanilya',
      'Tarçın',
    ],
    adimlar: [
      'Pirinci 1 su bardağı suyla yumuşayana kadar haşlayın.',
      'Sütü ekleyip kaynatın, şekeri katın.',
      'Pirinç ununu biraz soğuk sütle açıp tencereye ekleyin, koyulaşana kadar karıştırın.',
      'Vanilyayı ekleyip kaselere paylaştırın.',
      'Su dolu fırın tepsisinde, üst ızgarada üzeri kızarana kadar pişirin.',
    ],
  ),
  Tarif(
    ad: 'Baklava',
    kategori: 'Tatlı',
    sureDk: 120,
    porsiyon: 8,
    zorluk: 'Zor',
    resim: 'assets/tarifler/baklava.jpg',
    ozet: 'İnce yufka katları, bol fıstık ve şerbetle bayram tatlısı.',
    malzemeler: [
      '40 yaprak baklavalık yufka',
      '250 g tereyağı',
      '2 su bardağı dövülmüş fıstık',
      '3 su bardağı şeker',
      '2,5 su bardağı su',
      'Birkaç damla limon suyu',
    ],
    adimlar: [
      'Şekeri suyla 15 dakika kaynatın, limonu ekleyip şerbeti soğumaya bırakın.',
      'Tepsiyi yağlayıp yufkaların yarısını her kata eritilmiş tereyağı sürerek dizin.',
      'Fıstığı serpip kalan yufkaları aynı şekilde dizin.',
      'Baklava dilimi şeklinde kesip kalan tereyağını üzerine gezdirin.',
      '180 derecede kızarana kadar pişirin, sıcak baklavaya soğuk şerbeti dökün.',
    ],
  ),
];
