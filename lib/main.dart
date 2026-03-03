import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'presentation/main_scaffold.dart';

void main() {
  runApp(
    // ProviderScope stores the state of all the providers we create
    const ProviderScope(
      child: PFMApp(),
    ),
  );
}

class PFMApp extends StatelessWidget {
  const PFMApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PFM App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        primaryColor: Colors.blueAccent,
        scaffoldBackgroundColor: const Color(0xFF121212),
        useMaterial3: true,
      ),
      home: const MainScaffold(),

    );
  }
}
