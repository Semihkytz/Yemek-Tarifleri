import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:yemek_tarifleri/main.dart';
import 'package:yemek_tarifleri/tarif.dart';

void main() {
  test('Arama malzemeye göre de filtreler', () {
    final sonuc = TarifDeposu().filtrele(arama: 'patlıcan');
    expect(sonuc.map((t) => t.ad), ['İmambayıldı']);
  });

  test('Kategori filtresi', () {
    final tatlilar = TarifDeposu().filtrele(kategori: 'Tatlı');
    expect(tatlilar.every((t) => t.kategori == 'Tatlı'), isTrue);
    expect(tatlilar.length, 2);
  });

  test('Favori ekleyip çıkarma', () {
    final d = TarifDeposu();
    final menemen = d.tarifler.firstWhere((t) => t.ad == 'Menemen');
    d.favoriDegistir(menemen);
    expect(d.favoriMi(menemen), isTrue);
    d.favoriDegistir(menemen);
    expect(d.favoriMi(menemen), isFalse);
  });

  testWidgets('Uygulama açılıyor ve Tarifler sekmesine geçiliyor', (tester) async {
    await tester.pumpWidget(const YemekTarifleri());
    expect(find.text('Bugün ne pişirelim?'), findsOneWidget);

    await tester.tap(find.text('Tarifler'));
    await tester.pumpAndSettle();
    expect(find.text('Tariflerim'), findsOneWidget);
    expect(find.byIcon(Icons.add), findsOneWidget);
  });
}
