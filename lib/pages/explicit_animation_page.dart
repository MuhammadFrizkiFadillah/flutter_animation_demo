import 'dart:math' as math;

import 'package:flutter/material.dart';

class ExplicitAnimationPage extends StatefulWidget {
  const ExplicitAnimationPage({super.key});

  @override
  State<ExplicitAnimationPage> createState() => _ExplicitAnimationPageState();
}

class _ExplicitAnimationPageState extends State<ExplicitAnimationPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  late Animation<double> _positionAnimation;
  late Animation<double> _scaleAnimation;
  late Animation<double> _rotationAnimation;
  late Animation<Color?> _colorAnimation;

  @override
  void initState() {
    super.initState();

    // AnimationController
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    );

    // Tween untuk menentukan nilai awal dan akhir
    _positionAnimation = Tween<double>(
      begin: -100,
      end: 100,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));

    _scaleAnimation = Tween<double>(
      begin: 0.6,
      end: 1.3,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.elasticOut));

    _rotationAnimation = Tween<double>(
      begin: 0,
      end: 2 * math.pi,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));

    _colorAnimation = ColorTween(
      begin: const Color(0xFF4776E6),
      end: const Color(0xFFE05B83),
    ).animate(_controller);
  }

  // Menghapus controller ketika halaman ditutup
  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  String get animationStatus {
    switch (_controller.status) {
      case AnimationStatus.forward:
        return 'Forward';
      case AnimationStatus.reverse:
        return 'Reverse';
      case AnimationStatus.completed:
        return 'Completed';
      case AnimationStatus.dismissed:
        return 'Stopped / Initial';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Explicit Animation',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Explore Explicit Animation',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Color(0xFF172554),
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Kontrol animasi secara langsung menggunakan '
              'AnimationController, Tween, dan Curve.',
              style: TextStyle(color: Colors.black54),
            ),

            const SizedBox(height: 25),

            // Animation Preview
            Container(
              width: double.infinity,
              height: 300,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  const Positioned(
                    top: 20,
                    child: Text(
                      'ANIMATION PREVIEW',
                      style: TextStyle(
                        fontSize: 11,
                        letterSpacing: 1.5,
                        fontWeight: FontWeight.bold,
                        color: Colors.black45,
                      ),
                    ),
                  ),

                  AnimatedBuilder(
                    animation: _controller,
                    builder: (context, child) {
                      return Transform.translate(
                        offset: Offset(_positionAnimation.value, 0),
                        child: Transform.rotate(
                          angle: _rotationAnimation.value,
                          child: Transform.scale(
                            scale: _scaleAnimation.value,
                            child: Container(
                              width: 75,
                              height: 75,
                              decoration: BoxDecoration(
                                color: _colorAnimation.value,
                                borderRadius: BorderRadius.circular(20),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withValues(alpha: 0.15),
                                    blurRadius: 15,
                                    offset: const Offset(0, 6),
                                  ),
                                ],
                              ),
                              child: const Icon(
                                Icons.auto_awesome,
                                color: Colors.white,
                                size: 40,
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),

                  Positioned(
                    bottom: 20,
                    child: Text(
                      'Status: $animationStatus',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF3155C6),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            // Animation Controls
            const Text(
              'Animation Controls',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF172554),
              ),
            ),

            const SizedBox(height: 15),

            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {
                      _controller.forward();
                    },
                    icon: const Icon(Icons.play_arrow),
                    label: const Text('Forward'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF3155C6),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {
                      _controller.reverse();
                    },
                    icon: const Icon(Icons.undo),
                    label: const Text('Reverse'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF8854D0),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 10),

            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {
                      _controller.repeat(reverse: true);
                    },
                    icon: const Icon(Icons.repeat),
                    label: const Text('Repeat'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF19A58C),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {
                      _controller.stop();
                    },
                    icon: const Icon(Icons.stop),
                    label: const Text('Stop'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFE05B5B),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 10),

            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () {
                  _controller.reset();
                },
                icon: const Icon(Icons.refresh),
                label: const Text('Reset Animation'),
              ),
            ),

            const SizedBox(height: 25),

            // Animation Information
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
                    'Animation Information',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: Color(0xFF3155C6),
                    ),
                  ),
                  SizedBox(height: 12),
                  Text('• AnimationController: Durasi 3 detik'),
                  SizedBox(height: 6),
                  Text('• Tween: Mengatur nilai awal dan akhir'),
                  SizedBox(height: 6),
                  Text('• Curve: Mengatur pola gerakan animasi'),
                  SizedBox(height: 6),
                  Text('• AnimatedBuilder: Memperbarui tampilan'),
                  SizedBox(height: 6),
                  Text('• Transform: Mengatur gerakan dan rotasi'),
                ],
              ),
            ),

            const SizedBox(height: 25),

            const Center(
              child: Text(
                'Explicit Animation • Flutter Demo',
                style: TextStyle(color: Colors.black38, fontSize: 12),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
