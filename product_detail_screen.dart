// ============================================================
// 📄 screens/product_detail_screen.dart — ÉCRAN 2 : détail d'un cadeau
// ============================================================
// Reçoit un Product par le CONSTRUCTEUR (passage de données A -> B).
// StatefulWidget car quantité, emballage et ❤️ changent à l'écran.
// Quand on clique "Ajouter", on renvoie un CartItem à l'écran
// précédent avec Navigator.pop (retour de données B -> A).
// ============================================================

import 'package:flutter/material.dart';

import '../models/cart_item.dart';
import '../models/product.dart';
import '../theme/app_theme.dart';
import '../widgets/card_product.dart';

class ProductDetailScreen extends StatefulWidget {
  final Product product; // donnée reçue du catalogue

  const ProductDetailScreen({super.key, required this.product});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  // 🧠 État local de cet écran
  int _quantity = 1;
  bool _giftWrap = false;

  // Total calculé selon la quantité et l'emballage.
  double get _total {
    final unit = widget.product.price + (_giftWrap ? giftWrapPrice : 0);
    return unit * _quantity;
  }

  @override
  Widget build(BuildContext context) {
    // "widget.product" : accès au Product depuis la classe State.
    final product = widget.product;

    return Scaffold(
      appBar: AppBar(
        title: Text(product.name),
        actions: [
          // Bouton favori : onPressed + setState
          IconButton(
            icon: Icon(
              product.isFavorite ? Icons.favorite : Icons.favorite_border,
            ),
            onPressed: () {
              setState(() => product.isFavorite = !product.isFavorite);
            },
          ),
        ],
      ),
      // SingleChildScrollView : évite le débordement sur petits écrans.
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Grande image du produit
            SizedBox(
              height: 260,
              width: double.infinity,
              child: ProductImage(product: product, emojiSize: 110),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Nom à gauche, prix à droite
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(child: Text(product.name, style: AppTheme.title)),
                      Text(
                        '${product.price.toStringAsFixed(2)} DT',
                        style: AppTheme.price,
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  // Chip : petite étiquette de catégorie
                  Chip(
                    avatar: const Icon(Icons.local_offer, size: 16),
                    label: Text(product.category),
                  ),
                  const SizedBox(height: 12),
                  Text(product.description),
                  const Divider(height: 32),

                  // ✅ Checkbox : emballage cadeau
                  Row(
                    children: [
                      Checkbox(
                        value: _giftWrap,
                        onChanged: (bool? value) {
                          setState(() => _giftWrap = value ?? false);
                        },
                      ),
                      const Expanded(
                        child: Text('Emballage cadeau 🎀 (+3 DT / article)'),
                      ),
                    ],
                  ),

                  // ➕➖ Choix de la quantité
                  Row(
                    children: [
                      const Text('Quantité :'),
                      IconButton(
                        icon: const Icon(Icons.remove_circle_outline),
                        // null = bouton désactivé (quantité minimale = 1)
                        onPressed: _quantity > 1
                            ? () => setState(() => _quantity--)
                            : null,
                      ),
                      Text('$_quantity', style: AppTheme.title),
                      IconButton(
                        icon: const Icon(Icons.add_circle_outline),
                        onPressed: () => setState(() => _quantity++),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),

                  // Container : boîte décorée affichant le total
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.pink.shade50,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Total', style: AppTheme.title),
                        Text(
                          '${_total.toStringAsFixed(2)} DT',
                          style: AppTheme.price,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  // ElevatedButton : action principale.
                  // Navigator.pop(context, valeur) ferme l'écran ET
                  // renvoie le CartItem au catalogue.
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      icon: const Icon(Icons.add_shopping_cart),
                      label: const Text('Ajouter au panier'),
                      onPressed: () {
                        Navigator.pop(
                          context,
                          CartItem(
                            product: product,
                            quantity: _quantity,
                            giftWrap: _giftWrap,
                          ),
                        );
                      },
                    ),
                  ),

                  // TextButton : action secondaire (pop sans résultat => null)
                  Center(
                    child: TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Retour au catalogue'),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
