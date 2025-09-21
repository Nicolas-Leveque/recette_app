import 'package:flutter/material.dart';
import '../widgets/ingredient_search_bar.dart';
import '../widgets/recipe_card.dart';
import 'recipe_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<String> _selectedIngredients = [];
  final List<Map<String, dynamic>> _recipes = [
    {
      'id': '1',
      'title': 'Pâtes Carbonara',
      'image':
          'https://images.unsplash.com/photo-1621996346565-e3dbc353d2e5?w=400',
      'prepTime': '20 min',
      'servings': 4,
      'ingredients': ['Pâtes', 'Œufs', 'Pancetta', 'Parmesan'],
      'rating': 4.5,
    },
    {
      'id': '2',
      'title': 'Salade César',
      'image':
          'https://images.unsplash.com/photo-1546793665-c74683f339c1?w=400',
      'prepTime': '15 min',
      'servings': 2,
      'ingredients': ['Salade', 'Poulet', 'Croûtons', 'Parmesan'],
      'rating': 4.2,
    },
    {
      'id': '3',
      'title': 'Risotto aux Champignons',
      'image':
          'https://images.unsplash.com/photo-1476124369491-e7addf5db371?w=400',
      'prepTime': '30 min',
      'servings': 3,
      'ingredients': ['Riz Arborio', 'Champignons', 'Bouillon', 'Parmesan'],
      'rating': 4.7,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Recette App'),
        backgroundColor: Theme.of(context).colorScheme.surface,
        elevation: 0,
      ),
      body: Column(
        children: [
          // Barre de recherche d'ingrédients
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: IngredientSearchBar(
              onIngredientsChanged: (ingredients) {
                setState(() {
                  _selectedIngredients.clear();
                  _selectedIngredients.addAll(ingredients);
                });
              },
            ),
          ),

          // Affichage des ingrédients sélectionnés
          if (_selectedIngredients.isNotEmpty)
            Container(
              height: 50,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: _selectedIngredients.length,
                itemBuilder: (context, index) {
                  return Container(
                    margin: const EdgeInsets.only(right: 8),
                    child: Chip(
                      label: Text(_selectedIngredients[index]),
                      onDeleted: () {
                        setState(() {
                          _selectedIngredients.removeAt(index);
                        });
                      },
                    ),
                  );
                },
              ),
            ),

          // Liste des recettes
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _recipes.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: RecipeCard(
                    recipe: _recipes[index],
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              RecipeDetailScreen(recipe: _recipes[index]),
                        ),
                      );
                    },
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
