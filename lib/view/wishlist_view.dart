import 'package:flutter/material.dart';

class WishlistView extends StatefulWidget {
  const WishlistView({super.key});

  @override
  State<WishlistView> createState() => _WishlistViewState();
}

class _WishlistViewState extends State<WishlistView> {
  // --- EPHEMERAL STATE (Local Data) ---
  // Simple lists since we aren't using Models yet
  final List<String> _items = ["Gaming Laptop", "Wireless Mouse", "Mechanical Keyboard", "Monitor"];
  final List<bool> _isFavorited = [false, false, false, false];

  @override
  void initState() {
    super.initState();
    // This runs once when the app starts
    print("initState: Wishlist initialized!");
  }

  void _toggleFavorite(int index) {
    // CRITICAL: setState tells Flutter to rebuild the UI
    setState(() {
      _isFavorited[index] = !_isFavorited[index];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Day 36: Wishlist Toggle"),
        backgroundColor: Colors.blueAccent,
      ),
      body: ListView.builder(
        itemCount: _items.length,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
            child: ListTile(
              leading: const Icon(Icons.shopping_bag),
              title: Text(_items[index]),
              trailing: IconButton(
                icon: Icon(
                  // Ternary Operator: condition ? true : false
                  _isFavorited[index] ? Icons.favorite : Icons.favorite_border,
                  color: _isFavorited[index] ? Colors.red : Colors.grey,
                ),
                onPressed: () {
                  _toggleFavorite(index); // Call the logic function
                },
              ),
            ),
          );
        },
      ),
    );
  }

  @override
  void dispose() {
    print("dispose: Wishlist memory cleared!");
    super.dispose();
  }
}