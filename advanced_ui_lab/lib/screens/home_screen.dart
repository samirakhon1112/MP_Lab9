import 'package:flutter/material.dart';
import '../widgets/custom_title.dart';
import '../widgets/custom_counter.dart';
import '../widgets/animated_mover.dart';
import '../widgets/gesture_color_box.dart';

class HomeScreen extends StatefulWidget {
  final void Function(bool) onThemeChanged;
  final bool isDark;
  const HomeScreen({super.key, required this.onThemeChanged, required this.isDark});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Color _boxColor = Colors.blue;
  double _boxSize = 100;
  BorderRadiusGeometry _radius = BorderRadius.circular(8);

  void _transformBox() {
    setState(() {
      _boxColor = _boxColor == Colors.blue ? Colors.purple : Colors.blue;
      _boxSize = _boxSize == 100 ? 160 : 100;
      _radius = _radius == BorderRadius.circular(8) ? BorderRadius.circular(50) : BorderRadius.circular(8);
    });
  }

  bool _isDarkModeSwitch = false;

  @override
  void initState() {
    super.initState();
    _isDarkModeSwitch = widget.isDark;
  }

  @override
  Widget build(BuildContext context) {
    final coloredBoxes = List.generate(
      6,
      (i) => Container(
        width: 70,
        height: 70,
        color: Colors.primaries[i % Colors.primaries.length].shade300,
        child: Center(child: Text('B${i + 1}')),
      ),
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Advanced UI Home'),
        actions: [
          IconButton(
            icon: const Icon(Icons.list),
            tooltip: 'AnimatedList screen',
            onPressed: () => Navigator.pushNamed(context, '/animatedList'),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(12),
        child: Column(crossAxisAlignment: CrossAxisAlignment.center, children: [
          const CustomTitle(text: 'Welcome', color: Colors.indigo),
          const SizedBox(height: 8),
          const CustomTitle(text: 'Advanced UI Lab', color: Colors.black54),
          const SizedBox(height: 16),

          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(border: Border.all(color: Colors.grey.shade300)),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Row with two boxes:'),
                    Container(width: 40, height: 40, color: Colors.tealAccent.shade200),
                    Container(width: 40, height: 40, color: Colors.deepOrangeAccent.shade200),
                  ],
                ),
                const SizedBox(height: 12),
                const Text('Wrap of colored boxes:'),
                const SizedBox(height: 8),
                Wrap(spacing: 8, runSpacing: 8, children: coloredBoxes),
              ],
            ),
          ),
          const SizedBox(height: 16),

          const CustomTitle(text: 'Counter Section', color: Colors.teal),
          const SizedBox(height: 8),
          Center(child: CustomCounter(initial: 5)),
          const SizedBox(height: 16),

          const Text('Tap the animated box below:'),
          const SizedBox(height: 8),
          GestureDetector(
            onTap: _transformBox,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 500),
              width: _boxSize,
              height: _boxSize,
              decoration: BoxDecoration(color: _boxColor, borderRadius: _radius),
            ),
          ),
          const SizedBox(height: 12),

          const Text('Explicit animation (Flutter logo):'),
          const SizedBox(height: 8),
          const AnimatedMover(),
          const SizedBox(height: 16),

          const Text('GestureDetector examples:'),
          const SizedBox(height: 8),
          const GestureColorBox(),
          const SizedBox(height: 16),

          Row(mainAxisAlignment: MainAxisAlignment.center, children: [
            const Text('Light'),
            Switch(
              value: _isDarkModeSwitch,
              onChanged: (v) {
                setState(() => _isDarkModeSwitch = v);
                widget.onThemeChanged(v);
              },
            ),
            const Text('Dark'),
          ]),

          const SizedBox(height: 16),
          ElevatedButton(onPressed: () => Navigator.pushNamed(context, '/animatedList'), child: const Text('AnimatedList demo')),
          const SizedBox(height: 16),
        ]),
      ),
    );
  }
}
