
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/counter_controller.dart';
import '../widgets/counter_display.dart';
import '../widgets/counter_buttons.dart';

class CounterGetBuilderPage extends StatelessWidget {
  const CounterGetBuilderPage({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<CounterController>(
      builder: (controller) {
        return Scaffold(
          appBar: AppBar(
            title: const Text(
              'Counter dengan GetBuilder',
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
                      'Menggunakan GetBuilder',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.black54),
                    ),
                    const SizedBox(height: 32),

                    CounterDisplay(
                      counter: controller.countGetBuilder,
                    ),

                    const SizedBox(height: 28),

                    CounterButtons(
                      onAdd: controller.incrementGetBuilder,
                      onSubtract: controller.decrementGetBuilder,
                      onReset: controller.confirmResetGetBuilder,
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

                    const Text(
                      'GetBuilder memperbarui tampilan melalui update() secara manual.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.black54,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
