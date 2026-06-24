import 'package:flutter/material.dart';

class TodoItem extends StatefulWidget {
  final String title;
  final bool initialValue;
  final VoidCallback onEdit;
  final VoidCallback onDelete;
  final ValueChanged<bool>? onChanged;

  const TodoItem({
    Key? key,
    required this.title,
    this.initialValue = false,
    required this.onEdit,
    required this.onDelete,
    this.onChanged,
  }) : super(key: key);

  @override
  _State createState() => _State();
}

class _State extends State<TodoItem> {
  late bool selected;

  @override
  void initState() {
    super.initState();
    selected = widget.initialValue;
  }

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(
        widget.title,
        style: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w500,
          decoration: TextDecoration.none,
        ), // TextStyle
      ), // Text
      leading: Checkbox(
        value: selected,
        shape: const CircleBorder(),
        checkColor: Colors.black,
        activeColor: Colors.yellow,
        onChanged: (val) {
          setState(() {
            selected = val ?? false;
          });
          if (widget.onChanged != null) {
            widget.onChanged!(selected);
          }
        },
      ), // Checkbox
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            icon: const Icon(Icons.edit, color: Colors.grey),
            onPressed: widget.onEdit,
          ),
          IconButton(
            icon: const Icon(Icons.delete, color: Colors.red),
            onPressed: widget.onDelete,
          ),
        ],
      ), // Row (trailing icons)
    );
  }
}