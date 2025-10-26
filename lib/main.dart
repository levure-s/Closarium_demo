import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/closet_provider.dart';
import 'screens/closet_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => ClosetProvider()..initializeDemoData(),
      child: MaterialApp(
        title: 'Closarium',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFFF0EAD6), // 暖かみのあるベージュ
            brightness: Brightness.light,
          ),
          useMaterial3: true,
          fontFamily: 'NotoSansJP',
          scaffoldBackgroundColor: const Color(0xFFFDF8F0), // 淡いクリーム色
        ),
        home: const ClosetScreen(),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
