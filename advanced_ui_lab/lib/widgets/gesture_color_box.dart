import 'package:flutter/material.dart';

class GestureColorBox extends StatefulWidget {
  const GestureColorBox({super.key});
  @override
  State<GestureColorBox> createState() => _GestureColorBoxState();
}

class _GestureColorBoxState extends State<GestureColorBox> {
  Color _color = Colors.grey.shade300;
  String _label = 'No gesture yet';

  void _set(Color color, String label) {
    setState(() {
      _color = color;
      _label = label;
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => _set(Colors.lightGreen.shade300, 'Single Tap'),
      onDoubleTap: () => _set(Colors.orange.shade300, 'Double Tap'),
      onLongPress: () => _set(Colors.red.shade300, 'Long Press'),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        width: 180,
        height: 120,
        decoration: BoxDecoration(color: _color, borderRadius: BorderRadius.circular(12)),
        child: Center(child: Text(_label)),
      ),
    );
  }
}
