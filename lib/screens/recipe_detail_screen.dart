import 'package:flutter/material.dart';

class RecipeDetailScreen extends StatefulWidget {
  final Map<String, dynamic> recipe;
  
  const RecipeDetailScreen({
    super.key,
    required this.recipe,
  });

  @override
  State<RecipeDetailScreen> createState() => _RecipeDetailScreenState();
}

class _RecipeDetailScreenState extends State<RecipeDetailScreen> {
  bool _isFavorite = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // AppBar avec image
          SliverAppBar(
            expandedHeight: 300,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: Image.network(
                widget.recipe['image'],
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    color: Colors.grey[300],
                    child: const Icon(
                      Icons.restaurant,
                      size: 100,
                      color: Colors.grey,
                    ),
                  );
                },
              ),
            ),
            actions: [
              IconButton(
                icon: Icon(
                  _isFavorite ? Icons.favorite : Icons.favorite_border,
                  color: _isFavorite ? Colors.red : Colors.white,
                ),
                onPressed: _toggleFavorite,
              ),
              IconButton(
                icon: const Icon(Icons.share),
                onPressed: _shareRecipe,
              ),
            ],
          ),
          
          // Contenu de la recette
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Titre et informations
                  _buildRecipeHeader(),
                  
                  const SizedBox(height: 24),
                  
                  // Ingrédients
                  _buildIngredientsSection(),
                  
                  const SizedBox(height: 24),
                  
                  // Étapes de préparation
                  _buildStepsSection(),
                  
                  const SizedBox(height: 24),
                  
                  // Actions
                  _buildActionButtons(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRecipeHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.recipe['title'],
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Icon(
              Icons.star,
              color: Colors.amber,
              size: 20,
            ),
            const SizedBox(width: 4),
            Text(
              widget.recipe['rating'].toString(),
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            const SizedBox(width: 16),
            Icon(
              Icons.access_time,
              color: Colors.grey[600],
              size: 20,
            ),
            const SizedBox(width: 4),
            Text(
              widget.recipe['prepTime'],
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(width: 16),
            Icon(
              Icons.people,
              color: Colors.grey[600],
              size: 20,
            ),
            const SizedBox(width: 4),
            Text(
              '${widget.recipe['servings']} personnes',
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: Colors.grey[600],
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildIngredientsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Ingrédients',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12),
        ...(widget.recipe['ingredients'] as List<String>).map((ingredient) => 
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Row(
              children: [
                const Icon(
                  Icons.check_circle_outline,
                  color: Colors.green,
                  size: 20,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    ingredient,
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.add_shopping_cart),
                  onPressed: () => _addToShoppingList(ingredient),
                  tooltip: 'Ajouter à la liste de courses',
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildStepsSection() {
    // Étapes mockées pour l'exemple
    final steps = [
      'Préparer tous les ingrédients nécessaires',
      'Faire chauffer une grande casserole d\'eau salée',
      'Cuire les pâtes selon les instructions du paquet',
      'Pendant ce temps, préparer la sauce',
      'Égoutter les pâtes et mélanger avec la sauce',
      'Servir immédiatement avec du parmesan râpé',
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Préparation',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12),
        ...steps.asMap().entries.map((entry) => 
          Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.primary,
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Text(
                      '${entry.key + 1}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    entry.value,
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildActionButtons() {
    return Row(
      children: [
        Expanded(
          child: ElevatedButton.icon(
            onPressed: _addAllToShoppingList,
            icon: const Icon(Icons.shopping_cart),
            label: const Text('Ajouter tout aux courses'),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: OutlinedButton.icon(
            onPressed: _startCooking,
            icon: const Icon(Icons.play_arrow),
            label: const Text('Commencer à cuisiner'),
          ),
        ),
      ],
    );
  }

  void _toggleFavorite() {
    setState(() {
      _isFavorite = !_isFavorite;
    });
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(_isFavorite 
            ? 'Recette ajoutée aux favoris' 
            : 'Recette retirée des favoris'),
        action: SnackBarAction(
          label: 'Annuler',
          onPressed: () {
            setState(() {
              _isFavorite = !_isFavorite;
            });
          },
        ),
      ),
    );
  }

  void _shareRecipe() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Fonctionnalité de partage à venir')),
    );
  }

  void _addToShoppingList(String ingredient) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$ingredient ajouté à la liste de courses'),
        action: SnackBarAction(
          label: 'Annuler',
          onPressed: () {
            // TODO: Retirer de la liste de courses
          },
        ),
      ),
    );
  }

  void _addAllToShoppingList() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Tous les ingrédients ajoutés à la liste de courses')),
    );
  }

  void _startCooking() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Mode cuisine à venir')),
    );
  }
}
