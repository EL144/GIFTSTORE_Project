// ============================================================
// 📄 models/cart_item.dart — MODÈLE : une ligne du panier
// ============================================================
// Un CartItem = un produit + la quantité + l'option emballage.
// ============================================================

import 'product.dart';

// Prix de l'emballage cadeau (par article), en DT.
const double giftWrapPrice = 3;

class CartItem {
  final Product product; // le produit choisi
  int quantity; // quantité (modifiable avec + et -)
  bool giftWrap; // emballage cadeau oui/non

  CartItem({
    required this.product,
    this.quantity = 1,
    this.giftWrap = false,
  });

  // Getter = valeur calculée automatiquement.
  // Total de la ligne = (prix + emballage éventuel) x quantité
  double get total =>
      (product.price + (giftWrap ? giftWrapPrice : 0)) * quantity;
}
