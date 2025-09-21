import 'package:flutter/material.dart';
import '../widgets/shopping_item.dart';

class ShoppingListScreen extends StatefulWidget {
  const ShoppingListScreen({super.key});

  @override
  State<ShoppingListScreen> createState() => _ShoppingListScreenState();
}

class _ShoppingListScreenState extends State<ShoppingListScreen> {
  final TextEditingController _controller = TextEditingController();
  final List<Map<String, dynamic>> _shoppingItems = [
    {'id': '1', 'name': 'Tomates', 'isChecked': false, 'quantity': '500g'},
    {'id': '2', 'name': 'Oignons', 'isChecked': true, 'quantity': '2 pièces'},
    {'id': '3', 'name': 'Poulet', 'isChecked': false, 'quantity': '1 kg'},
    {'id': '4', 'name': 'Pâtes', 'isChecked': false, 'quantity': '500g'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Liste de Courses'),
        backgroundColor: Theme.of(context).colorScheme.surface,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.share),
            onPressed: _shareShoppingList,
            tooltip: 'Partager la liste',
          ),
        ],
      ),
      body: Column(
        children: [
          // Champ d'ajout d'ingrédient
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: InputDecoration(
                      hintText: 'Ajouter un ingrédient...',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      filled: true,
                      fillColor: Theme.of(context).colorScheme.surface,
                    ),
                    onSubmitted: (_) => _addItem(),
                  ),
                ),
                const SizedBox(width: 8),
                FloatingActionButton.small(
                  onPressed: _addItem,
                  child: const Icon(Icons.add),
                ),
              ],
            ),
          ),

          // Statistiques
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 16),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primaryContainer,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildStatItem(
                  'Total',
                  _shoppingItems.length.toString(),
                  Icons.shopping_cart,
                ),
                _buildStatItem(
                  'Restant',
                  _shoppingItems
                      .where((item) => !item['isChecked'])
                      .length
                      .toString(),
                  Icons.pending,
                ),
                _buildStatItem(
                  'Acheté',
                  _shoppingItems
                      .where((item) => item['isChecked'])
                      .length
                      .toString(),
                  Icons.check_circle,
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // Liste des ingrédients
          Expanded(
            child: _shoppingItems.isEmpty
                ? _buildEmptyState()
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: _shoppingItems.length,
                    itemBuilder: (context, index) {
                      final item = _shoppingItems[index];
                      return ShoppingItem(
                        item: item,
                        onToggle: () => _toggleItem(item['id']),
                        onDelete: () => _deleteItem(item['id']),
                        onEdit: (newName, newQuantity) =>
                            _editItem(item['id'], newName, newQuantity),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(String label, String value, IconData icon) {
    return Column(
      children: [
        Icon(icon, color: Theme.of(context).colorScheme.primary),
        const SizedBox(height: 4),
        Text(
          value,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
            color: Theme.of(context).colorScheme.primary,
          ),
        ),
        Text(label, style: Theme.of(context).textTheme.bodySmall),
      ],
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.shopping_cart_outlined, size: 80, color: Colors.grey[400]),
          const SizedBox(height: 16),
          Text(
            'Liste de courses vide',
            style: Theme.of(
              context,
            ).textTheme.headlineSmall?.copyWith(color: Colors.grey[600]),
          ),
          const SizedBox(height: 8),
          Text(
            'Ajoutez des ingrédients à votre liste\nde courses pour commencer',
            textAlign: TextAlign.center,
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(color: Colors.grey[500]),
          ),
        ],
      ),
    );
  }

  void _addItem() {
    final name = _controller.text.trim();
    if (name.isNotEmpty) {
      setState(() {
        _shoppingItems.add({
          'id': DateTime.now().millisecondsSinceEpoch.toString(),
          'name': name,
          'isChecked': false,
          'quantity': '1',
        });
        _controller.clear();
      });
    }
  }

  void _toggleItem(String id) {
    setState(() {
      final index = _shoppingItems.indexWhere((item) => item['id'] == id);
      if (index != -1) {
        _shoppingItems[index]['isChecked'] =
            !_shoppingItems[index]['isChecked'];
      }
    });
  }

  void _deleteItem(String id) {
    setState(() {
      _shoppingItems.removeWhere((item) => item['id'] == id);
    });
  }

  void _editItem(String id, String newName, String newQuantity) {
    setState(() {
      final index = _shoppingItems.indexWhere((item) => item['id'] == id);
      if (index != -1) {
        _shoppingItems[index]['name'] = newName;
        _shoppingItems[index]['quantity'] = newQuantity;
      }
    });
  }

  void _shareShoppingList() {
    // TODO: Implémenter le partage de la liste
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Fonctionnalité de partage à venir')),
    );
  }
}
