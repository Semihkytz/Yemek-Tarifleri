import 'package:flutter/material.dart';
import 'ortak.dart';
import 'tarif.dart';

class TarifDetay extends StatefulWidget {
  final Tarif tarif;
  const TarifDetay({super.key, required this.tarif});

  @override
  State<TarifDetay> createState() => _TarifDetayState();
}

class _TarifDetayState extends State<TarifDetay> {
  final Set<int> _alinanlar = {}; // işaretlenen malzemeler
  late final int _porsiyon = widget.tarif.porsiyon;

  @override
  Widget build(BuildContext context) {
    final t = widget.tarif;
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 320,
            pinned: true,
            backgroundColor: krem,
            leading: Padding(
              padding: const EdgeInsets.all(8),
              child: CircleAvatar(
                backgroundColor: Colors.white,
                child: IconButton(
                  tooltip: 'Geri',
                  icon: const Icon(Icons.arrow_back, color: koyu),
                  onPressed: () => Navigator.pop(context),
                ),
              ),
            ),
            actions: [
              Padding(padding: const EdgeInsets.only(right: 12), child: FavoriButonu(tarif: t, kucuk: true)),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  Hero(tag: 'resim-${t.ad}', child: TarifResmi(tarif: t)),
                  // Fotoğrafın altında içeriğe yuvarlak geçiş
                  Positioned(
                    left: 0,
                    right: 0,
                    bottom: -1,
                    child: Container(
                      height: 28,
                      decoration: const BoxDecoration(
                        color: krem,
                        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(t.kategori.toUpperCase(),
                      style: const TextStyle(
                          color: turuncu, fontWeight: FontWeight.w700, letterSpacing: 1.2, fontSize: 12)),
                  const SizedBox(height: 6),
                  Text(t.ad, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w800, color: koyu)),
                  const SizedBox(height: 6),
                  Text(t.ozet, style: const TextStyle(fontSize: 15, color: Color(0xFF7A6558), height: 1.4)),
                  const SizedBox(height: 18),
                  Row(
                    children: [
                      _Kutucuk(ikon: Icons.schedule, ust: '${t.sureDk} dk', alt: 'Süre'),
                      const SizedBox(width: 10),
                      _Kutucuk(ikon: Icons.signal_cellular_alt, ust: t.zorluk, alt: 'Zorluk'),
                      const SizedBox(width: 10),
                      _Kutucuk(ikon: Icons.people_outline, ust: '$_porsiyon kişi', alt: 'Porsiyon'),
                    ],
                  ),
                  const SizedBox(height: 26),
                  Row(
                    children: [
                      const Text('Malzemeler',
                          style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: koyu)),
                      const Spacer(),
                      if (t.malzemeler.isNotEmpty)
                        Text('${_alinanlar.length}/${t.malzemeler.length} hazır',
                            style: const TextStyle(color: Color(0xFF9C8A7E))),
                    ],
                  ),
                  const SizedBox(height: 8),
                  if (t.malzemeler.isEmpty)
                    const Text('Bu tarife henüz malzeme eklenmedi.')
                  else
                    for (var i = 0; i < t.malzemeler.length; i++)
                      CheckboxListTile(
                        value: _alinanlar.contains(i),
                        onChanged: (v) => setState(() => v! ? _alinanlar.add(i) : _alinanlar.remove(i)),
                        contentPadding: EdgeInsets.zero,
                        dense: true,
                        controlAffinity: ListTileControlAffinity.leading,
                        activeColor: turuncu,
                        title: Text(
                          t.malzemeler[i],
                          style: TextStyle(
                            fontSize: 15,
                            color: _alinanlar.contains(i) ? const Color(0xFFB0A196) : koyu,
                            decoration: _alinanlar.contains(i) ? TextDecoration.lineThrough : null,
                          ),
                        ),
                      ),
                  const SizedBox(height: 22),
                  const Text('Yapılışı', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: koyu)),
                  const SizedBox(height: 12),
                  if (t.adimlar.isEmpty)
                    const Text('Yapılış adımları henüz eklenmedi.')
                  else
                    for (var i = 0; i < t.adimlar.length; i++)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 14),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CircleAvatar(
                              radius: 14,
                              backgroundColor: const Color(0xFFFFE8CC),
                              child: Text('${i + 1}',
                                  style: const TextStyle(
                                      color: turuncu, fontWeight: FontWeight.w800, fontSize: 13)),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(t.adimlar[i],
                                  style: const TextStyle(fontSize: 15, height: 1.45, color: koyu)),
                            ),
                          ],
                        ),
                      ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Kutucuk extends StatelessWidget {
  final IconData ikon;
  final String ust;
  final String alt;
  const _Kutucuk({required this.ikon, required this.ust, required this.alt});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xFFF1E4D8)),
        ),
        child: Column(
          children: [
            Icon(ikon, color: turuncu, size: 20),
            const SizedBox(height: 6),
            Text(ust, style: const TextStyle(fontWeight: FontWeight.w800, color: koyu)),
            Text(alt, style: const TextStyle(fontSize: 12, color: Color(0xFF9C8A7E))),
          ],
        ),
      ),
    );
  }
}
