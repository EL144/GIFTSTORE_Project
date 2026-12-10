// ============================================================
// 📄 models/product.dart — MODÈLE de données : un cadeau
// ============================================================
// Un "modèle" = une classe qui décrit une donnée (sans interface).
// On a aussi ici la liste des produits (données de démonstration).
// ============================================================

class Product {
  final int id; // identifiant unique
  final String name; // nom du cadeau
  final String description; // description courte
  final double price; // prix en dinars (DT)
  final String category; // catégorie (pour le filtre)
  final String image; // chemin de l'image dans assets/images/
  final String emoji; // affiché si l'image est absente
  bool isFavorite; // seul champ modifiable (non final) : ❤️

  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.category,
    required this.image,
    required this.emoji,
    this.isFavorite = false,
  });
}

// Catégories utilisées par les boutons Radio du catalogue.
const List<String> categories = ['Tous', 'Pour elle', 'Pour lui', 'Enfants'];

// Liste des produits (données fixes, pas de base de données : plus simple).
final List<Product> allProducts = [
  Product(
    id: 1,
    name: 'Bouquet de roses',
    description: 'Un magnifique bouquet de 12 roses rouges fraîches.',
    price: 45,
    category: 'Pour elle',
    image: 'assets/images/roses.png',
    emoji: '🌹',
  ),
  Product(
    id: 2,
    name: 'Coffret parfum',
    description: 'Coffret élégant avec un parfum floral et sa crème.',
    price: 120,
    category: 'Pour elle',
    image: 'assets/images/parfum.png',
    emoji: '🌸',
  ),
  Product(
    id: 3,
    name: 'Bougie parfumée',
    description: 'Bougie à la vanille, parfaite pour une ambiance cosy.',
    price: 25,
    category: 'Pour elle',
    image: 'assets/images/bougie.png',
    emoji: '🕯️',
  ),
  Product(
    id: 4,
    name: 'Montre classique',
    description: 'Montre au style classique avec bracelet en cuir.',
    price: 150,
    category: 'Pour lui',
    image: 'assets/images/montre.png',
    emoji: '⌚',
  ),
  Product(
    id: 5,
    name: 'Portefeuille cuir',
    description: 'Portefeuille en cuir véritable, fin et résistant.',
    price: 65,
    category: 'Pour lui',
    image: 'assets/images/portefeuille.png',
    emoji: '👛',
  ),
  Product(
    id: 6,
    name: 'Mug personnalisé',
    description: 'Mug en céramique avec le message de votre choix.',
    price: 18,
    category: 'Pour lui',
    image: 'assets/images/mug.png',
    emoji: '☕',
  ),
  Product(
    id: 7,
    name: 'Peluche ours',
    description: 'Peluche toute douce, idéale pour les petits.',
    price: 35,
    category: 'Enfants',
    image: 'assets/images/peluche.png',
    emoji: '🧸',
  ),
  Product(
    id: 8,
    name: 'Puzzle 500 pièces',
    description: 'Puzzle coloré pour s\'amuser en famille.',
    price: 28,
    category: 'Enfants',
    image: 'assets/images/puzzle.png',
    emoji: '🧩',
  ),
];
