
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/counter_controller.dart';
import '../widgets/counter_display.dart';
import '../widgets/counter_buttons.dart';
import 'counter_getbuilder_page.dart';

class CounterObxPage extends StatelessWidget {
  const CounterObxPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<CounterController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Counter dengan Obx',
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
                  size: 58,
                  color: Color(0xFF800020),
                ),
                const SizedBox(height: 12),
                const Text(
                  'Penghitung Angka',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF5C0018),
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Menggunakan GetX Obx',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.black54),
                ),
                const SizedBox(height: 32),

                Obx(
                  () => CounterDisplay(
                    counter: controller.countObx.value,
                  ),
                ),

                const SizedBox(height: 28),

                CounterButtons(
                  onAdd: controller.incrementObx,
                  onSubtract: controller.decrementObx,
                  onReset: controller.confirmResetObx,
                ),

                const SizedBox(height: 24),

                const Text(
                  'Angka tidak dapat kurang dari 0',
                  style: TextStyle(
                    color: Color(0xFF5C0018),
                    fontSize: 12,
                    fontStyle: FontStyle.italic,
                  ),
                ),

                const SizedBox(height: 20),

                OutlinedButton.icon(
                  onPressed: () {
                    Get.to(() => const CounterGetBuilderPage());
                  },
                  icon: const Icon(Icons.swap_horiz),
                  label: const Text('Coba Versi GetBuilder'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: const Color(0xFF800020),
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
