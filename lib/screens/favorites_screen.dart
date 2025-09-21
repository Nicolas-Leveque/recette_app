import 'package:flutter/material.dart';
import '../widgets/recipe_card.dart';
import 'recipe_detail_screen.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  // Liste des recettes favorites (pour l'instant avec des données mockées)
  final List<Map<String, dynamic>> _favoriteRecipes = [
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
        title: const Text('Mes Favoris'),
        backgroundColor: Theme.of(context).colorScheme.surface,
        elevation: 0,
      ),
      body: _favoriteRecipes.isEmpty
          ? _buildEmptyState()
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _favoriteRecipes.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: RecipeCard(
                    recipe: _favoriteRecipes[index],
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => RecipeDetailScreen(
                            recipe: _favoriteRecipes[index],
                          ),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.favorite_border, size: 80, color: Colors.grey[400]),
          const SizedBox(height: 16),
          Text(
            'Aucune recette favorite',
            style: Theme.of(
              context,
            ).textTheme.headlineSmall?.copyWith(color: Colors.grey[600]),
          ),
          const SizedBox(height: 8),
          Text(
            'Ajoutez des recettes à vos favoris\npour les retrouver facilement',
            textAlign: TextAlign.center,
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(color: Colors.grey[500]),
          ),
          const SizedBox(height: 24),
          ElevatedButton.icon(
            onPressed: () {
              // TODO: Navigation vers l'écran d'accueil
            },
            icon: const Icon(Icons.explore),
            label: const Text('Découvrir des recettes'),
          ),
        ],
      ),
    );
  }
}
