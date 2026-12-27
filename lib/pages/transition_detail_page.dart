import 'package:flutter/material.dart';

class TransitionDetailPage extends StatelessWidget {
  final String transitionName;
  final Color transitionColor;
  final IconData transitionIcon;

  const TransitionDetailPage({
    super.key,
    required this.transitionName,
    required this.transitionColor,
    required this.transitionIcon,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FC),
      appBar: AppBar(title: const Text('Transition Detail')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 130,
                height: 130,
                decoration: BoxDecoration(
                  color: transitionColor,
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: [
                    BoxShadow(
                      color: transitionColor.withValues(alpha: 0.25),
                      blurRadius: 20,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Icon(transitionIcon, color: Colors.white, size: 65),
              ),
              const SizedBox(height: 30),
              Text(
                '$transitionName Transition',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF172554),
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'Halaman ini berhasil dibuka menggunakan '
                'custom page transition pada Flutter.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 14, color: Colors.black54),
              ),
              const SizedBox(height: 30),
              ElevatedButton.icon(
                onPressed: () {
                  Navigator.pop(context);
                },
                icon: const Icon(Icons.arrow_back),
                label: const Text('Kembali ke Transisi'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
