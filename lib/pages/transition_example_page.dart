import 'package:flutter/material.dart';

import 'transition_detail_page.dart';

class TransitionExamplePage extends StatelessWidget {
  const TransitionExamplePage({super.key});

  // Slide Transition
  void _slideTransition(BuildContext context) {
    Navigator.push(
      context,
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 700),
        pageBuilder: (context, animation, secondaryAnimation) {
          return const TransitionDetailPage(
            transitionName: 'Slide',
            transitionColor: Color(0xFF4776E6),
            transitionIcon: Icons.swap_horiz,
          );
        },
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          final slideAnimation =
              Tween<Offset>(
                begin: const Offset(1.0, 0.0),
                end: Offset.zero,
              ).animate(
                CurvedAnimation(parent: animation, curve: Curves.easeInOut),
              );

          return SlideTransition(position: slideAnimation, child: child);
        },
      ),
    );
  }

  // Fade Transition
  void _fadeTransition(BuildContext context) {
    Navigator.push(
      context,
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 700),
        pageBuilder: (context, animation, secondaryAnimation) {
          return const TransitionDetailPage(
            transitionName: 'Fade',
            transitionColor: Color(0xFF19A58C),
            transitionIcon: Icons.blur_on,
          );
        },
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          final fadeAnimation = CurvedAnimation(
            parent: animation,
            curve: Curves.easeInOut,
          );

          return FadeTransition(opacity: fadeAnimation, child: child);
        },
      ),
    );
  }

  // Scale Transition
  void _scaleTransition(BuildContext context) {
    Navigator.push(
      context,
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 700),
        pageBuilder: (context, animation, secondaryAnimation) {
          return const TransitionDetailPage(
            transitionName: 'Scale',
            transitionColor: Color(0xFF8854D0),
            transitionIcon: Icons.zoom_in,
          );
        },
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          final scaleAnimation = Tween<double>(begin: 0.5, end: 1.0).animate(
            CurvedAnimation(parent: animation, curve: Curves.easeOutBack),
          );

          return ScaleTransition(scale: scaleAnimation, child: child);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Page Transition',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Explore Page Transition',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Color(0xFF172554),
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Pilih efek transisi untuk melihat '
              'perpindahan halaman pada Flutter.',
              style: TextStyle(color: Colors.black54),
            ),
            const SizedBox(height: 25),

            _buildTransitionCard(
              title: 'Slide Transition',
              description: 'Halaman bergerak masuk dari sebelah kanan.',
              icon: Icons.swap_horiz,
              color: const Color(0xFF4776E6),
              onTap: () => _slideTransition(context),
            ),

            const SizedBox(height: 15),

            _buildTransitionCard(
              title: 'Fade Transition',
              description: 'Halaman muncul secara bertahap melalui opacity.',
              icon: Icons.blur_on,
              color: const Color(0xFF19A58C),
              onTap: () => _fadeTransition(context),
            ),

            const SizedBox(height: 15),

            _buildTransitionCard(
              title: 'Scale Transition',
              description: 'Halaman muncul dengan efek membesar.',
              icon: Icons.zoom_in,
              color: const Color(0xFF8854D0),
              onTap: () => _scaleTransition(context),
            ),

            const SizedBox(height: 25),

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
                    'Transition Information',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: Color(0xFF3155C6),
                    ),
                  ),
                  SizedBox(height: 12),
                  Text('• SlideTransition: Perpindahan posisi'),
                  SizedBox(height: 6),
                  Text('• FadeTransition: Perubahan opacity'),
                  SizedBox(height: 6),
                  Text('• ScaleTransition: Perubahan skala'),
                  SizedBox(height: 6),
                  Text('• PageRouteBuilder: Custom navigasi'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTransitionCard({
    required String title,
    required String description,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Row(
            children: [
              Container(
                width: 55,
                height: 55,
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Icon(icon, color: color, size: 30),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      description,
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.black54,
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
    );
  }
}
