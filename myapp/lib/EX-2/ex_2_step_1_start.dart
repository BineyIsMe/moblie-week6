import 'package:flutter/material.dart';

void main() => runApp(const MaterialApp(home: FavoritePage()));

class FavoritePage extends StatelessWidget {
  const FavoritePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Favorite cards"),
        backgroundColor: Colors.blue,
        centerTitle: false,
      ),
      body: Column(
        children: const [
          FavItem(
            label: "cambodia",
            text: "nha the goat",
            iconData: Icons.favorite,
          ),
          SizedBox(height: 12),
          FavItem(
            label: "hallo",
            text: "hi",
            iconData: Icons.favorite,
          ),
          SizedBox(height: 12),
          FavItem(
            label: "muy muy",
            text: "pi pi ",
            iconData: Icons.favorite,
          ),
        ],
      ),
    );
  }
}

class FavItem extends StatefulWidget {
  final String label;
  final String text;
  final IconData iconData;

  const FavItem({
    super.key,
    required this.label,
    required this.text,
    required this.iconData,
  });

  @override
  State<FavItem> createState() => _FavItemState();
}

class _FavItemState extends State<FavItem> {
  bool active = false;

  void toggle() {
    setState(() {
      active = !active;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: Colors.grey, width: 1)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.label,
                  style: const TextStyle(
                    color: Colors.blue,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(widget.text),
              ],
            ),
          ),
          IconButton(
            onPressed: toggle,
            icon: Icon(
              widget.iconData,
              color: active ? Colors.red : Colors.grey,
            ),
          ),
        ],
      ),
    );
  }
}
