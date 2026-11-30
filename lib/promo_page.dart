import 'package:flutter/material.dart';
import 'promo_detail_page.dart';

void main() => runApp(MyPromoApp());

class MyPromoApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Promo Train Ex',
      theme: ThemeData(
        primaryColor: Colors.white,
        scaffoldBackgroundColor: Colors.white,
        colorScheme: ColorScheme.fromSwatch().copyWith(
          primary: Color(0xFF800000),
          secondary: Color(0xFFC0C0C0),
        ),
        fontFamily: 'Roboto',
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.white,
          elevation: 0,
          titleTextStyle: TextStyle(color: Colors.black, fontSize: 20, fontWeight: FontWeight.bold),
          iconTheme: IconThemeData(color: Colors.black),
        ),
      ),
      home: PromoPage(),
    );
  }
}

class PromoPage extends StatefulWidget {
  @override
  _PromoPageState createState() => _PromoPageState();
}

class _PromoPageState extends State<PromoPage> with SingleTickerProviderStateMixin {
  String selectedCity = 'Semua Kota';
  String selectedDuration = 'Semua Promo';
  String searchQuery = '';
  late TabController _tabController;

  final List<Map<String, dynamic>> promos = [
    {
      'image': 'images/mexolinee.jpg',
      'title': 'MEXOLIE HOTEL KEBUMEN',
      'description': 'Promo 18-19 April 2025',
      'city': 'Jakarta',
      'date': DateTime(2025, 4, 19),
    },
    {
      'image': 'images/kiyanaa.jpg',
      'title': 'KIYANA PREMIERE HOTEL BATANG',
      'description': 'Berlaku sampai 14 Januari 2026',
      'city': 'Bandung',
      'date': DateTime(2025, 4, 10),
    },
    {
      'image': 'images/assa.jpg',
      'title': 'HOTEL ASSA BANDUNG',
      'description': 'Berlaku sampai 28 Februari 2026',
      'city': 'Bandung',
      'date': DateTime(2025, 4, 10),
    },
    {
      'image': 'images/larissa.jpg',
      'title': 'LARISSA AUTHENTIC CENTER S.PARMAN',
      'description': 'Berlaku sampai 31 Desmber 2025',
      'city': 'Bandung',
      'date': DateTime(2025, 4, 10),
    },
    {
      'image': 'images/larissaaa.jpg',
      'title': 'LARISSA AUTHENTIC CENTER PANJAITAN',
      'description': 'Berlaku sampai 09 Maret 2026',
      'city': 'Bandung',
      'date': DateTime(2025, 4, 10),
    },
  ];

  final List<Map<String, dynamic>> informations = [
    {
      'image': 'images/cakrabuana.jpg',
      'title': 'KERETA API CAKRABUANA',
      'description': 'GAMBIR-CIREBON-PURWOKERTO (PP)',
    },
    {
      'image': 'images/sancakautara.jpg',
      'title': 'KERETA API SANCAKA UTARA',
      'description': 'Surabaya Pasarturi-Solo Balapan-Cilacap (PP)',
    },
    {
      'image': 'images/gunungjati.jpg',
      'title': 'GUNUNG JATI',
      'description': 'Gambir-Cirebon-Semarang Tawang Bank Jateng (PP)',
    },
  ];

  Set<String> favoritePromos = {};

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  void toggleFavorite(String title) {
    setState(() {
      if (favoritePromos.contains(title)) {
        favoritePromos.remove(title);
      } else {
        favoritePromos.add(title);
      }
    });
  }

  List<Map<String, dynamic>> get filteredPromos {
    return promos.where((promo) {
      final matchesCity = selectedCity == 'Semua Kota' || promo['city'] == selectedCity;
      final matchesSearch = promo['title'].toLowerCase().contains(searchQuery.toLowerCase());
      final DateTime promoDate = promo['date'];
      final now = DateTime.now();
      bool matchesDuration = true;

      switch (selectedDuration) {
        case '7 Hari Terakhir':
          matchesDuration = promoDate.isAfter(now.subtract(Duration(days: 7)));
          break;
        case '14 Hari Terakhir':
          matchesDuration = promoDate.isAfter(now.subtract(Duration(days: 14)));
          break;
        case '21 Hari Terakhir':
          matchesDuration = promoDate.isAfter(now.subtract(Duration(days: 21)));
          break;
        case '30 Hari Terakhir':
          matchesDuration = promoDate.isAfter(now.subtract(Duration(days: 30)));
          break;
        default:
          matchesDuration = true;
      }

      return matchesCity && matchesSearch && matchesDuration;
    }).toList();
  }

