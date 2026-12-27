import 'package:flutter/material.dart';

class ImplicitAnimationPage extends StatefulWidget {
  const ImplicitAnimationPage({super.key});

  @override
  State<ImplicitAnimationPage> createState() => _ImplicitAnimationPageState();
}

class _ImplicitAnimationPageState extends State<ImplicitAnimationPage> {
  bool isExpanded = false;
  bool isVisible = true;
  bool isAligned = false;
  bool isScaled = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Implicit Animation',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Explore Implicit Animation',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Color(0xFF172554),
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Tekan tombol untuk melihat perubahan '
              'animasi secara otomatis.',
              style: TextStyle(color: Colors.black54),
            ),
            const SizedBox(height: 24),

            // 1. AnimatedContainer
            _buildSectionTitle(
              '1. AnimatedContainer',
              'Animasi perubahan ukuran, warna, dan bentuk.',
            ),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                children: [
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 600),
                    curve: Curves.easeInOut,
                    width: isExpanded ? 230 : 110,
                    height: isExpanded ? 130 : 110,
                    decoration: BoxDecoration(
                      color: isExpanded
                          ? const Color(0xFF8854D0)
                          : const Color(0xFF4776E6),
                      borderRadius: BorderRadius.circular(isExpanded ? 35 : 15),
                    ),
                    child: const Center(
                      child: Icon(
                        Icons.auto_awesome,
                        color: Colors.white,
                        size: 40,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton.icon(
                    onPressed: () {
                      setState(() {
                        isExpanded = !isExpanded;
                      });
                    },
                    icon: const Icon(Icons.open_in_full),
                    label: Text(isExpanded ? 'Kecilkan' : 'Perbesar'),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // 2. AnimatedOpacity
            _buildSectionTitle(
              '2. AnimatedOpacity',
              'Animasi untuk mengatur transparansi objek.',
            ),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                children: [
                  AnimatedOpacity(
                    duration: const Duration(milliseconds: 700),
                    opacity: isVisible ? 1.0 : 0.1,
                    curve: Curves.easeInOut,
                    child: Container(
                      width: 120,
                      height: 100,
                      decoration: BoxDecoration(
                        color: const Color(0xFF19A58C),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Icon(
                        Icons.visibility,
                        color: Colors.white,
                        size: 45,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton.icon(
                    onPressed: () {
                      setState(() {
                        isVisible = !isVisible;
                      });
                    },
                    icon: const Icon(Icons.visibility),
                    label: Text(isVisible ? 'Sembunyikan' : 'Tampilkan'),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // 3. AnimatedAlign
            _buildSectionTitle(
              '3. AnimatedAlign',
              'Animasi perpindahan posisi objek.',
            ),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                children: [
                  Container(
                    height: 130,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: const Color(0xFFF0EDFA),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: AnimatedAlign(
                      duration: const Duration(milliseconds: 600),
                      curve: Curves.easeInOut,
                      alignment: isAligned
                          ? Alignment.centerRight
                          : Alignment.centerLeft,
                      child: Container(
                        width: 65,
                        height: 65,
                        decoration: BoxDecoration(
                          color: const Color(0xFF8854D0),
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: const Icon(
                          Icons.directions_run,
                          color: Colors.white,
                          size: 35,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton.icon(
                    onPressed: () {
                      setState(() {
                        isAligned = !isAligned;
                      });
                    },
                    icon: const Icon(Icons.swap_horiz),
                    label: const Text('Pindahkan Objek'),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // 4. AnimatedScale
            _buildSectionTitle(
              '4. AnimatedScale',
              'Animasi untuk memperbesar dan memperkecil objek.',
            ),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                children: [
                  SizedBox(
                    height: 140,
                    child: Center(
                      child: AnimatedScale(
                        duration: const Duration(milliseconds: 500),
                        scale: isScaled ? 1.6 : 1.0,
                        curve: Curves.elasticOut,
                        child: Container(
                          width: 75,
                          height: 75,
                          decoration: BoxDecoration(
                            color: const Color(0xFFE05B83),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Icon(
                            Icons.favorite,
                            color: Colors.white,
                            size: 40,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 15),
                  ElevatedButton.icon(
                    onPressed: () {
                      setState(() {
                        isScaled = !isScaled;
                      });
                    },
                    icon: const Icon(Icons.zoom_in),
                    label: Text(isScaled ? 'Perkecil' : 'Perbesar'),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 28),

            // Reset seluruh animasi
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () {
                  setState(() {
                    isExpanded = false;
                    isVisible = true;
                    isAligned = false;
                    isScaled = false;
                  });
                },
                icon: const Icon(Icons.refresh),
                label: const Text('Reset Semua Animasi'),
              ),
            ),

            const SizedBox(height: 25),
            const Center(
              child: Text(
                'Implicit Animation • Flutter Demo',
                style: TextStyle(color: Colors.black38, fontSize: 12),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title, String subtitle) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
              color: Color(0xFF172554),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: const TextStyle(fontSize: 12, color: Colors.black54),
          ),
        ],
      ),
    );
  }
}
