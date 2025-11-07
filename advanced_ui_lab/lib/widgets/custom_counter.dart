import 'package:flutter/material.dart';

class CustomCounter extends StatefulWidget {
  final int initial;
  const CustomCounter({super.key, this.initial = 0});

  @override
  State<CustomCounter> createState() => _CustomCounterState();
}

class _CustomCounterState extends State<CustomCounter> {
  late int _count;

  @override
  void initState() {
    super.initState();
    _count = widget.initial;
  }

  void _inc() => setState(() => _count++);
  void _dec() => setState(() => _count--);

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(onPressed: _dec, icon: const Icon(Icons.remove)),
            Text('$_count', style: Theme.of(context).textTheme.titleLarge),
            IconButton(onPressed: _inc, icon: const Icon(Icons.add)),
          ],
        ),
      ),
    );
  }
}