  List<Map<String, dynamic>> get filteredInformations {
    return informations.where((info) {
      final matchesSearch = info['title'].toLowerCase().contains(searchQuery.toLowerCase()) ||
          info['description'].toLowerCase().contains(searchQuery.toLowerCase());
      return matchesSearch;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xFF800000),
        elevation: 0,
        title: Padding(
          padding: const EdgeInsets.only(top: 16.0), // Geser ke bawah
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Promo',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFFF9F9F9),
                ),
              ),
              SizedBox(height: 0),
              Text(
                'Semua Promo dan Informasi Access by Train Ex',
                style: TextStyle(fontSize: 15, color: Color(0xFFF9F9F9)),
              ),
            ],
          ),
        ),
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(60), // Tinggi TabBar
          child: TabBar(
            controller: _tabController,
            indicatorColor: Color(0xFFF9F9F9),
            labelColor: Color(0xFFF9F9F9),
            unselectedLabelColor: const Color.fromARGB(255, 186, 94, 94),
            labelStyle: TextStyle(fontWeight: FontWeight.bold),
            tabs: [
              Tab(text: "Promo"),
              Tab(text: "Information"),
            ],
          ),
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Row(
              children: [
                if (_tabController.index == 0) ...[
                  Expanded(
                    child: _buildDropdown(
                      selectedCity,
                      ['Semua Kota', 'Jakarta', 'Bandung'],
                      (val) => setState(() => selectedCity = val!),
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: _buildDropdown(
                      selectedDuration,
                      [
                        'Semua Promo',
                        '7 Hari Terakhir',
                        '14 Hari Terakhir',
                        '21 Hari Terakhir',
                        '30 Hari Terakhir'
                      ],
                      (val) => setState(() => selectedDuration = val!),
                    ),
                  ),
                ] else ...[
                  Expanded(
                    child: _buildDropdown(
                      'Semua Kategori',
                      ['Semua Kategori', 'Kereta Api', 'Jalur', 'Lainnya'],
                      (val) {
                        setState(() {
                          // simpan nilai jika ingin difilter
                        });
                      },
                    ),
                  ),
                ],
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12.0),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Cari promo atau info...',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              onChanged: (val) => setState(() => searchQuery = val),
            ),
          ),
          SizedBox(height: 10),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                // Tab Promo
                filteredPromos.isEmpty
                    ? Center(child: Text("Tidak ada promo yang sesuai."))
                    : ListView(
                        children: filteredPromos.map((promo) {
                          return GestureDetector(
                            onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => DetailPage(
                                  title: promo['title'],
                                  description: promo['description'],
                                  imagePath: promo['image'],
                                ),
                              ),
                            ),
                            child: _buildPromoCard(
                              promo['image'],
                              promo['title'],
                              promo['description'],
                              isFavorited: favoritePromos.contains(promo['title']),
                              onFavorite: () => toggleFavorite(promo['title']),
                            ),
                          );
                        }).toList(),
                      ),

                // Tab Informasi
                filteredInformations.isEmpty
                    ? Center(child: Text("Tidak ada informasi yang sesuai."))
                    : ListView(
                        children: filteredInformations.map((info) {
                          return GestureDetector(
                            onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => DetailPage(
                                  title: info['title'],
                                  description: info['description'],
                                  imagePath: info['image'],
                                ),
                              ),
                            ),
                            child: _buildPromoCard(
                              info['image'],
                              info['title'],
                              info['description'],
                            ),
                          );
                        }).toList(),
                      ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDropdown(String value, List<String> items, ValueChanged<String?> onChanged) {
    return DropdownButtonFormField<String>(
      value: value,
      icon: Icon(Icons.keyboard_arrow_down, color: Color.fromARGB(255, 194, 194, 194)),
      items: items
          .map((item) => DropdownMenuItem(
              value: item,
              child: Text(item,
                  style: TextStyle(
                      color: Color.fromARGB(255, 0, 0, 0),
                      fontWeight: FontWeight.bold))))
          .toList(),
      onChanged: onChanged,
      decoration: InputDecoration(
        filled: true,
        fillColor: Colors.white,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
          borderSide: BorderSide(color: Color.fromARGB(255, 238, 239, 240), width: 1.5),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
          borderSide: BorderSide(color: Color.fromARGB(255, 238, 239, 240), width: 2),
        ),
        contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      ),
    );
  }

  Widget _buildPromoCard(String imagePath, String title, String description,
      {bool isFavorited = false, VoidCallback? onFavorite}) {
    return Card(
      margin: EdgeInsets.symmetric(horizontal: 6, vertical: 4),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 8,
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.asset(
            imagePath,
            width: double.infinity,
            height: 150,
            fit: BoxFit.cover,
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title,
                          style: TextStyle(
                              fontSize: 16, fontWeight: FontWeight.bold)),
                      SizedBox(height: 6),
                      Text(description,
                          style: TextStyle(color: Colors.grey[700])),
                    ],
                  ),
                ),
                if (onFavorite != null)
                  IconButton(
                    icon: Icon(
                      isFavorited ? Icons.bookmark : Icons.bookmark_border,
                      color: isFavorited ? Colors.orangeAccent : Colors.grey,
                    ),
                    onPressed: onFavorite,
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}