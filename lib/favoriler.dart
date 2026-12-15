import 'package:flutter/material.dart';
import 'ortak.dart';
import 'tarif.dart';

class Favoriler extends StatelessWidget {
  const Favoriler({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Favorilerim')),
      body: ListenableBuilder(
        listenable: depo,
        builder: (context, _) {
          final liste = depo.favoriler;
          if (liste.isEmpty) {
            return const Center(
              child: Padding(
                padding: EdgeInsets.all(32),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.favorite_border, size: 48, color: Color(0xFFC9B8AC)),
                    SizedBox(height: 12),
                    Text('Henüz favori tarifin yok',
                        style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700)),
                    SizedBox(height: 4),
                    Text('Beğendiğin tariflerdeki kalbe dokun, burada toplansın.', textAlign: TextAlign.center),
                  ],
                ),
              ),
            );
          }
          return ListView.builder(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
            itemCount: liste.length,
            itemBuilder: (context, i) => TarifSatiri(tarif: liste[i]),
          );
        },
      ),
    );
  }
}
