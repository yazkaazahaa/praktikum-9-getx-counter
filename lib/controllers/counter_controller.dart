
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CounterController extends GetxController {
  final RxInt countObx = 0.obs;
  int countGetBuilder = 0;

  // Counter Obx
  void incrementObx() {
    countObx.value++;
    checkMilestone(countObx.value);
  }

  void decrementObx() {
    if (countObx.value > 0) {
      countObx.value--;
    } else {
      showMinimumSnackbar();
    }
  }

  void resetObx() {
    countObx.value = 0;
  }

  // Counter GetBuilder
  void incrementGetBuilder() {
    countGetBuilder++;
    update();
    checkMilestone(countGetBuilder);
  }

  void decrementGetBuilder() {
    if (countGetBuilder > 0) {
      countGetBuilder--;
      update();
    } else {
      showMinimumSnackbar();
    }
  }

  void resetGetBuilder() {
    countGetBuilder = 0;
    update();
  }

  // Snackbar batas minimum
  void showMinimumSnackbar() {
    Get.snackbar(
      'Batas Minimum',
      'Counter tidak dapat kurang dari 0.',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: const Color(0xFF800020),
      colorText: Colors.white,
      duration: const Duration(seconds: 2),
      margin: const EdgeInsets.all(16),
    );
  }

  // Snackbar kelipatan 10
  void checkMilestone(int value) {
    if (value > 0 && value % 10 == 0) {
      Get.snackbar(
        'Selamat!',
        'Counter berhasil mencapai angka $value!',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: const Color(0xFF800020),
        colorText: Colors.white,
        duration: const Duration(seconds: 3),
        margin: const EdgeInsets.all(16),
      );
    }
  }

  // Dialog konfirmasi reset
  void showResetDialog(VoidCallback onReset) {
    Get.defaultDialog(
      title: 'Konfirmasi Reset',
      middleText: 'Yakin reset?',
      textCancel: 'Batal',
      textConfirm: 'Ya, Reset',
      confirmTextColor: Colors.white,
      buttonColor: const Color(0xFF800020),
      onConfirm: () {
        onReset();
        Get.back();
      },
    );
  }

  void confirmResetObx() => showResetDialog(resetObx);

  void confirmResetGetBuilder() => showResetDialog(resetGetBuilder);
}
