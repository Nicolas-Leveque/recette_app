import 'package:flutter/material.dart';
import '../widgets/ingredient_search_bar.dart';
import '../widgets/recipe_card.dart';
import '../services/meal_db_service.dart';
import '../models/meal.dart';
import 'recipe_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<String> _selectedIngredients = [];
  final MealDbService _mealDbService = const MealDbService();
  List<Meal> _recipes = [];
  bool _isLoading = false;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _loadRandomMeals();
  }

  Future<void> _loadRandomMeals() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });
    try {
      final Meal? randomMeal = await _mealDbService.fetchRandomMeal();
      setState(() {
        _recipes = randomMeal != null ? <Meal>[randomMeal] : <Meal>[];
      });
    } catch (e) {
      setState(() {
        _errorMessage =
            'Impossible de charger les recettes. Veuillez réessayer.';
      });
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Recette App'),
        backgroundColor: Theme.of(context).colorScheme.surface,
        elevation: 0,
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _loadRandomMeals,
        icon: const Icon(Icons.casino),
        label: const Text('Nouveau plat au hasard'),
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

          // Liste des recettes / états
          Expanded(
            child: Builder(
              builder: (context) {
                if (_isLoading) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (_errorMessage != null) {
                  return Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(_errorMessage!),
                        const SizedBox(height: 12),
                        FilledButton(
                          onPressed: _loadRandomMeals,
                          child: const Text('Réessayer'),
                        ),
                      ],
                    ),
                  );
                }
                if (_recipes.isEmpty) {
                  return const Center(child: Text('Aucune recette trouvée'));
                }
                return ListView.builder(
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
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
