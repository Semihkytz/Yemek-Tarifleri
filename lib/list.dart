import 'package:flutter/material.dart';
import 'ortak.dart';
import 'tarif.dart';

class ListOrnek extends StatefulWidget {
  const ListOrnek({super.key});

  @override
  State<ListOrnek> createState() => _ListOrnekState();
}

class _ListOrnekState extends State<ListOrnek> {
  final TextEditingController _arama = TextEditingController();
  String _kategori = 'Tümü';

  @override
  void dispose() {
    _arama.dispose();
    super.dispose();
  }

  // Yeni tarif ekleme penceresi (diyalog)
  Future<void> _yeniTarifEkle() async {
    final ad = TextEditingController();
    final sure = TextEditingController(text: '30');
    String kategori = 'Ana Yemek';
    final formKey = GlobalKey<FormState>();

    final eklendi = await showDialog<bool>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: const Text('Yeni tarif ekle'),
          content: Form(
            key: formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(
                  controller: ad,
                  autofocus: true,
                  decoration: const InputDecoration(labelText: 'Tarif adı'),
                  validator: (v) => (v == null || v.trim().isEmpty) ? 'Tarif adı boş olamaz' : null,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: sure,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(labelText: 'Hazırlama süresi', suffixText: 'dk'),
                  validator: (v) => int.tryParse(v ?? '') == null ? 'Dakika olarak bir sayı girin' : null,
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  initialValue: kategori,
                  decoration: const InputDecoration(labelText: 'Kategori'),
                  items: [
                    for (final k in kategoriler.skip(1)) DropdownMenuItem(value: k, child: Text(k)),
                  ],
                  onChanged: (v) => setDialogState(() => kategori = v ?? kategori),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('İptal')),
            FilledButton(
              onPressed: () {
                if (formKey.currentState!.validate()) Navigator.pop(context, true);
              },
              child: const Text('Ekle'),
            ),
          ],
        ),
      ),
    );

    if (eklendi == true) {
      depo.ekle(Tarif(
        ad: ad.text.trim(),
        kategori: kategori,
        sureDk: int.parse(sure.text),
        porsiyon: 4,
        zorluk: 'Orta',
        ozet: 'Senin eklediğin tarif.',
        malzemeler: const [],
        adimlar: const [],
      ));
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('"${ad.text.trim()}" tariflerine eklendi')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tariflerim')),
      body: ListenableBuilder(
        listenable: depo,
        builder: (context, _) {
          final liste = depo.filtrele(arama: _arama.text, kategori: _kategori);
          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
                child: TextField(
                  controller: _arama,
                  onChanged: (_) => setState(() {}),
                  decoration: InputDecoration(
                    hintText: 'Tarif ya da malzeme ara',
                    prefixIcon: const Icon(Icons.search),
                    suffixIcon: _arama.text.isEmpty
                        ? null
                        : IconButton(
                            tooltip: 'Aramayı temizle',
                            icon: const Icon(Icons.close),
                            onPressed: () => setState(_arama.clear),
                          ),
                    filled: true,
                    fillColor: Colors.white,
                    contentPadding: const EdgeInsets.symmetric(vertical: 14),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: const BorderSide(color: Color(0xFFF1E4D8)),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: const BorderSide(color: Color(0xFFF1E4D8)),
                    ),
                  ),
                ),
              ),
              SizedBox(
                height: 48,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  children: [
                    for (final k in kategoriler)
                      Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: ChoiceChip(
                          label: Text(k),
                          selected: _kategori == k,
                          showCheckmark: false,
                          selectedColor: koyu,
                          backgroundColor: Colors.white,
                          side: const BorderSide(color: Color(0xFFF1E4D8)),
                          labelStyle: TextStyle(
                            color: _kategori == k ? Colors.white : koyu,
                            fontWeight: FontWeight.w600,
                          ),
                          onSelected: (_) => setState(() => _kategori = k),
                        ),
                      ),
                  ],
                ),
              ),
              Expanded(
                child: liste.isEmpty
                    ? const _BosDurum()
                    : ListView.builder(
                        padding: const EdgeInsets.fromLTRB(16, 8, 16, 96),
                        itemCount: liste.length,
                        itemBuilder: (context, index) => TarifSatiri(tarif: liste[index]),
                      ),
              ),
            ],
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _yeniTarifEkle,
        backgroundColor: turuncu,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add),
        label: const Text('Tarif ekle'),
      ),
    );
  }
}

class _BosDurum extends StatelessWidget {
  const _BosDurum();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Padding(
        padding: EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.search_off, size: 48, color: Color(0xFFC9B8AC)),
            SizedBox(height: 12),
            Text('Bu aramaya uyan tarif yok', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700)),
            SizedBox(height: 4),
            Text('Başka bir kelime dene ya da kategoriyi değiştir.', textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}
