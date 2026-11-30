import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: Color(0xFF800000), // Maroon
        colorScheme: ColorScheme.fromSwatch(
          primarySwatch: MaterialColor(0xFF800000, {
            50: Color(0xFFFAEAEA),
            100: Color(0xFFF2C6C6),
            200: Color(0xFFE99E9E),
            300: Color(0xFFDF7575),
            400: Color(0xFFD85757),
            500: Color(0xFF800000),
            600: Color(0xFF800000),
            700: Color(0xFF800000),
            800: Color(0xFF800000),
            900: Color(0xFF800000),
          }),
          accentColor: Color(0xFFC0C0C0), // Silver
          backgroundColor: Color(0xFFF9F9F9), // Putih Abu Muda
        ).copyWith(
          secondary: Color(0xFFC0C0C0), // Silver
          background: Color(0xFFF9F9F9), // Putih Abu Muda
        ),
        scaffoldBackgroundColor: Color(0xFFF9F9F9),
        cardColor: Color(0xFFF9F9F9),
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: TicketPage(),
    );
  }
}

class TicketPage extends StatelessWidget {
  const TicketPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Color(0xFF800000), // Maroon
        title: Row(
          children: [
            Container(
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.18),
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.08),
                    blurRadius: 8,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
              padding: EdgeInsets.all(5),
              child: Icon(Icons.train, color: Colors.white, size: 28),
            ),
            SizedBox(width: 12),
            Text(
              'Tiket Saya',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w900,
                fontSize: 23,
                letterSpacing: 1.3,
                fontFamily: 'Montserrat',
                shadows: [
                  Shadow(
                    color: Colors.black.withOpacity(0.13),
                    blurRadius: 6,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
            ),
          ],
        ),
        centerTitle: false,
        titleSpacing: 30,
      ),
      body: Stack(
        children: [
          Container(
            height: 240,
            width: double.infinity,
            decoration: BoxDecoration(
              color: Color(0xFFF9F9F9),
              image: DecorationImage(
                image: AssetImage('images/Background.jpg'),
                fit: BoxFit.cover,
                colorFilter: ColorFilter.mode(Colors.black.withOpacity(0.15), BlendMode.darken),
              ),
            ),
          ),
          SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 150),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 14.0),
                  child: Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: Color(0xFFF9F9F9),
                      border: Border.all(color: Color(0xFFC0C0C0), width: 1),
                      boxShadow: [
                        BoxShadow(
                          color: Color(0xFF800000).withOpacity(0.06),
                          blurRadius: 14,
                          offset: Offset(0, 6),
                        ),
                      ],
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(20.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Layanan Tambahan',
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF800000),
                            ),
                          ),
                          SizedBox(height: 8),
                          Text(
                            'Nikmati perjalananmu dengan layanan ekstra',
                            style: TextStyle(fontSize: 15, color: Colors.grey[700]),
                          ),
                          SizedBox(height: 18),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              _ServiceIcon(icon: Icons.fastfood, label: 'RailFood', backgroundColor: Color(0xFFD91757)),
                              _ServiceIcon(icon: Icons.local_taxi, label: 'Taksi', backgroundColor: Color(0xFF117ED7)),
                              _ServiceIcon(icon: Icons.directions_bus, label: 'Bus', backgroundColor: Color(0xFF55D822)),
                              _ServiceIcon(icon: Icons.hotel, label: 'Hotel', backgroundColor: Color(0xFF9D0EA4)),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 20),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 14.0),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: Color(0xFFF9F9F9),
                      border: Border.all(color: Color(0xFFC0C0C0), width: 1),
                      boxShadow: [
                        BoxShadow(
                          color: Color(0xFF800000).withOpacity(0.04),
                          blurRadius: 10,
                          offset: Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 10),
                      child: DefaultTabController(
                        length: 4,
                        child: Column(
                          children: [
                            Align(  
                              alignment: Alignment.centerLeft,
                              child: TabBar(
                                  isScrollable: false,
                                  labelPadding: EdgeInsets.symmetric(horizontal:6),
                                  indicator: BoxDecoration(
                                    borderRadius: BorderRadius.circular(12),
                                    color: Color(0xFFC0C0C0).withOpacity(0.18),
                                ),
                                indicatorColor: Color(0xFF800000),
                                labelColor: Color(0xFF800000),
                                unselectedLabelColor: Color(0xFFC0C0C0),
                                labelStyle: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                                tabs: [
                                  Tab(child: Text('Semua')),
                                  Tab(child: Text('Antar Kota')),
                                  Tab(child: Text('Bandara')),
                                  Tab(child: Text('Lokal')),
                                  ],
                                ),
                              ),

                            Container(
                              height:240, 
                              child:TabBarView(
                                children: [
                                  SingleChildScrollView(child: Center(child: _NoTicketMessage())),
                                  SingleChildScrollView(child: Center(child: _NoTicketMessage())),
                                  SingleChildScrollView(child: Center(child: _NoTicketMessage())),
                                  SingleChildScrollView(child: Center(child: _NoTicketMessage())),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 30),
                Center(
                  child: InkWell(
                    onTap: () {},
                    borderRadius: BorderRadius.circular(30),
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 60, vertical: 18),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [Color(0xFF800000), Color(0xFFC0C0C0)],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(30),
                        boxShadow: [
                          BoxShadow(
                            color: Color(0xFF800000).withOpacity(0.13),
                            spreadRadius: 2,
                            blurRadius: 10,
                            offset: Offset(0, 6),
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.add_circle_outline, color: Colors.white, size: 24),
                          SizedBox(width: 12),
                          Text(
                            'CEK & TAMBAH TIKET',
                            style: TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                              letterSpacing: 1.1,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 40),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _NoTicketMessage() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          decoration: BoxDecoration(
            color: Color(0xFFF3F0FA),
            borderRadius: BorderRadius.circular(18),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.08),
                blurRadius: 8,
                offset: Offset(0, 2),
              ),
            ],
          ),
          padding: EdgeInsets.all(18),
          child: Image.asset(
            'images/tiket.png',
            width: 120,
            height: 120,
            fit: BoxFit.contain,
          ),
        ),
        SizedBox(height: 18),
        Text(
          'Belum Ada Tiket Yang Tersimpan',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Color(0xFF800000),
          ),
        ),
        SizedBox(height: 6),
        Text(
          'Silakan cek & tambah tiket untuk memulai perjalanan.',
          style: TextStyle(fontSize: 14, color: Colors.grey[600]),
        ),
      ],
    );
  }
}

class _ServiceIcon extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color backgroundColor;

  const _ServiceIcon({required this.icon, required this.label, required this.backgroundColor});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: LinearGradient(
              colors: [backgroundColor, backgroundColor.withOpacity(0.7)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            boxShadow: [
              BoxShadow(
                color: backgroundColor.withOpacity(0.25),
                blurRadius: 10,
                offset: Offset(0, 4),
              ),
            ],
          ),
          child: CircleAvatar(
            radius: 38,
            backgroundColor: Colors.transparent,
            child: Icon(
              icon,
              size: 32,
              color: Colors.white,
            ),
          ),
        ),
        SizedBox(height: 10),
        Text(
          label,
          style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: backgroundColor),
        ),
      ],
    );
  }
}
