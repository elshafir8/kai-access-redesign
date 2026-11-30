import 'package:flutter/material.dart';
import 'antar_kota.dart' as kota;
import 'antar_jakarta.dart' as jakarta;

class KeretaPage extends StatelessWidget {
  KeretaPage({super.key});

  final List<Map<String, String>> destinations = [
    {'name': 'Jakarta', 'image': 'images/jakarta.jpg'},
    {'name': 'Bandung', 'image': 'images/bandung.jpg'},
    {'name': 'Jogjakarta', 'image': 'images/jogja.jpg'},
    {'name': 'Semarang', 'image': 'images/semarang.jpg'},
    {'name': 'Surabaya', 'image': 'images/surabaya.jpg'},
  ];

  Widget menuIcon(BuildContext context, IconData icon, String label, Color color1, Color color2, [Widget? page]) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        GestureDetector(
          onTap: () {
            if (page != null) {
              Navigator.push(context, MaterialPageRoute(builder: (context) => page));
            }
          },
          child: Column(
            children: [
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [color1, color2],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Center(
                  child: Icon(icon, color: Colors.white, size: 30),
                ),
              ),
              const SizedBox(height: 6),
              SizedBox(
                height: 40,
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 80),
                  child: Text(
                    label,
                    style: const TextStyle(fontSize: 13, color: Colors.white),
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Kotak maroon besar
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(0),
              margin: const EdgeInsets.only(bottom: 32),
              decoration: BoxDecoration(
                color: const Color(0xFF800000),
                borderRadius: BorderRadius.circular(5),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Padding(
                    padding: EdgeInsets.fromLTRB(16, 16, 16, 0),
                    child: Text(
                      "Kereta",
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Text(
                      "Layanan Kereta dari Train Ex",
                      style: TextStyle(fontSize: 16, color: Colors.white.withOpacity(0.85)),
                    ),
                  ),
                  const SizedBox(height: 15),
                  // Kotak putih/transparan untuk menu ikon
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 0),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 8),
                      decoration: BoxDecoration(
                        color: const Color(0xFFC0C0C0).withOpacity(0.5), 
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          menuIcon(
                            context,
                            Icons.train,
                            'Antar Kota',
                            const Color.fromARGB(255, 130, 0, 0),
                            const Color.fromARGB(255, 255, 55, 55),
                            kota.AntarKotaPage(),
                          ),
                          menuIcon(
                            context,
                            Icons.directions_railway,
                            'Lokal',
                            const Color.fromARGB(255, 193, 49, 49),
                            const Color.fromARGB(255, 166, 0, 0),
                          ),
                          menuIcon(
                            context,
                            Icons.directions_subway,
                            'Commuter Line',
                            const Color.fromARGB(255, 183, 10, 10),
                            const Color.fromARGB(255, 166, 0, 0),
                          ),
                          menuIcon(
                            context,
                            Icons.tram,
                            'LRT',
                            const Color.fromARGB(255, 251, 0, 0),
                            const Color.fromARGB(255, 131, 0, 0),
                          ),
                          menuIcon(
                            context,
                            Icons.airplanemode_active,
                            'Bandara',
                            const Color.fromARGB(255, 193, 49, 49),
                            const Color.fromARGB(255, 180, 40, 40),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            ),
            const SizedBox(height: 2),
            // Tujuan Populer di luar Container
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Tujuan Populer", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 12),
                  Column(
                    children: destinations.map((dest) {
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 12.0),
                        child: GestureDetector(
                          onTap: () {
                            if (dest['name'] == 'Jakarta') {
                              Navigator.push(
                                context,
                                MaterialPageRoute(builder: (context) => jakarta.AntarJakartaPage()),
                              );
                            }
                            // Tambahkan else if untuk kota lain kalau mau navigasi
                          },
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(16),
                            child: Stack(
                              alignment: Alignment.topLeft,
                              children: [
                                Image.asset(
                                  dest['image']!,
                                  width: double.infinity,
                                  height: 160,
                                  fit: BoxFit.cover,
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(top: 6.0, left: 8.0),
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
                                    child: Text(
                                      dest['name']!,
                                      style: const TextStyle(
                                        color: Color.fromARGB(255, 255, 255, 255),
                                        fontSize: 22,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}