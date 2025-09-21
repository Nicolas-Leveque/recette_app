import 'package:flutter/material.dart';

class ShoppingItem extends StatefulWidget {
  final Map<String, dynamic> item;
  final VoidCallback onToggle;
  final VoidCallback onDelete;
  final Function(String name, String quantity) onEdit;

  const ShoppingItem({
    super.key,
    required this.item,
    required this.onToggle,
    required this.onDelete,
    required this.onEdit,
  });

  @override
  State<ShoppingItem> createState() => _ShoppingItemState();
}

class _ShoppingItemState extends State<ShoppingItem> {
  bool _isEditing = false;
  late TextEditingController _nameController;
  late TextEditingController _quantityController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.item['name']);
    _quantityController = TextEditingController(text: widget.item['quantity']);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _quantityController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: Checkbox(
          value: widget.item['isChecked'],
          onChanged: (_) => widget.onToggle(),
        ),
        title: _isEditing
            ? TextField(
                controller: _nameController,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                ),
                autofocus: true,
              )
            : Text(
                widget.item['name'],
                style: TextStyle(
                  decoration: widget.item['isChecked']
                      ? TextDecoration.lineThrough
                      : TextDecoration.none,
                  color: widget.item['isChecked'] ? Colors.grey[600] : null,
                ),
              ),
        subtitle: _isEditing
            ? Padding(
                padding: const EdgeInsets.only(top: 8),
                child: TextField(
                  controller: _quantityController,
                  decoration: const InputDecoration(
                    labelText: 'Quantité',
                    border: OutlineInputBorder(),
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                  ),
                ),
              )
            : Text(
                widget.item['quantity'],
                style: TextStyle(color: Colors.grey[600]),
              ),
        trailing: _isEditing
            ? Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: const Icon(Icons.check),
                    onPressed: _saveEdit,
                    color: Colors.green,
                  ),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: _cancelEdit,
                    color: Colors.red,
                  ),
                ],
              )
            : Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: const Icon(Icons.edit),
                    onPressed: _startEdit,
                    color: Colors.blue,
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete),
                    onPressed: widget.onDelete,
                    color: Colors.red,
                  ),
                ],
              ),
      ),
    );
  }

  void _startEdit() {
    setState(() {
      _isEditing = true;
    });
  }

  void _saveEdit() {
    final newName = _nameController.text.trim();
    final newQuantity = _quantityController.text.trim();

    if (newName.isNotEmpty && newQuantity.isNotEmpty) {
      widget.onEdit(newName, newQuantity);
      setState(() {
        _isEditing = false;
      });
    }
  }

  void _cancelEdit() {
    setState(() {
      _isEditing = false;
      _nameController.text = widget.item['name'];
      _quantityController.text = widget.item['quantity'];
    });
  }
}
