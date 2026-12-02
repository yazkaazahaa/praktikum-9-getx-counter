
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'counter_obx_page.dart';
import 'counter_getbuilder_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Aplikasi Counter',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                 Icons.calculate_rounded,
                  size: 64,
                  color: Color(0xFF800020),
                ),
                const SizedBox(height: 16),
                const Text(
                  'Penghitung Angka',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF5C0018),
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Pilih metode pengelolaan state GetX',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.black54),
                ),
                const SizedBox(height: 36),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () {
                      Get.to(() => const CounterObxPage());
                    },
                    icon: const Icon(Icons.autorenew),
                    label: const Text('Counter dengan Obx'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF800020),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 18),
                    ),
                  ),
                ),

                const SizedBox(height: 16),

                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: () {
                      Get.to(() => const CounterGetBuilderPage());
                    },
                    icon: const Icon(Icons.refresh),
                    label: const Text('Counter dengan GetBuilder'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: const Color(0xFF800020),
                      side: const BorderSide(
                        color: Color(0xFF800020),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 18),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

