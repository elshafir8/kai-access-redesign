import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class AntarJakartaPage extends StatefulWidget {
  @override
  _AntarJakartaPageState createState() => _AntarJakartaPageState();
}

class _AntarJakartaPageState extends State<AntarJakartaPage> {
  String? stasiunAwal = 'Stasiun Awal';
  String? stasiunTujuan = 'JAKARTA';

  DateTime? tanggalPergi = DateTime.now();
  DateTime? tanggalPulang;
  bool isRoundTrip = false;

  void _pilihStasiunAwal() async {
    final hasil = await showSearch(
      context: context,
      delegate: StasiunSearchDelegate(),
    );
    if (hasil != null) {
      setState(() => stasiunAwal = hasil);
    }
  }

  void _pilihStasiunTujuan() async {
    final hasil = await showSearch(
      context: context,
      delegate: StasiunSearchDelegate(),
    );
    if (hasil != null) {
      setState(() => stasiunTujuan = hasil);
    }
  }

  void _tukarStasiun() {
    setState(() {
      final temp = stasiunAwal;
      stasiunAwal = stasiunTujuan;
      stasiunTujuan = temp;
    });
  }

  void showDateSelector() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        DateTime? selectedPergi = tanggalPergi;
        DateTime? selectedPulang = tanggalPulang;

