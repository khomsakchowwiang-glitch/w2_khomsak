import 'package:flutter/material.dart';
import 'rectangle.dart';
import 'klotomiles.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
        useMaterial3: true,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const MyHomePage(),
        '/rectangle': (context) => const Rectangle(),
        '/klotomiles': (context) => const KiloToMiles(),
      },
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('เมนูคำนวณ'),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _btn(context, "คำนวณพื้นที่สี่เหลี่ยม", Icons.square_foot, '/rectangle'),
            const SizedBox(height: 20),
            _btn(context, "เปลี่ยนกิโลเมตรเป็นไมล์", Icons.map, '/klotomiles'),
          ],
        ),
      ),
    );
  }

  Widget _btn(BuildContext context, String txt, IconData ic, String route) {
    return SizedBox(
      width: 280, height: 60,
      child: ElevatedButton.icon(
        onPressed: () => Navigator.pushNamed(context, route),
        icon: Icon(ic),
        label: Text(txt, style: const TextStyle(fontSize: 16)),
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.green,
          foregroundColor: Colors.white,
        ),
      ),
    );
  }
}