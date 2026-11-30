// ignore_for_file: unused_field

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';

class BerandaPage extends StatefulWidget {
  @override
  State<BerandaPage> createState() => _BerandaPageState();
}

class _BerandaPageState extends State<BerandaPage> with TickerProviderStateMixin {
  static const Color primaryColor = Color(0xFF800000); // Maroon
  static const Color secondaryColor = Color(0xFFC0C0C0); // Silver
  static const Color backgroundColor = Color(0xFFF9F9F9); // Light gray-white
  static const Color textColorDark = Color(0xFF333333);
  static const Color textColorLight = Colors.white;

  late AnimationController _fadeController;
  late Animation<double> _fadeAnimation;
  late AnimationController _slideController;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();

    // Fade animation for content
    _fadeController = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 800),
    );
    _fadeAnimation = CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeInOut,
    );

    // Slide animation for header
    _slideController = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 500),
    );
    _slideAnimation = Tween<Offset>(
      begin: Offset(0, -0.5),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _slideController,
      curve: Curves.easeOutQuart,
    ));

    // Start animations after build
    SchedulerBinding.instance.addPostFrameCallback((_) {
      _fadeController.forward();
      _slideController.forward();
    });
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _slideController.dispose();
    super.dispose();
  }

  final List<Map<String, dynamic>> layanan = [
    {
      'icon': Icons.train,
      'label': 'Antar Kota',
      'iconColor': textColorLight,
      'gradient': LinearGradient(
        colors: [const Color.fromARGB(255, 130, 0, 0), Color.fromARGB(255, 255, 55, 55)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
    },
    {
      'icon': Icons.directions_railway,
      'label': 'Lokal',
      'iconColor': textColorLight,
      'gradient': LinearGradient(
        colors: [const Color.fromARGB(255, 193, 49, 49), Color.fromARGB(255, 166, 0, 0)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
    },
    {
      'icon': Icons.directions_subway,
      'label': 'Commuter',
      'iconColor': textColorLight,
      'gradient': LinearGradient(
        colors: [const Color.fromARGB(255, 183, 10, 10), Color.fromARGB(255, 166, 0, 0)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
    },
    {
      'icon': Icons.tram,
      'label': 'LRT',
      'iconColor': textColorLight,
      'gradient': LinearGradient(
        colors: [const Color.fromARGB(255, 251, 0, 0), Color.fromARGB(255, 131, 0, 0)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
    },
    {
      'icon': Icons.airplanemode_active,
      'label': 'Bandara',
      'iconColor': textColorLight,
      'gradient': LinearGradient(
        colors: [const Color.fromARGB(255, 193, 49, 49), Color.fromARGB(255, 180, 40, 40)],
        begin: Alignment.topLeft, 
        end: Alignment.bottomRight,
      ),
    },
    {
      'icon': Icons.electric_bolt,
      'label': 'WHOSS',
      'iconColor': textColorLight,
      'gradient': LinearGradient(
        colors: [const Color.fromARGB(255, 130, 0, 0), Color.fromARGB(255, 166, 0, 0)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
    },
  ];

  final List<Map<String, dynamic>> layananOpsiLain = [
    {
      'icon': Icons.hotel,
      'label': 'Hotel',
      'iconColor': primaryColor,
    },
    {
      'icon': Icons.credit_card,
      'label': 'Multi Trip',
      'iconColor': primaryColor,
    },
    {
      'icon': Icons.store,
      'label': 'Logistic',
      'iconColor': primaryColor,
    },
    {
      'icon': Icons.more_horiz,
      'label': 'More',
      'iconColor': primaryColor,
    },
  ];

  // Perbaiki path gambar agar konsisten dengan folder assets/images/
  final List<Map<String, String>> promos = [
    {
      'image': 'images/promo1.jpg',
      'title': '',
    },
    {
      'image': 'images/promo2.jpg',
      'title': '',
    },
    {
      'image': 'images/promo3.jpg',
      'title': '',
    },
  ];

  final List<Map<String, String>> popularDestinations = [
    {
      'image': 'images/Bukittinggi.jpg',
      'title': 'Bukittinggi',
    },
    {
      'image': 'images/bandung.jpg',
      'title': 'Bandung',
    },
    {
      'image': 'images/jakarta.jpg',
      'title': 'jakarta',
    },
    {
      'image': 'images/surabaya.jpg',
      'title': 'surabaya',
    },
  ];

  final List<Map<String, String>> informasiTerkini = [
    {
      'image': 'images/info1.jpg',
      'title': '',
    },
    {
      'image': 'images/info2.jpg',
      'title': '',
    },
    {
      'image': 'images/info3.jpg',
      'title': '',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 255, 255, 255),
      body: CustomScrollView(
        physics: BouncingScrollPhysics(),
        slivers: [
          SliverAppBar(
            expandedHeight: 220,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  // Animated gradient background
                  AnimatedContainer(
                    duration: Duration(seconds: 2),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [primaryColor, Color(0xFF600000)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                    ),
                  ),

                  // Logo and decorative elements
                  Positioned(
                    top: 20,
                    right: 20,
                    child: SlideTransition(
                      position: _slideAnimation,
                      child: Opacity(
                        opacity: 0.8,
                        child: Icon(
                          Icons.train,
                          size: 80,
                          color: Colors.white.withOpacity(0.2),
                        ),
                      ),
                    ),
                  ),

                  // Content
                  SafeArea(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          FadeTransition(
                            opacity: _fadeAnimation,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text('Welcome,',
                                        style: TextStyle(
                                            fontSize: 18,
                                            color: textColorLight)),
                                    SizedBox(height: 4),
                                    Text('Sanny Dev 👋',
                                        style: TextStyle(
                                            fontSize: 23,
                                            fontWeight: FontWeight.bold,
                                            color: textColorLight)),
                                  ],
                                ),
                                Hero(
                                  tag: 'profile-avatar',
                                  child: CircleAvatar(
                                    radius: 24,
                                    backgroundColor: Colors.white.withOpacity(0.2),
                                    child: Icon(Icons.person, color: textColorLight),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Spacer(),
                          ScaleTransition(
                            scale: _fadeAnimation,
                            child: Container(
                              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.9),
                                borderRadius: BorderRadius.circular(12),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black12,
                                    blurRadius: 8,
                                    offset: Offset(0, 2),
                                  ),
                                ],
                              ),
                              child: Row(
                                children: [
                                  Icon(Icons.search, color: primaryColor),
                                  SizedBox(width: 10),
                                  Text('Search destinations...',
                                      style: TextStyle(color: Colors.grey[600])),
                                  Spacer(),
                                  Container(
                                    padding: EdgeInsets.all(6),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFF800000),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Icon(Icons.tune, color: Colors.white, size: 20),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            backgroundColor: primaryColor,
            automaticallyImplyLeading: false,
            toolbarHeight: 0,
            elevation: 4,
          ),
          SliverToBoxAdapter(
            child: FadeTransition(
              opacity: _fadeAnimation,
              child: Column(
                children: [
                  SizedBox(height: 16),
                  _TrainEXPaySection(),
                  SizedBox(height: 20),
                  _layananSection(context),
                  SizedBox(height: 12),
                  _layananOpsiLainSection(context),
                  SizedBox(height: 20),
                  _TripPlannerSection(context),
                  SizedBox(height: 12),
                  _sectionHeaderWithButton("Special Offers", onTap: () {
                    _showSimpleMessage(context, 'Special Offers Page');
                  }),
                  _promoHorizontal(context, promos, isPromo: true),

                  // Tambahkan Popular Destinations di sini
                  _sectionHeaderWithButton("Popular Destinations", onTap: () {
                    _showSimpleMessage(context, 'Popular Destinations Page');
                  }),
                  _promoHorizontal(context, popularDestinations, isPromo: true),

                  _sectionHeaderWithButton("Latest News", onTap: () {
                    _showSimpleMessage(context, 'Latest News Page');
                  }),
                  _promoHorizontal(context, informasiTerkini, isPromo: false),
                  _sectionHeaderWithButton("Redeem Your Points", onTap: () {
                    _showSimpleMessage(context, 'Redeem Points Page');
                  }),
                  _PoinSection(onDetail: () {
                    _showSimpleMessage(context, 'Points Redemption Page');
                  }),
                  SizedBox(height: 24),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showSimpleMessage(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Anda mengunjungi: $message'),
        duration: Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
    );
  }

  Widget _TrainEXPaySection() {
    return SlideTransition(
      position: Tween<Offset>(
        begin: const Offset(0, 0.5),
        end: Offset.zero,
      ).animate(CurvedAnimation(
        parent: _fadeController,
        curve: Curves.easeOutQuart,
      )),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 20),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: const [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 10,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: primaryColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(Icons.account_balance_wallet, color: primaryColor, size: 28),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('TrainEX Wallet', style: TextStyle(color: textColorDark, fontSize: 14)),
                      const SizedBox(height: 4),
                      const Text('\Rp 125.50', style: TextStyle(
                        color: textColorDark, 
                        fontSize: 22, 
                        fontWeight: FontWeight.bold
                      )),
                      const SizedBox(height: 6),
                      // Points Information
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFFD700).withOpacity(0.2), // Gold background
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: const Color(0xFFFFD700).withOpacity(0.5),
                            width: 1,
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.stars,
                              color: Color(0xFFFF8C00), // Orange color for star
                              size: 16,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              '2,450 Points',
                              style: TextStyle(
                                color: Colors.orange[800],
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.chevron_right, color: primaryColor)
              ],
            ),
            SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _TrainEXPayMenuItem(
                  icon: Icons.qr_code_scanner,
                  label: "Scan",
                  onTap: () {},
                ),
                _TrainEXPayMenuItem(
                  icon: Icons.add_circle_outline,
                  label: "Top Up",
                  onTap: () {},
                ),
                _TrainEXPayMenuItem(
                  icon: Icons.swap_horiz,
                  label: "Transfer",
                  onTap: () {},
                ),
                _TrainEXPayMenuItem(
                  icon: Icons.history,
                  label: "History",
                  onTap: () {},
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _layananSection(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 4.0, bottom: 8.0),
            child: Text(
              'Transport Services',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: textColorDark,
              ),
            ),
          ),
          SizedBox(
            height: 110,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: layanan.length,
              separatorBuilder: (context, index) => SizedBox(width: 12),
              itemBuilder: (context, index) {
                final item = layanan[index];
                return AnimatedBuilder(
                  animation: _fadeController,
                  builder: (context, child) {
                    return Transform.translate(
                      offset: Offset(0, 20 * (1 - _fadeAnimation.value)),
                      child: Opacity(
                        opacity: _fadeAnimation.value,
                        child: child,
                      ),
                    );
                  },
                  child: _LayananButton(
                    icon: item['icon'],
                    label: item['label'],
                    iconColor: item['iconColor'],
                    gradient: item['gradient'],
                    onTap: () {
                      _showSimpleMessage(context, '${item['label']} Service');
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _layananOpsiLainSection(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 4.0, bottom: 8.0),
            child: Text(
              'Other Services',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: textColorDark,
              ),
            ),
          ),
          SizedBox(
            height: 100,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: layananOpsiLain.length,
              separatorBuilder: (context, index) => SizedBox(width: 12),
              itemBuilder: (context, index) {
                final item = layananOpsiLain[index];
                return AnimatedBuilder(
                  animation: _fadeController,
                  builder: (context, child) {
                    return Transform.translate(
                      offset: Offset(0, 20 * (1 - _fadeAnimation.value)),
                      child: Opacity(
                        opacity: _fadeAnimation.value,
                        child: child,
                      ),
                    );
                  },
                  child: _LayananButton(
                    icon: item['icon'],
                    label: item['label'],
                    iconColor: item['iconColor'],
                    gradient: LinearGradient(
                      colors: [Colors.white, secondaryColor.withOpacity(0.3)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    onTap: () {
                      _showSimpleMessage(context, '${item['label']} Service');
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _sectionHeaderWithButton(String title, {VoidCallback? onTap}) {
    return SlideTransition(
      position: Tween<Offset>(
        begin: Offset(0.5, 0),
        end: Offset.zero,
      ).animate(CurvedAnimation(
        parent: _fadeController,
        curve: Curves.easeOutQuart,
      )),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: textColorDark,
              ),
            ),
            TextButton(
              onPressed: onTap,
              style: TextButton.styleFrom(
                foregroundColor: primaryColor,
                textStyle: TextStyle(fontWeight: FontWeight.w600),
              ),
              child: Row(
                children: [
                  Text("See All"),
                  SizedBox(width: 4),
                  Icon(Icons.arrow_forward_ios, size: 14),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Perbaikan utama: gunakan Image.asset untuk menampilkan gambar asli
  Widget _promoHorizontal(BuildContext context, List<Map<String, String>> items, {bool isPromo = false}) {
    return SizedBox(
      height: 180,
      child: ListView.builder(
        padding: EdgeInsets.only(left: 20, right: 8),
        scrollDirection: Axis.horizontal,
        itemCount: items.length,
        itemBuilder: (context, index) {
          final item = items[index];
          return AnimatedBuilder(
            animation: _fadeController,
            builder: (context, child) {
              return Transform.translate(
                offset: Offset(20 * (1 - _fadeAnimation.value), 0),
                child: Opacity(
                  opacity: _fadeAnimation.value,
                  child: child,
                ),
              );
            },
            child: GestureDetector(
              onTap: () {
                _showSimpleMessage(context, item['title'] ?? 'Promo');
              },
              child: Container(
                width: 280,
                margin: EdgeInsets.only(right: 12),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 6,
                      offset: Offset(0, 3),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      // Gambar asli dari assets
                      Image.asset(
                        item['image']!,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          // Fallback jika gambar tidak ditemukan
                          return Container(
                            color: isPromo ? Color(0xFF0066CC) : Color(0xFF606060),
                            child: Center(
                              child: Icon(
                                isPromo ? Icons.local_offer : Icons.new_releases,
                                size: 50,
                                color: Colors.white.withOpacity(0.3),
                              ),
                            ),
                          );
                        },
                      ),
                      // Gradient overlay
                      Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [Colors.transparent, Colors.black.withOpacity(0.4)],
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                          ),
                        ),
                      ),
                      // Content
                      Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.end,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item['title']!,
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 18,
                              ),
                            ),
                            SizedBox(height: 8),
                            Text(
                              'Tap for details',
                              style: TextStyle(
                                color: Colors.white.withOpacity(0.8),
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _TripPlannerSection extends StatelessWidget {
  final BuildContext context;
  const _TripPlannerSection(this.context);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [_BerandaPageState.primaryColor, Color(0xFFA04040)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 8,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.calendar_month, color: Colors.white, size: 28),
          ),
          SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Plan Your Trip",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w600
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  "Create the perfect travel itinerary",
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.9),
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
          ElevatedButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Anda mengunjungi: Trip Planner')),
              );
            },
            child: Text("CREATE"),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: _BerandaPageState.primaryColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              elevation: 2,
            ),
          ),
        ],
      ),
    );
  }
}

class _PoinSection extends StatelessWidget {
  final VoidCallback? onDetail;
  const _PoinSection({this.onDetail});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF606060), _BerandaPageState.secondaryColor],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 8,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Flexible(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Redeem Your Points!',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w600
                  ),
                ),
                SizedBox(height: 6),
                Text(
                  'Exchange points for exclusive rewards and discounts',
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.9),
                    fontSize: 13
                  ),
                ),
              ],
            ),
          ),
          ElevatedButton(
            onPressed: onDetail,
            child: Text('DETAILS'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: _BerandaPageState.textColorDark,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              elevation: 2,
            ),
          ),
        ],
      ),
    );
  }
}

class _TrainEXPayMenuItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _TrainEXPayMenuItem({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: _BerandaPageState.primaryColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: _BerandaPageState.primaryColor, size: 26),
          ),
          SizedBox(height: 8),
          Text(
            label,
            style: TextStyle(
              color: _BerandaPageState.textColorDark,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

class _LayananButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color iconColor;
  final Gradient gradient;
  final VoidCallback onTap;

  const _LayananButton({
    required this.icon,
    required this.label,
    required this.iconColor,
    required this.gradient,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Container(
          width: 80,
          padding: EdgeInsets.all(8),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  gradient: gradient,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 6,
                      offset: Offset(0, 3),
                    ),
                  ],
                ),
                child: Center(
                  child: Icon(icon, color: iconColor, size: 28),
                ),
              ),
              SizedBox(height: 8),
              Text(
                label,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 12,
                  color: _BerandaPageState.textColorDark,
                  fontWeight: FontWeight.w500,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
