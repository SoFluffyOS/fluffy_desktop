import 'package:fluffy_desktop/fluffy_desktop.dart';
import 'package:material_ui/material_ui.dart';

/// A local illustration with two screens. No device data or input channel.
class SimulatedPhone extends StatefulWidget {
  const SimulatedPhone({super.key, required this.onFiles});
  final VoidCallback onFiles;

  @override
  State<SimulatedPhone> createState() => _SimulatedPhoneState();
}

class _SimulatedPhoneState extends State<SimulatedPhone> {
  bool _locked = true;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return LayoutBuilder(
      builder: (context, box) {
        final inset = box.maxHeight >= 420 ? 22.0 : 8.0;
        return DecoratedBox(
          decoration: BoxDecoration(
            gradient: RadialGradient(
              radius: .95,
              colors: [
                colors.primary.withValues(alpha: .17),
                colors.surfaceContainerLow,
              ],
            ),
          ),
          child: Column(
            children: [
              Flexible(
                fit: FlexFit.tight,
                child: Padding(
                  padding: EdgeInsets.all(inset),
                  child: FittedBox(
                    child: _PhoneFrame(
                      child: _locked
                          ? const _LockScreen()
                          : _HomeScreen(onFiles: widget.onFiles),
                    ),
                  ),
                ),
              ),
              if (box.maxHeight >= 50)
                Material(
                  color: colors.surfaceContainerLow,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    child: Row(
                      children: [
                        if (box.maxWidth > 325) ...[
                          Icon(
                            Icons.phone_android_rounded,
                            color: colors.primary,
                            size: 18,
                          ),
                          const SizedBox(width: 9),
                        ],
                        Expanded(
                          child: FittedBox(
                            alignment: Alignment.centerLeft,
                            fit: BoxFit.scaleDown,
                            child: const Text(
                              'Pixel 9  ·  Simulated remote screen',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ),
                        IconButton(
                          tooltip: _locked
                              ? 'Show demo home screen'
                              : 'Show demo lock screen',
                          onPressed: () => setState(() => _locked = !_locked),
                          icon: Icon(
                            _locked
                                ? Icons.home_outlined
                                : Icons.lock_outline_rounded,
                            size: 20,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}

class _PhoneFrame extends StatelessWidget {
  const _PhoneFrame({required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) => MediaQuery.withNoTextScaling(
    child: DefaultTextStyle(
      style: const TextStyle(
        fontFamily: DesktopStyle.font,
        color: Colors.white,
      ),
      child: IconTheme(
        data: const IconThemeData(color: Colors.white, size: 16),
        child: Container(
          width: 282,
          height: 555,
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: const Color(0xff10111a),
            borderRadius: BorderRadius.circular(40),
            border: Border.all(color: const Color(0xff787982), width: 1.5),
            boxShadow: const [
              BoxShadow(
                color: Colors.black38,
                blurRadius: 18,
                offset: Offset(0, 9),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(34),
            child: Stack(
              fit: StackFit.expand,
              children: [
                const DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        Color(0xff724891),
                        Color(0xff48387b),
                        Color(0xff155574),
                      ],
                    ),
                  ),
                ),
                const Positioned(
                  left: -86,
                  top: 160,
                  width: 340,
                  height: 440,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(
                        begin: Alignment.topRight,
                        end: Alignment.bottomLeft,
                        colors: [
                          Color(0xffc796f3),
                          Color(0xff6f5ac9),
                          Color(0xff23337d),
                        ],
                      ),
                    ),
                  ),
                ),
                const Positioned(
                  right: -136,
                  bottom: -116,
                  width: 380,
                  height: 380,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          Color(0xff7dd2e5),
                          Color(0xff347ba2),
                          Color(0xff26477a),
                        ],
                      ),
                    ),
                  ),
                ),
                Positioned(
                  top: 12,
                  left: 18,
                  right: 18,
                  child: Row(
                    children: [
                      const Text(
                        '09:41',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const Spacer(),
                      Container(
                        width: 11,
                        height: 11,
                        decoration: const BoxDecoration(
                          color: Colors.black,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const Spacer(),
                      const Icon(Icons.wifi_rounded, size: 12),
                      const Icon(Icons.battery_full_rounded, size: 12),
                    ],
                  ),
                ),
                Positioned.fill(top: 35, bottom: 20, child: child),
                Positioned(
                  bottom: 6,
                  left: 92,
                  right: 92,
                  child: Container(
                    height: 4,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(3),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    ),
  );
}

class _LockScreen extends StatelessWidget {
  const _LockScreen();
  @override
  Widget build(BuildContext context) => const Column(
    children: [
      SizedBox(height: 14),
      Icon(Icons.lock_outline_rounded, size: 19),
      Spacer(),
      Text(
        'Saturday, 18 July',
        style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
      ),
      SizedBox(height: 14),
      Text(
        '09\n41',
        style: TextStyle(
          letterSpacing: -6,
          height: .93,
          fontSize: 106,
          fontWeight: FontWeight.w600,
        ),
      ),
      Spacer(flex: 2),
      Icon(Icons.fingerprint_rounded, size: 38),
      SizedBox(height: 34),
    ],
  );
}

class _HomeScreen extends StatelessWidget {
  const _HomeScreen({required this.onFiles});
  final VoidCallback onFiles;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.all(16),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Saturday, 18 July',
          style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
        ),
        const SizedBox(height: 6),
        const Row(
          children: [
            Icon(Icons.wb_sunny_outlined),
            SizedBox(width: 6),
            Flexible(child: Text('22°  ·  Clear skies')),
          ],
        ),
        const SizedBox(height: 26),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.black38,
            borderRadius: BorderRadius.circular(18),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(Icons.train_outlined),
                  SizedBox(width: 8),
                  Text('Next stop'),
                ],
              ),
              SizedBox(height: 12),
              Text(
                'North pier',
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 23),
              ),
              Text('Arrive at 10:12'),
            ],
          ),
        ),
        const Spacer(),
        Center(
          child: FilledButton.icon(
            onPressed: onFiles,
            icon: const Icon(Icons.folder_rounded),
            label: const Text('Open paired files'),
          ),
        ),
        const SizedBox(height: 22),
      ],
    ),
  );
}
