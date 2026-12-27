import 'package:flutter/material.dart';

class InteractiveAnimationPage extends StatefulWidget {
  const InteractiveAnimationPage({super.key});

  @override
  State<InteractiveAnimationPage> createState() =>
      _InteractiveAnimationPageState();
}

class _InteractiveAnimationPageState extends State<InteractiveAnimationPage> {
  bool isPressed = false;
  bool isDragging = false;

  Offset objectPosition = Offset.zero;

  // Reset posisi objek
  void resetPosition() {
    setState(() {
      objectPosition = Offset.zero;
      isPressed = false;
      isDragging = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Interactive Animation',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Explore Interactive Animation',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Color(0xFF172554),
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Interaksi langsung dengan objek menggunakan '
              'GestureDetector.',
              style: TextStyle(color: Colors.black54),
            ),

            const SizedBox(height: 25),

            // 1. Interactive Press Animation
            _buildSectionTitle(
              '1. Press Animation',
              'Tekan dan tahan objek untuk memperbesarnya.',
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
                  GestureDetector(
                    onTapDown: (_) {
                      setState(() {
                        isPressed = true;
                      });
                    },
                    onTapUp: (_) {
                      setState(() {
                        isPressed = false;
                      });
                    },
                    onTapCancel: () {
                      setState(() {
                        isPressed = false;
                      });
                    },
                    child: AnimatedScale(
                      scale: isPressed ? 1.3 : 1.0,
                      duration: const Duration(milliseconds: 200),
                      curve: Curves.easeOut,
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        width: 110,
                        height: 110,
                        decoration: BoxDecoration(
                          color: isPressed
                              ? const Color(0xFF8854D0)
                              : const Color(0xFF4776E6),
                          borderRadius: BorderRadius.circular(
                            isPressed ? 35 : 20,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.15),
                              blurRadius: 12,
                              offset: const Offset(0, 5),
                            ),
                          ],
                        ),
                        child: const Icon(
                          Icons.touch_app,
                          color: Colors.white,
                          size: 50,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'Tekan dan tahan objek di atas!',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      color: Colors.black54,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            // 2. Interactive Drag Animation
            _buildSectionTitle(
              '2. Drag Animation',
              'Geser objek mengikuti gerakan jari.',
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
                  LayoutBuilder(
                    builder: (context, constraints) {
                      const double objectSize = 65;

                      final double maxX = constraints.maxWidth - objectSize;
                      final double maxY = 175 - objectSize;

                      final double currentX = objectPosition.dx.clamp(
                        0.0,
                        maxX,
                      );
                      final double currentY = objectPosition.dy.clamp(
                        0.0,
                        maxY,
                      );

                      return Container(
                        width: double.infinity,
                        height: 175,
                        decoration: BoxDecoration(
                          color: const Color(0xFFEAF0FF),
                          borderRadius: BorderRadius.circular(15),
                          border: Border.all(color: const Color(0xFFD4DDF7)),
                        ),
                        child: Stack(
                          children: [
                            Center(
                              child: Text(
                                isDragging
                                    ? 'Sedang digeser...'
                                    : 'Area Interaksi',
                                style: const TextStyle(
                                  color: Colors.black26,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            Positioned(
                              left: currentX,
                              top: currentY,
                              child: GestureDetector(
                                onPanStart: (_) {
                                  setState(() {
                                    isDragging = true;
                                  });
                                },
                                onPanUpdate: (details) {
                                  setState(() {
                                    objectPosition = Offset(
                                      (objectPosition.dx + details.delta.dx)
                                          .clamp(0.0, maxX),
                                      (objectPosition.dy + details.delta.dy)
                                          .clamp(0.0, maxY),
                                    );
                                  });
                                },
                                onPanEnd: (_) {
                                  setState(() {
                                    isDragging = false;
                                  });
                                },
                                child: AnimatedContainer(
                                  duration: const Duration(milliseconds: 150),
                                  width: objectSize,
                                  height: objectSize,
                                  decoration: BoxDecoration(
                                    color: isDragging
                                        ? const Color(0xFFE05B83)
                                        : const Color(0xFF19A58C),
                                    borderRadius: BorderRadius.circular(18),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black.withValues(
                                          alpha: 0.15,
                                        ),
                                        blurRadius: 8,
                                        offset: const Offset(0, 4),
                                      ),
                                    ],
                                  ),
                                  child: const Icon(
                                    Icons.open_with,
                                    color: Colors.white,
                                    size: 32,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 18),
                  const Text(
                    'Geser kotak hijau menggunakan jari.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.black54, fontSize: 13),
                  ),
                  const SizedBox(height: 12),
                  OutlinedButton.icon(
                    onPressed: resetPosition,
                    icon: const Icon(Icons.refresh),
                    label: const Text('Reset Posisi'),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            // 3. Interactive Button Animation
            _buildSectionTitle(
              '3. Interactive Button',
              'Tombol memberikan respons ketika disentuh.',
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
                  _InteractiveButton(),
                  const SizedBox(height: 15),
                  const Text(
                    'Tekan tombol untuk melihat efek animasi.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.black54, fontSize: 13),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            // Information
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: const Color(0xFFEAF0FF),
                borderRadius: BorderRadius.circular(18),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Interactive Animation Information',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: Color(0xFF3155C6),
                    ),
                  ),
                  SizedBox(height: 12),
                  Text('• GestureDetector: Mendeteksi interaksi'),
                  SizedBox(height: 6),
                  Text('• onTapDown: Mendeteksi sentuhan'),
                  SizedBox(height: 6),
                  Text('• onTapUp: Mendeteksi pelepasan sentuhan'),
                  SizedBox(height: 6),
                  Text('• onPanUpdate: Mendeteksi gerakan jari'),
                  SizedBox(height: 6),
                  Text('• AnimatedScale: Mengubah ukuran objek'),
                ],
              ),
            ),

            const SizedBox(height: 25),

            const Center(
              child: Text(
                'Interactive Animation • Flutter Demo',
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

// Widget tombol interaktif
class _InteractiveButton extends StatefulWidget {
  @override
  State<_InteractiveButton> createState() => _InteractiveButtonState();
}

class _InteractiveButtonState extends State<_InteractiveButton> {
  bool isPressed = false;
  int tapCount = 0;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) {
        setState(() {
          isPressed = true;
        });
      },
      onTapUp: (_) {
        setState(() {
          isPressed = false;
          tapCount++;
        });
      },
      onTapCancel: () {
        setState(() {
          isPressed = false;
        });
      },
      child: AnimatedScale(
        scale: isPressed ? 0.9 : 1.0,
        duration: const Duration(milliseconds: 150),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 35, vertical: 18),
          decoration: BoxDecoration(
            color: isPressed
                ? const Color(0xFF8854D0)
                : const Color(0xFF3155C6),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            children: [
              const Icon(Icons.favorite, color: Colors.white, size: 30),
              const SizedBox(height: 8),
              Text(
                'Tap Me!',
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                'Jumlah tekan: $tapCount',
                style: const TextStyle(color: Colors.white70, fontSize: 12),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
