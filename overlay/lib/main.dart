import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

const ch = MethodChannel('blocker');

void main() => runApp(const MaterialApp(home: Home()));

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext c) => Scaffold(
        appBar: AppBar(title: const Text('Blocker')),
        body: Center(
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            ElevatedButton(
              onPressed: () => ch.invokeMethod('openAccessibility'),
              child: const Text('Enable service'),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => ch.invokeMethod('block', {
                'pkg': 'com.whatsapp',
                'until': DateTime.now()
                    .add(const Duration(minutes: 1))
                    .millisecondsSinceEpoch,
              }),
              child: const Text('Block WhatsApp 1 min'),
            ),
          ]),
        ),
      );
}
