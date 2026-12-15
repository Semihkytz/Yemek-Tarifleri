import 'package:flutter/material.dart';
import 'tarif.dart';
import 'tarif_detay.dart';

const Color turuncu = Color(0xFFE8590C);
const Color koyu = Color(0xFF2B1D16);
const Color krem = Color(0xFFFFF8F1);

/// Tarif fotoğrafı; fotoğrafı olmayan (kullanıcının eklediği) tariflerde kategori ikonlu bir zemin gösterir.
class TarifResmi extends StatelessWidget {
  final Tarif tarif;
  final double? height;
  const TarifResmi({super.key, required this.tarif, this.height});

  @override
  Widget build(BuildContext context) {
    final resim = tarif.resim;
    if (resim != null) {
      return Image.asset(resim, height: height, width: double.infinity, fit: BoxFit.cover);
    }
    return Container(
      height: height,
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFFFFD8A8), Color(0xFFFFA94D)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Icon(kategoriIkonu(tarif.kategori), size: 48, color: Colors.white),
    );
  }
}

void detayaGit(BuildContext context, Tarif tarif) {
  Navigator.push(context, MaterialPageRoute(builder: (context) => TarifDetay(tarif: tarif)));
}

/// Süre, porsiyon gibi küçük bilgi etiketleri.
class BilgiEtiketi extends StatelessWidget {
  final IconData ikon;
  final String metin;
  final bool acik;
  const BilgiEtiketi({super.key, required this.ikon, required this.metin, this.acik = false});

  @override
  Widget build(BuildContext context) {
    final renk = acik ? Colors.white : const Color(0xFF7A6558);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(ikon, size: 15, color: renk),
        const SizedBox(width: 4),
        Flexible(
          child: Text(metin,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(fontSize: 13, color: renk, fontWeight: FontWeight.w500)),
        ),
      ],
    );
  }
}

class FavoriButonu extends StatelessWidget {
  final Tarif tarif;
  final bool kucuk;
  const FavoriButonu({super.key, required this.tarif, this.kucuk = false});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: depo,
      builder: (context, _) {
        final favori = depo.favoriMi(tarif);
        return Material(
          color: Colors.white,
          shape: const CircleBorder(),
          elevation: 2,
          child: IconButton(
            iconSize: kucuk ? 20 : 24,
            visualDensity: kucuk ? VisualDensity.compact : VisualDensity.standard,
            tooltip: favori ? 'Favorilerden çıkar' : 'Favorilere ekle',
            onPressed: () => depo.favoriDegistir(tarif),
            icon: Icon(favori ? Icons.favorite : Icons.favorite_border,
                color: favori ? const Color(0xFFE03131) : koyu),
          ),
        );
      },
    );
  }
}

/// Listelerde kullanılan yatay tarif satırı.
class TarifSatiri extends StatelessWidget {
  final Tarif tarif;
  const TarifSatiri({super.key, required this.tarif});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 0,
      color: Colors.white,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      child: InkWell(
        onTap: () => detayaGit(context, tarif),
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(14),
                child: SizedBox(
                  width: 92,
                  height: 92,
                  child: Hero(tag: 'resim-${tarif.ad}', child: TarifResmi(tarif: tarif)),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(tarif.kategori.toUpperCase(),
                        style: const TextStyle(
                            fontSize: 11, letterSpacing: 1.1, color: turuncu, fontWeight: FontWeight.w700)),
                    const SizedBox(height: 4),
                    Text(tarif.ad,
                        style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700, color: koyu)),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 12,
                      runSpacing: 4,
                      children: [
                        BilgiEtiketi(ikon: Icons.schedule, metin: '${tarif.sureDk} dk'),
                        BilgiEtiketi(ikon: Icons.signal_cellular_alt, metin: tarif.zorluk),
                      ],
                    ),
                  ],
                ),
              ),
              FavoriButonu(tarif: tarif, kucuk: true),
            ],
          ),
        ),
      ),
    );
  }
}
