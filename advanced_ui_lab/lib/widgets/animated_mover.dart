import 'package:flutter/material.dart';

class AnimatedMover extends StatefulWidget {
  const AnimatedMover({super.key});
  @override
  State<AnimatedMover> createState() => _AnimatedMoverState();
}

class _AnimatedMoverState extends State<AnimatedMover> with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<Offset> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 800));
    _animation = Tween<Offset>(begin: Offset.zero, end: const Offset(1.6, 0)).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  void _run() {
    if (_controller.status == AnimationStatus.completed) {
      _controller.reverse();
    } else {
      _controller.forward();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 120,
          child: SlideTransition(
            position: _animation,
            child: const Align(
              alignment: Alignment.centerLeft,
              child: FlutterLogo(size: 72),
            ),
          ),
        ),
        const SizedBox(height: 8),
        ElevatedButton(onPressed: _run, child: const Text('Run Animation')),
      ],
    );
  }
}
