import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import 'demo.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  if (kIsWeb) await BrowserContextMenu.disableContextMenu();
  runApp(const Playground());
}

/// Keep both sessions alive while the selected host alone receives input.
class Playground extends StatefulWidget {
  const Playground({super.key});

  @override
  State<Playground> createState() => _PlaygroundState();
}

class _PlaygroundState extends State<Playground> {
  bool _paired = false;

  void _switch() => setState(() => _paired = !_paired);

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Fluffy Desktop',
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      body: SafeArea(
        child: IndexedStack(
          index: _paired ? 1 : 0,
          children: [
            DemoHost.local(visible: !_paired, onSwitch: _switch),
            DemoHost.paired(visible: _paired, onSwitch: _switch),
          ],
        ),
      ),
    ),
  );
}
