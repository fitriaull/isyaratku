import 'package:flutter/material.dart';
import '../data/isyarat_repository.dart';
import '../models/huruf_isyarat.dart';
import '../widgets/duo_widgets.dart';
import '../widgets/isyarat_visual.dart';
import 'detail_huruf_screen.dart';

class KamusScreen extends StatefulWidget {
  const KamusScreen({super.key});

  @override
  State<KamusScreen> createState() => _KamusScreenState();
}

class _KamusScreenState extends State<KamusScreen> {
  List<HurufIsyarat> _hasilPencarian = IsyaratRepository.daftarAbjad;
  String _keyword = '';
  String _kategoriDipilih = 'Semua';

  void _perbaruiFilter({String? keywordBaru, String? kategoriBaru}) {
    setState(() {
      if (keywordBaru != null) _keyword = keywordBaru;
      if (kategoriBaru != null) _kategoriDipilih = kategoriBaru;
      _hasilPencarian = IsyaratRepository.cariAbjad(
        _keyword,
        kategori: _kategoriDipilih,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final daftarKategori = ['Semua', 'Modul 1', 'Modul 2', 'Modul 3', 'Modul 4', 'Modul 5'];

    return Scaffold(
      backgroundColor: const Color(0xFFF7F9FC),
      appBar: AppBar(
        title: const Text(
          'Kamus Saku BISINDO (A - Z)',
          style: TextStyle(fontWeight: FontWeight.w900, fontSize: 18),
        ),
        backgroundColor: const Color(0xFF1CB0F6),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
            child: TextField(
              onChanged: (val) => _perbaruiFilter(keywordBaru: val),
              decoration: InputDecoration(
                hintText: 'Cari huruf (A-Z) atau posisi jari...',
                prefixIcon: const Icon(Icons.search_rounded, color: Color(0xFF1CB0F6)),
                filled: true,
                fillColor: Colors.white,
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: const BorderSide(color: Color(0xFFE5E5E5), width: 2),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: const BorderSide(color: Color(0xFF1CB0F6), width: 2),
                ),
              ),
            ),
          ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            child: Row(
              children: daftarKategori.map((kat) {
                final aktif = _kategoriDipilih == kat;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: GestureDetector(
                    onTap: () => _perbaruiFilter(kategoriBaru: kat),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                      decoration: BoxDecoration(
                        color: aktif ? const Color(0xFF1CB0F6) : Colors.white,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: aktif ? const Color(0xFF1899D6) : const Color(0xFFE5E5E5),
                          width: 2,
                        ),
                      ),
                      child: Text(
                        kat,
                        style: TextStyle(
                          color: aktif ? Colors.white : const Color(0xFF555555),
                          fontWeight: FontWeight.w800,
                          fontSize: 12.5,
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 4),
          Expanded(
            child: _hasilPencarian.isEmpty
                ? const Center(child: Text('Huruf atau gestur tidak ditemukan.'))
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 6, 16, 18),
                    itemCount: _hasilPencarian.length,
                    itemBuilder: (context, index) {
                      final item = _hasilPencarian[index];
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: DuoCard(
                          padding: const EdgeInsets.all(12),
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => DetailHurufScreen(hurufData: item),
                              ),
                            );
                          },
                          child: Row(
                            children: [
                              IsyaratVisual(huruf: item.huruf, size: 56, showLabel: false),
                              const SizedBox(width: 14),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Text(
                                          'Huruf ${item.huruf}',
                                          style: const TextStyle(
                                            fontWeight: FontWeight.w900,
                                            fontSize: 16,
                                            color: Color(0xFF2B2B2B),
                                          ),
                                        ),
                                        const SizedBox(width: 8),
                                        Container(
                                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                          decoration: BoxDecoration(
                                            color: const Color(0xFFE1F5FE),
                                            borderRadius: BorderRadius.circular(8),
                                          ),
                                          child: Text(
                                            item.kelompok.split('•').first.trim(),
                                            style: const TextStyle(
                                              fontSize: 10.5,
                                              fontWeight: FontWeight.w800,
                                              color: Color(0xFF0284C7),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      item.posisiJari,
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(fontSize: 12.5, color: Color(0xFF555555)),
                                    ),
                                  ],
                                ),
                              ),
                              const Icon(Icons.chevron_right_rounded, color: Color(0xFF1CB0F6), size: 28),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}