        return StatefulBuilder(
          builder: (context, setModalState) {
            return Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    children: [
                      IconButton(
                        icon: Icon(Icons.close),
                        onPressed: () => Navigator.pop(context),
                      ),
                      SizedBox(width: 8),
                      Text("Pilih tanggal", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      Spacer(),
                    ],
                  ),
                  SizedBox(height: 12),
                  Row(
                    children: [
                      Text("Pergi", style: TextStyle(fontWeight: FontWeight.bold)),
                      Spacer(),
                      Text(DateFormat('dd MMM yyyy').format(selectedPergi!)),
                      if (isRoundTrip) ...[
                        Text("  ➜  "),
                        Text(
                          selectedPulang != null
                              ? DateFormat('dd MMM yyyy').format(selectedPulang!)
                              : '+ Tanggal Pulang',
                          style: TextStyle(
                            color: selectedPulang == null ? Color(0xFF800000) : Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ]
                    ],
                  ),
                  SizedBox(height: 16),
                  CalendarDatePicker(
                    initialDate: selectedPergi!,
                    firstDate: DateTime.now(),
                    lastDate: DateTime(2030),
                    onDateChanged: (date) {
                      setModalState(() {
                        if (!isRoundTrip) {
                          selectedPergi = date;
                        } else {
                          if (selectedPulang == null && date.isAfter(selectedPergi!)) {
                            selectedPulang = date;
                          } else {
                            selectedPergi = date;
                            selectedPulang = null;
                          }
                        }
                      });
                    },
                  ),
                  SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        tanggalPergi = selectedPergi;
                        tanggalPulang = isRoundTrip ? selectedPulang : null;
                      });
                      Navigator.pop(context);
                    },
                    style: ElevatedButton.styleFrom(
                      minimumSize: Size(double.infinity, 50),
                      backgroundColor: Color(0xFF800000),
                    ),
                    child: Text("SIMPAN", style: TextStyle(fontWeight: FontWeight.bold), selectionColor: Color.fromARGB(255, 255, 255, 255),),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Color.fromARGB(255, 134, 16, 16),
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(
          'Kereta Antar Kota',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
      ),
      body: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color.fromARGB(255, 134, 16, 16), Color.fromARGB(255, 121, 38, 38), const Color.fromARGB(255, 237, 204, 204)],
                stops: [0.0, 0.4, 0.7],
              ),
            ),
          ),
          Positioned(
            top: 350,
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(color: const Color.fromARGB(255, 239, 236, 236)),
          ),
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  SizedBox(height: 20),
                  Container(
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(255, 237, 237, 237), 
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 6)],
                    ),
                    padding: EdgeInsets.symmetric(horizontal: 14, vertical: 18),
                    child: Column(
                      children: [
                        // Stasiun Awal & Tujuan
                        Container(
                          decoration: BoxDecoration(
                            color: Color.fromARGB(255, 245, 245, 245),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          padding: EdgeInsets.all(12),
                          child: Stack(
                            children: [
                              Column(
                                children: [
                                  InkWell(
                                    onTap: _pilihStasiunAwal,
                                    child: Row(
                                      children: [
                                        Icon(Icons.train, color: Color(0xFF800000)),
                                        SizedBox(width: 8),
                                        Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text('Dari', style: TextStyle(color: Colors.black54)),
                                            SizedBox(height: 4),
                                            Text(stasiunAwal!, style: TextStyle(fontSize: 18)),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                  Divider(height: 20, thickness: 1),
                                  InkWell(
                                    onTap: _pilihStasiunTujuan,
                                    child: Row(
                                      children: [
                                        Icon(Icons.train, color: Color(0xFF800000)),
                                        SizedBox(width: 8),
                                        Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text('Ke', style: TextStyle(color: Colors.black54)),
                                            SizedBox(height: 4),
                                            Text(stasiunTujuan!, style: TextStyle(fontSize: 18)),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              Align(
                                alignment: Alignment.centerRight,
                                child: Container(
                                  margin: EdgeInsets.only(top: 44),
                                  child: InkWell(
                                    onTap: _tukarStasiun,
                                    child: CircleAvatar(
                                      backgroundColor: Color.fromARGB(255, 247, 245, 245),
                                      radius: 28,
                                      child: Icon(Icons.swap_vert, color: Color(0xFF800000)),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 16),

                        // Tanggal & Switch
                        Container(
                          decoration: BoxDecoration(
                            color: Color.fromARGB(255, 252, 251, 251),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          padding: EdgeInsets.all(12),
                          child: InkWell(
                            onTap: showDateSelector,
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Icon(Icons.calendar_today, color: Color(0xFF800000)),
                                SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text('Tanggal pergi', style: TextStyle(color: Colors.black54)),
                                      SizedBox(height: 4),
                                      Text(
                                        DateFormat('dd MMM yyyy').format(tanggalPergi!),
                                        style: TextStyle(fontSize: 18, color: Colors.black),
                                      ),
                                      if (isRoundTrip && tanggalPulang != null)
                                        Padding(
                                          padding: const EdgeInsets.only(top: 8),
                                          child: Text(
                                            "Pulang: ${DateFormat('dd MMM yyyy').format(tanggalPulang!)}",
                                            style: TextStyle(fontSize: 14, color: Colors.grey[700]),
                                          ),
                                        ),
                                    ],
                                  ),
                                ),
                                Column(
                                  children: [
                                    Text('Pulang Pergi', style: TextStyle(color: Colors.black54, fontSize: 13)),
                                    Transform.scale(
                                      scale: 0.8,
                                      child: Switch(
                                        value: isRoundTrip,
                                        onChanged: (val) {
                                          setState(() {
                                            isRoundTrip = val;
                                            if (!val) tanggalPulang = null;
                                          });
                                        },
                                        activeColor: Color(0xFF800000),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),

                        SizedBox(height: 16),
                        // Penumpang
                        Container(
                          decoration: BoxDecoration(
                            color: Color.fromARGB(255, 252, 251, 251),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          padding: EdgeInsets.all(12),
                          child: Row(
                            children: [
                              Icon(Icons.person, color: Color(0xFF800000)),
                              SizedBox(width: 12),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text("Penumpang", style: TextStyle(color: Colors.grey, fontSize: 14)),
                                  Text("1 Dewasa, 0 Bayi", style: TextStyle(fontSize: 18, color: Colors.black)),
                                ],
                              ),
                            ],
                          ),
                        ),

                        SizedBox(height: 3),
                        Row(
                          children: [
                            SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                'Penumpang bayi tidak mendapatkan kursi sendiri',
                                style: TextStyle(fontSize: 13, color: Colors.black54),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 20),

                        ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            minimumSize: Size(double.infinity, 50),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            backgroundColor: Color(0xFF800000),
                          ),
                          child: Text(
                            'CARI TIKET KA ANTAR KOTA',
                            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class StasiunSearchDelegate extends SearchDelegate<String> {
  final List<String> _semuaStasiun = [
    'PASAR SENEN (PSE)', 'BANDUNG (BD)', 'SURABAYA GUBENG (SGU)',
    'SOLOBALAPAN (SLO)', 'GAMBIR (GMR)', 'AEKLOBA (AKB)',
    'ALASTUA (ATA)', 'ARASKABU (ARB)', 'ARJASA (AJ)', 'ARJAWINANGUN'
  ];

  @override
  List<Widget> buildActions(BuildContext context) => [
        IconButton(
          icon: Icon(Icons.clear),
          onPressed: () => query = '',
        ),
      ];

  @override
  Widget buildLeading(BuildContext context) => IconButton(
        icon: Icon(Icons.arrow_back),
        onPressed: () => close(context, ''),
      );

  @override
  Widget buildResults(BuildContext context) {
    final hasil = _semuaStasiun
        .where((s) => s.toLowerCase().contains(query.toLowerCase()))
        .toList();
    return ListView.builder(
      itemCount: hasil.length,
      itemBuilder: (context, index) => ListTile(
        title: Text(hasil[index]),
        onTap: () => close(context, hasil[index]),
      ),
    );
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    final suggestion = query.isEmpty
        ? _semuaStasiun.take(5).toList()
        : _semuaStasiun
            .where((s) => s.toLowerCase().contains(query.toLowerCase()))
            .toList();
    return ListView.builder(
      itemCount: suggestion.length,
      itemBuilder: (context, index) => ListTile(
        title: Text(suggestion[index]),
        onTap: () => close(context, suggestion[index]),
      ),
    );
  }
}
