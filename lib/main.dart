import 'package:flutter/material.dart';
import 'alt_navigasyon.dart';
import 'ortak.dart';

void main() {
  runApp(const YemekTarifleri());
}

class YemekTarifleri extends StatelessWidget {
  const YemekTarifleri({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Yemek Tarifleri',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: turuncu, surface: krem),
        scaffoldBackgroundColor: krem,
        appBarTheme: const AppBarTheme(
          backgroundColor: krem,
          foregroundColor: koyu,
          elevation: 0,
          scrolledUnderElevation: 0,
          centerTitle: false,
          titleTextStyle: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: koyu),
        ),
        navigationBarTheme: NavigationBarThemeData(
          backgroundColor: Colors.white,
          indicatorColor: const Color(0xFFFFE8CC),
          labelTextStyle: WidgetStateProperty.all(
            const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: koyu),
          ),
        ),
      ),
      home: const AltNavigasyon(),
    );
  }
}
