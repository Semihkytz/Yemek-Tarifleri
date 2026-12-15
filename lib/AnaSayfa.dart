import 'package:flutter/material.dart';
import 'ortak.dart';
import 'tarif.dart';

class AnaSayfa extends StatelessWidget {
  final VoidCallback tumTarifler;
  const AnaSayfa({super.key, required this.tumTarifler});

  String _selam() {
    final saat = DateTime.now().hour;
    if (saat < 11) return 'Günaydın';
    if (saat < 17) return 'İyi günler';
    return 'İyi akşamlar';
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: depo,
      builder: (context, _) {
        final tarifler = depo.tarifler.where((t) => t.resim != null).toList();
        // Günün tarifi her gün değişsin: yılın gününe göre seçiliyor.
        final gun = DateTime.now().difference(DateTime(DateTime.now().year)).inDays;
        final gununTarifi = tarifler[gun % tarifler.length];
        final hizli = depo.tarifler.where((t) => t.sureDk <= 30).toList();

        return SafeArea(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
            children: [
              Text('${_selam()} 👋', style: const TextStyle(fontSize: 15, color: Color(0xFF7A6558))),
              const SizedBox(height: 4),
              const Text('Bugün ne pişirelim?',
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800, color: koyu, height: 1.15)),
              const SizedBox(height: 18),
              // Arama kutusu: dokununca Tarifler sekmesine geçer
              InkWell(
                onTap: tumTarifler,
                borderRadius: BorderRadius.circular(16),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: const Color(0xFFF1E4D8)),
                  ),
                  child: const Row(
                    children: [
                      Icon(Icons.search, color: Color(0xFF7A6558)),
                      SizedBox(width: 10),
                      Text('Tarif ya da malzeme ara', style: TextStyle(color: Color(0xFF9C8A7E), fontSize: 15)),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              const _Baslik('Günün tarifi'),
              const SizedBox(height: 12),
              _OneCikanKart(tarif: gununTarifi),
              const SizedBox(height: 28),
              _Baslik('Hızlı tarifler', sag: '30 dk ve altı'),
              const SizedBox(height: 12),
              SizedBox(
                height: 200,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: hizli.length,
                  separatorBuilder: (_, _) => const SizedBox(width: 12),
                  itemBuilder: (context, i) => _KucukKart(tarif: hizli[i]),
                ),
              ),
              const SizedBox(height: 28),
              const _Baslik('Kategoriler'),
              const SizedBox(height: 12),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                  for (final k in kategoriler.skip(1))
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: const Color(0xFFF1E4D8)),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(kategoriIkonu(k), size: 18, color: turuncu),
                          const SizedBox(width: 8),
                          Text(k, style: const TextStyle(fontWeight: FontWeight.w600, color: koyu)),
                          const SizedBox(width: 6),
                          Text('${depo.tarifler.where((t) => t.kategori == k).length}',
                              style: const TextStyle(color: Color(0xFF9C8A7E))),
                        ],
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 24),
              FilledButton.icon(
                onPressed: tumTarifler,
                style: FilledButton.styleFrom(
                  backgroundColor: koyu,
                  minimumSize: const Size.fromHeight(52),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                ),
                icon: const Icon(Icons.menu_book),
                label: Text('Tüm tarifleri gör (${depo.tarifler.length})'),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _Baslik extends StatelessWidget {
  final String metin;
  final String? sag;
  const _Baslik(this.metin, {this.sag});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(metin, style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w800, color: koyu)),
        const Spacer(),
        if (sag != null) Text(sag!, style: const TextStyle(color: Color(0xFF9C8A7E), fontSize: 13)),
      ],
    );
  }
}

class _OneCikanKart extends StatelessWidget {
  final Tarif tarif;
  const _OneCikanKart({required this.tarif});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => detayaGit(context, tarif),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: SizedBox(
          height: 240,
          child: Stack(
            fit: StackFit.expand,
            children: [
              TarifResmi(tarif: tarif),
              const DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Colors.transparent, Color(0xCC1A100A)],
                    stops: [0.35, 1],
                  ),
                ),
              ),
              Positioned(top: 12, right: 12, child: FavoriButonu(tarif: tarif, kucuk: true)),
              Positioned(
                left: 18,
                right: 18,
                bottom: 16,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(tarif.ad,
                        style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w800)),
                    const SizedBox(height: 4),
                    Text(tarif.ozet,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(color: Color(0xFFF3E6DC), fontSize: 14)),
                    const SizedBox(height: 10),
                    Wrap(spacing: 14, children: [
                      BilgiEtiketi(ikon: Icons.schedule, metin: '${tarif.sureDk} dk', acik: true),
                      BilgiEtiketi(ikon: Icons.people_outline, metin: '${tarif.porsiyon} kişilik', acik: true),
                      BilgiEtiketi(ikon: Icons.signal_cellular_alt, metin: tarif.zorluk, acik: true),
                    ]),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _KucukKart extends StatelessWidget {
  final Tarif tarif;
  const _KucukKart({required this.tarif});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 160,
      child: GestureDetector(
        onTap: () => detayaGit(context, tarif),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(18),
              child: TarifResmi(tarif: tarif, height: 130),
            ),
            const SizedBox(height: 10),
            Text(tarif.ad,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 15, color: koyu)),
            const SizedBox(height: 4),
            BilgiEtiketi(ikon: Icons.schedule, metin: '${tarif.sureDk} dk · ${tarif.kategori}'),
          ],
        ),
      ),
    );
  }
}
