import 'package:flutter/material.dart';

class IngredientSearchBar extends StatefulWidget {
  final Function(List<String>) onIngredientsChanged;

  const IngredientSearchBar({super.key, required this.onIngredientsChanged});

  @override
  State<IngredientSearchBar> createState() => _IngredientSearchBarState();
}

class _IngredientSearchBarState extends State<IngredientSearchBar> {
  final TextEditingController _controller = TextEditingController();
  final List<String> _ingredients = [];

  // Liste d'ingrédients suggérés
  final List<String> _suggestedIngredients = [
    'Tomates',
    'Oignons',
    'Ail',
    'Poulet',
    'Bœuf',
    'Porc',
    'Pommes de terre',
    'Carottes',
    'Courgettes',
    'Aubergines',
    'Pâtes',
    'Riz',
    'Pain',
    'Fromage',
    'Œufs',
    'Lait',
    'Beurre',
    'Huile d\'olive',
    'Basilic',
    'Persil',
    'Champignons',
    'Épinards',
    'Brocolis',
    'Poivrons',
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Champ de recherche
        TextField(
          controller: _controller,
          decoration: InputDecoration(
            hintText: 'Ajoutez vos ingrédients...',
            prefixIcon: const Icon(Icons.search),
            suffixIcon: _controller.text.isNotEmpty
                ? IconButton(
                    icon: const Icon(Icons.add),
                    onPressed: _addIngredient,
                  )
                : null,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            filled: true,
            fillColor: Theme.of(context).colorScheme.surface,
          ),
          onSubmitted: (_) => _addIngredient(),
          onChanged: (value) {
            setState(() {});
          },
        ),

        const SizedBox(height: 8),

        // Suggestions d'ingrédients
        if (_controller.text.isNotEmpty)
          Container(
            height: 100,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: _suggestedIngredients
                  .where(
                    (ingredient) => ingredient.toLowerCase().contains(
                      _controller.text.toLowerCase(),
                    ),
                  )
                  .length,
              itemBuilder: (context, index) {
                final filteredIngredients = _suggestedIngredients
                    .where(
                      (ingredient) => ingredient.toLowerCase().contains(
                        _controller.text.toLowerCase(),
                      ),
                    )
                    .toList();

                if (index >= filteredIngredients.length)
                  return const SizedBox();

                final ingredient = filteredIngredients[index];
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ActionChip(
                    label: Text(ingredient),
                    onPressed: () {
                      _controller.text = ingredient;
                      _addIngredient();
                    },
                  ),
                );
              },
            ),
          ),
      ],
    );
  }

  void _addIngredient() {
    final ingredient = _controller.text.trim();
    if (ingredient.isNotEmpty && !_ingredients.contains(ingredient)) {
      setState(() {
        _ingredients.add(ingredient);
        _controller.clear();
      });
      widget.onIngredientsChanged(_ingredients);
    }
  }
}
