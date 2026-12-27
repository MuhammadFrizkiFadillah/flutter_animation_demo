import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  static const Color primaryColor = Color(0xFF3155C6);

  final List<Map<String, dynamic>> menus = const [
    {
      'title': 'Implicit Animation',
      'subtitle': 'Animasi otomatis ketika state berubah',
      'icon': Icons.animation,
      'route': '/implicit',
      'color': Color(0xFF4776E6),
    },
    {
      'title': 'Explicit Animation',
      'subtitle': 'Animasi dengan kontrol developer',
      'icon': Icons.motion_photos_on,
      'route': '/explicit',
      'color': Color(0xFF8854D0),
    },
    {
      'title': 'AnimationController',
      'subtitle': 'Mengatur jalannya animasi',
      'icon': Icons.play_circle_fill,
      'route': '/explicit',
      'color': Color(0xFFE58A35),
    },
    {
      'title': 'Page Transition',
      'subtitle': 'Transisi perpindahan halaman',
      'icon': Icons.swap_horiz,
      'route': '/transition',
      'color': Color(0xFF19A58C),
    },
    {
      'title': 'Interactive Animation',
      'subtitle': 'Animasi berdasarkan interaksi pengguna',
      'icon': Icons.touch_app,
      'route': '/interactive',
      'color': Color(0xFFE05B83),
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Animation Demo',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF3155C6), Color(0xFF7549C8)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(
                      Icons.auto_awesome,
                      color: Colors.white,
                      size: 36,
                    ),
                    const SizedBox(height: 18),
                    const Text(
                      'Flutter Animation\n& Transition',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Explore berbagai jenis animasi '
                      'dan transisi pada Flutter.',
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.9),
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 18),
                    const Text(
                      'PEMROGRAMAN MOBILE II • PERTEMUAN 9',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 28),
              const Text(
                'Animation Components',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF172554),
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'Pilih materi yang ingin kamu pelajari.',
                style: TextStyle(color: Colors.black54),
              ),
              const SizedBox(height: 18),
              ...menus.map((menu) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Material(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(18),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(18),
                      onTap: () {
                        Navigator.pushNamed(context, menu['route'] as String);
                      },
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Row(
                          children: [
                            Container(
                              width: 52,
                              height: 52,
                              decoration: BoxDecoration(
                                color: (menu['color'] as Color).withValues(
                                  alpha: 0.12,
                                ),
                                borderRadius: BorderRadius.circular(15),
                              ),
                              child: Icon(
                                menu['icon'] as IconData,
                                color: menu['color'] as Color,
                                size: 27,
                              ),
                            ),
                            const SizedBox(width: 15),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    menu['title'] as String,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 15,
                                    ),
                                  ),
                                  const SizedBox(height: 5),
                                  Text(
                                    menu['subtitle'] as String,
                                    style: const TextStyle(
                                      color: Colors.black54,
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const Icon(
                              Icons.arrow_forward_ios,
                              size: 16,
                              color: Colors.black45,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              }),
              const SizedBox(height: 20),
              const Center(
                child: Text(
                  'Flutter Animation Demo',
                  style: TextStyle(color: Colors.black38, fontSize: 12),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
