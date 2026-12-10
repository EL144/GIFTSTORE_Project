// ============================================================
// 📄 widgets/card_product.dart — WIDGETS réutilisables
// ============================================================
// 1) CardProduct : la carte d'un cadeau dans la grille du catalogue.
// 2) ProductImage : affiche l'image du produit (avec plan B si absente).
//
// Ce sont des StatelessWidget : ils n'ont pas d'état propre.
// Ils affichent ce que le parent leur donne (via le constructeur).
// ============================================================

import 'package:flutter/material.dart';

import '../models/product.dart';
import '../theme/app_theme.dart';

class CardProduct extends StatelessWidget {
  final Product product;
  // Fonctions de rappel (callbacks) : c'est le PARENT qui décide
  // quoi faire quand l'utilisateur touche la carte.
  final VoidCallback onTap; // simple appui
  final VoidCallback onDoubleTap; // double appui
  final VoidCallback onLongPress; // appui prolongé

  const CardProduct({
    super.key,
    required this.product,
    required this.onTap,
    required this.onDoubleTap,
    required this.onLongPress,
  });

  @override
  Widget build(BuildContext context) {
    // GestureDetector = détecte les gestes tactiles sur son enfant.
    // (Note : avec onDoubleTap, onTap attend ~300 ms pour savoir
    // si un 2ème appui arrive. C'est normal.)
    return GestureDetector(
      onTap: onTap,
      onDoubleTap: onDoubleTap,
      onLongPress: onLongPress,
      child: Card(
        clipBehavior: Clip.antiAlias, // coupe l'image aux coins arrondis
        elevation: 3,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Expanded : l'image prend tout l'espace restant en hauteur.
            Expanded(
              // Stack : superpose des widgets (image + icône cœur par-dessus).
              child: Stack(
                fit: StackFit.expand,
                children: [
                  ProductImage(product: product),
                  // Positioned : place le cœur en haut à droite.
                  Positioned(
                    top: 6,
                    right: 6,
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        product.isFavorite
                            ? Icons.favorite
                            : Icons.favorite_border,
                        color: AppTheme.primary,
                        size: 20,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // Padding : espace autour du nom et du prix.
            Padding(
              padding: const EdgeInsets.all(8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis, // "..." si trop long
                    style: AppTheme.title,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '${product.price.toStringAsFixed(2)} DT',
                    style: AppTheme.price,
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

// Affiche l'image du produit depuis assets/images/ (Image.asset).
// Si le fichier n'existe pas, errorBuilder affiche l'emoji à la place :
// l'application fonctionne donc même sans images 👍
class ProductImage extends StatelessWidget {
  final Product product;
  final double emojiSize;

  const ProductImage({super.key, required this.product, this.emojiSize = 56});

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      product.image,
      fit: BoxFit.cover, // remplit la zone sans déformer
      width: double.infinity,
      errorBuilder: (context, error, stackTrace) {
        return Container(
          color: Colors.pink.shade50,
          alignment: Alignment.center,
          child: Text(product.emoji, style: TextStyle(fontSize: emojiSize)),
        );
      },
    );
  }
}
