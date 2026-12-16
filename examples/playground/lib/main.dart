import 'package:material_ui/material_ui.dart';

import 'demo.dart';

void main() => runApp(const Playground());

class Playground extends StatelessWidget {
  const Playground({super.key});
  @override
  Widget build(BuildContext context) => const DemoApp(switchable: true);
}
