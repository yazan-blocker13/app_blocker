import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  static const ch = MethodChannel('blocker');
  String status = 'Ready';

  Future<void> call(String method, [Map<String, dynamic>? args]) async {
    try {
      await ch.invokeMethod(method, args);
      setState(() => status = 'OK: $method');
    } catch (e) {
      setState(() => status = 'Error: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(title: const Text('Blocker')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(status, textAlign: TextAlign.center),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () => call('openAccessibility'),
              child: const Text('Enable service'),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => call('block', {
                'pkg': 'com.whatsapp',
                'until': DateTime.now()
                    .add(const Duration(minutes: 1))
                    .millisecondsSinceEpoch,
              }),
              child: const Text('Block WhatsApp 1 min'),
            ),
          ],
        ),
      ),
    );
  }
}
