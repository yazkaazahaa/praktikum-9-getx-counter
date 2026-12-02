
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'controllers/counter_controller.dart';
import 'pages/home_page.dart';

void main() {
  Get.put(CounterController());
  runApp(const CounterApp());
}

const Color maroon = Color(0xFF800020);
const Color darkMaroon = Color(0xFF5C0018);

class CounterApp extends StatelessWidget {
  const CounterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Aplikasi Counter',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFFFFDFD),
        colorScheme: ColorScheme.fromSeed(
          seedColor: maroon,
          primary: maroon,
          surface: Colors.white,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: maroon,
          foregroundColor: Colors.white,
          centerTitle: true,
          elevation: 0,
        ),
      ),
      home: const HomePage(),
    );
  }
}
