import 'package:flutter/material.dart';

class RekapKeterlambatanPage extends StatefulWidget {
  const RekapKeterlambatanPage({super.key});

  @override
  State<RekapKeterlambatanPage> createState() => _RekapKeterlambatanPageState();
}

class _RekapKeterlambatanPageState extends State<RekapKeterlambatanPage> {
  // Simulasi data gabungan kelas 10 & 11
  final List<Map<String, String>> _dataTerlambat = [
    {"nama": "ALENA LAKIRA (Kelas 10)", "tanggal": "8 April 2026"},
    {"nama": "Adellia Indra (Kelas 11)", "tanggal": "8 April 2026"},
    {"nama": "Ahmad Firdausy Ahla (Kelas 11)", "tanggal": "9 April 2026"},
    {"nama": "ARYA DWI HERWANTO (Kelas 10)", "tanggal": "10 April 2026"},
  ];

  String _tanggalTerpilih = "8 April 2026"; // Default tanggal

  @override
  Widget build(BuildContext context) {
    // Filter data berdasarkan tanggal yang dipilih
    final filteredData = _dataTerlambat
        .where((item) => item['tanggal'] == _tanggalTerpilih)
        .toList();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          "Rekap Keterlambatan",
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: const Color(0xFF162A5A),
        elevation: 0,
      ),
      body: Column(
        children: [
          // Bagian Pilihan Tanggal
          Container(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "PILIH TANGGAL",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.grey,
                  ),
                ),
                const SizedBox(height: 10),
                DropdownButtonFormField<String>(
                  value: _tanggalTerpilih,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    contentPadding: const EdgeInsets.symmetric(horizontal: 15),
                  ),
                  items: ["8 April 2026", "9 April 2026", "10 April 2026"]
                      .map(
                        (date) =>
                            DropdownMenuItem(value: date, child: Text(date)),
                      )
                      .toList(),
                  onChanged: (val) => setState(() => _tanggalTerpilih = val!),
                ),
              ],
            ),
          ),

          // Daftar Siswa Terlambat
          Expanded(
            child: filteredData.isEmpty
                ? const Center(
                    child: Text("Tidak ada siswa terlambat di tanggal ini."),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    itemCount: filteredData.length,
                    itemBuilder: (context, index) => Card(
                      margin: const EdgeInsets.only(bottom: 10),
                      child: ListTile(
                        leading: const Icon(
                          Icons.warning_amber_rounded,
                          color: Colors.red,
                        ),
                        title: Text(filteredData[index]['nama']!),
                        subtitle: Text(filteredData[index]['tanggal']!),
                      ),
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}
