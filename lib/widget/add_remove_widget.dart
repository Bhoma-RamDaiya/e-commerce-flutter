import 'package:flutter/material.dart';

class AddRemoveWidget extends StatefulWidget {
  const AddRemoveWidget({
    super.key,
    required this.weight,
    required this.isGreaterThen,
    required this.addItem,
    required this.removeItem,
  });

  final double weight;
  final int isGreaterThen;
  final void Function() addItem;
  final void Function() removeItem;

  @override
  State<AddRemoveWidget> createState() => _AddRemoveWidgetState();
}

class _AddRemoveWidgetState extends State<AddRemoveWidget> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _offsetAnimationUpToDown;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(microseconds: 1000),
      vsync: this,
    );
    _offsetAnimationUpToDown = Tween<Offset>(
      begin: const Offset(0.0, 0.0), // Start at the original position
      end: const Offset(0.0, 1.0),   // End at the bottom
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.slowMiddle,
    ));
  }

  // Start animation for removing an item (up to down)
  void _startAnimation() {
    _controller.reverse(from: 1.0);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return contentWidget();
  }

  Widget contentWidget() {
    if (widget.isGreaterThen >= 1) {
      // With remove icon
      return Row(
        children: [
          InkWell(
            onTap: () {
              _startAnimation(); // Start up to down animation when removing
              widget.removeItem();
            },
            child: Container(
              padding: const EdgeInsets.all(2),
              alignment: Alignment.centerRight,
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(30),
              ),
              child: const Icon(
                Icons.remove,
                color: Colors.white,
                size: 20,
              ),
            ),
          ),
          const Spacer(),
          SlideTransition(
            position:  _offsetAnimationUpToDown,
            child: Text(
              "${widget.weight * widget.isGreaterThen} kg",
              style: const TextStyle(
                  fontSize: 15, fontWeight: FontWeight.bold, color: Colors.black),
            ),
          ),
          const Spacer(),
          InkWell(
            onTap: () {
              _startAnimation(); // Start down to up animation when adding
              widget.addItem();
            },
            child: Container(
              padding: const EdgeInsets.all(2),
              alignment: Alignment.centerRight,
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(30),
              ),
              child: const Icon(
                Icons.add,
                color: Colors.white,
                size: 20,
              ),
            ),
          ),
        ],
      );
    } else {
      // No remove icon
      return Row(
        children: [
          Text("${widget.weight} kg",
              style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: Color.fromRGBO(225, 224, 222, 1))),
          const Spacer(),
          IconButton(
            onPressed: () {
              _startAnimation(); // Start down to up animation when adding
              widget.addItem();
            },
            icon: const Icon(Icons.add),
          ),
        ],
      );
    }
  }
}
