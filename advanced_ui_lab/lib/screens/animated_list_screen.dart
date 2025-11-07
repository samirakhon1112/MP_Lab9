import 'package:flutter/material.dart';

class AnimatedListScreen extends StatefulWidget {
  const AnimatedListScreen({super.key});
  @override
  State<AnimatedListScreen> createState() => _AnimatedListScreenState();
}

class _AnimatedListScreenState extends State<AnimatedListScreen> {
  final GlobalKey<AnimatedListState> _listKey = GlobalKey<AnimatedListState>();
  final List<String> _items = [];

  void _addItem() {
    final index = 0;
    _items.insert(index, 'Item ${DateTime.now().millisecondsSinceEpoch % 10000}');
    _listKey.currentState?.insertItem(index, duration: const Duration(milliseconds: 400));
  }

  void _removeItem(int index) {
    final removed = _items.removeAt(index);
    _listKey.currentState?.removeItem(
      index,
      (ctx, anim) => SizeTransition(sizeFactor: anim, child: ListTile(title: Text(removed))),
      duration: const Duration(milliseconds: 300),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('AnimatedList Demo')),
      body: Column(
        children: [
          ElevatedButton.icon(onPressed: _addItem, icon: const Icon(Icons.add), label: const Text('Add item')),
          Expanded(
            child: AnimatedList(
              key: _listKey,
              initialItemCount: _items.length,
              itemBuilder: (ctx, index, animation) {
                return SizeTransition(
                  sizeFactor: animation,
                  child: ListTile(
                    title: Text(_items[index]),
                    trailing: IconButton(icon: const Icon(Icons.delete), onPressed: () => _removeItem(index)),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
