import 'package:flutter/material.dart';
import 'AnaSayfa.dart';
import 'favoriler.dart';
import 'list.dart';
import 'tarif.dart';

class AltNavigasyon extends StatefulWidget {
  const AltNavigasyon({super.key});

  @override
  State<AltNavigasyon> createState() => _AltNavigasyonState();
}

class _AltNavigasyonState extends State<AltNavigasyon> {
  int _currentIndex = 0;

  void _sekmeyeGit(int index) => setState(() => _currentIndex = index);

  @override
  Widget build(BuildContext context) {
    final sayfalar = [
      AnaSayfa(tumTarifler: () => _sekmeyeGit(1)),
      const ListOrnek(),
      const Favoriler(),
    ];

    return Scaffold(
      body: sayfalar[_currentIndex],
      bottomNavigationBar: ListenableBuilder(
        listenable: depo,
        builder: (context, _) => NavigationBar(
          selectedIndex: _currentIndex,
          onDestinationSelected: _sekmeyeGit,
          destinations: [
            const NavigationDestination(
                icon: Icon(Icons.explore_outlined), selectedIcon: Icon(Icons.explore), label: 'Keşfet'),
            const NavigationDestination(
                icon: Icon(Icons.menu_book_outlined), selectedIcon: Icon(Icons.menu_book), label: 'Tarifler'),
            NavigationDestination(
              icon: Badge(
                isLabelVisible: depo.favoriler.isNotEmpty,
                label: Text('${depo.favoriler.length}'),
                child: const Icon(Icons.favorite_border),
              ),
              selectedIcon: const Icon(Icons.favorite),
              label: 'Favoriler',
            ),
          ],
        ),
      ),
    );
  }
}
