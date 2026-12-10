// ============================================================
// 📄 screens/catalog_screen.dart — ÉCRAN 1 : catalogue des cadeaux
// ============================================================
// StatefulWidget car l'écran CHANGE selon les actions de l'utilisateur :
//   - texte de recherche (TextField)
//   - catégorie choisie (Radio)
//   - favoris et panier
// Chaque changement passe par setState() => Flutter relance build().
// ============================================================

import 'package:flutter/material.dart';

import '../models/cart_item.dart';
import '../models/product.dart';
import '../widgets/card_product.dart';
import 'cart_screen.dart';
import 'product_detail_screen.dart';

// Un StatefulWidget = 2 classes : le widget + son State.
class CatalogScreen extends StatefulWidget {
  const CatalogScreen({super.key});

  @override
  State<CatalogScreen> createState() => _CatalogScreenState();
}

class _CatalogScreenState extends State<CatalogScreen> {
  // ---------- 🧠 L'ÉTAT (les données qui changent) ----------
  String _search = ''; // texte tapé dans la barre de recherche
  String _category = 'Tous'; // catégorie sélectionnée
  final List<CartItem> _cart = []; // le panier

  // ---------- Logique ----------

  // Liste filtrée selon la recherche ET la catégorie.
  List<Product> get _filteredProducts {
    return allProducts.where((p) {
      final okCategory = _category == 'Tous' || p.category == _category;
      final okSearch = p.name.toLowerCase().contains(_search.toLowerCase());
      return okCategory && okSearch;
    }).toList();
  }

  // Ajoute au panier. Si le même produit existe déjà, on augmente la quantité.
  void _addToCart(CartItem newItem) {
    setState(() {
      final index = _cart.indexWhere(
        (i) => i.product.id == newItem.product.id && i.giftWrap == newItem.giftWrap,
      );
      if (index >= 0) {
        _cart[index].quantity += newItem.quantity;
      } else {
        _cart.add(newItem);
      }
    });
  }

  // Affiche un petit message en bas de l'écran (SnackBar).
  void _showMessage(String text) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(text), duration: const Duration(seconds: 2)),
    );
  }

  // ---------- 🧭 NAVIGATION ----------

  // Ouvre l'écran détail. On passe le Product dans le CONSTRUCTEUR.
  // "await" attend la fermeture de l'écran détail et récupère
  // le résultat envoyé par Navigator.pop (retour B -> A).
  Future<void> _openDetail(Product product) async {
    final CartItem? result = await Navigator.push<CartItem>(
      context,
      MaterialPageRoute(
        builder: (context) => ProductDetailScreen(product: product),
      ),
    );

    if (!mounted) return; // sécurité : l'écran existe encore ?

    if (result != null) {
      _addToCart(result);
      _showMessage('${result.product.name} ajouté au panier 🛒');
    }
    setState(() {}); // rafraîchit (ex : le ❤️ a pu changer dans le détail)
  }

  // Ouvre le panier : on lui donne la liste _cart (même référence,
  // donc ses modifications sont visibles ici aussi).
  Future<void> _openCart() async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => CartScreen(items: _cart)),
    );
    if (mounted) setState(() {}); // met à jour le badge du panier
  }

  // ---------- 🎨 L'INTERFACE ----------
  @override
  Widget build(BuildContext context) {
    final products = _filteredProducts;
    // Nombre total d'articles dans le panier (somme des quantités).
    final cartCount = _cart.fold<int>(0, (sum, item) => sum + item.quantity);

    return Scaffold(
      appBar: AppBar(
        title: const Text('🎁 Boutique Cadeaux'),
        actions: [
          // IconButton avec un badge (pastille) sur l'icône du panier.
          IconButton(
            onPressed: _openCart,
            icon: Badge(
              label: Text('$cartCount'),
              isLabelVisible: cartCount > 0,
              child: const Icon(Icons.shopping_cart),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // 1️⃣ Barre de recherche : TextField + onChanged
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 12, 12, 0),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Rechercher un cadeau...',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              // Appelé à CHAQUE lettre tapée.
              onChanged: (value) => setState(() => _search = value),
            ),
          ),

          // 2️⃣ Filtre par catégorie : boutons Radio.
          // RadioGroup gère la valeur sélectionnée pour tous les Radio.
          RadioGroup<String>(
            groupValue: _category,
            onChanged: (String? value) {
              if (value != null) setState(() => _category = value);
            },
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal, // défilement horizontal
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: Row(
                children: categories.map((cat) {
                  // InkWell : zone cliquable (effet d'ondulation) pour que
                  // toucher le texte sélectionne aussi le Radio.
                  return InkWell(
                    onTap: () => setState(() => _category = cat),
                    child: Row(
                      children: [
                        Radio<String>(value: cat),
                        Text(cat),
                        const SizedBox(width: 8),
                      ],
                    ),
                  );
                }).toList(),
              ),
            ),
          ),

          // 3️⃣ Rappel des gestes disponibles
          Text(
            '👆 Tap : détails  •  Double tap : ❤️  •  Appui long : panier',
            style: TextStyle(fontSize: 11, color: Colors.grey.shade700),
          ),

          // 4️⃣ Grille des produits.
          // Expanded : la grille prend toute la place restante.
          Expanded(
            child: products.isEmpty
                ? const Center(child: Text('Aucun cadeau trouvé 😕'))
                // GridView.builder : crée les cartes seulement quand
                // elles sont visibles => rapide même avec beaucoup de produits.
                : GridView.builder(
                    padding: const EdgeInsets.all(12),
                    // Responsive : 2 colonnes sur téléphone, plus sur tablette.
                    gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                      maxCrossAxisExtent: 220,
                      mainAxisSpacing: 12,
                      crossAxisSpacing: 12,
                      childAspectRatio: 0.75,
                    ),
                    itemCount: products.length,
                    itemBuilder: (context, index) {
                      final product = products[index];
                      return CardProduct(
                        product: product,
                        // 👆 simple appui -> écran détail
                        onTap: () => _openDetail(product),
                        // 👆👆 double appui -> favori
                        onDoubleTap: () {
                          setState(() => product.isFavorite = !product.isFavorite);
                        },
                        // 👇 appui prolongé -> ajout rapide au panier
                        onLongPress: () {
                          _addToCart(CartItem(product: product));
                          _showMessage('${product.name} ajouté au panier 🛒');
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
