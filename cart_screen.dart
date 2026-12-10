// ============================================================
// 📄 screens/cart_screen.dart — ÉCRAN 3 : panier et commande
// ============================================================
// - ListView.builder : liste défilante des articles
// - Dismissible : balayage (swipe) vers la gauche pour supprimer
// - TextField : nom du client
// - url_launcher : envoie la commande par WhatsApp (API externe)
// ============================================================

import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../models/cart_item.dart';
import '../theme/app_theme.dart';
import '../widgets/card_product.dart';

// ⚠️ À remplacer par le vrai numéro WhatsApp de la boutique
// (format international, sans "+" ni espaces : 216 = Tunisie).
const String shopPhone = '21695439699';

class CartScreen extends StatefulWidget {
  final List<CartItem> items; // le panier reçu du catalogue

  const CartScreen({super.key, required this.items});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  String _customerName = ''; // nom saisi par le client

  // Total général du panier.
  double get _total =>
      widget.items.fold<double>(0, (sum, item) => sum + item.total);

  void _showMessage(String text) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
  }

  // 📲 Envoie la commande par WhatsApp avec url_launcher.
  Future<void> _sendOrder() async {
    if (_customerName.trim().isEmpty) {
      _showMessage('Veuillez saisir votre nom ✍️');
      return;
    }

    // 1) Construire le message de commande
    final message = StringBuffer(
      'Bonjour, je suis $_customerName et je souhaite commander :\n',
    );
    for (final item in widget.items) {
      final wrap = item.giftWrap ? ' (emballage cadeau)' : '';
      message.writeln('- ${item.quantity} x ${item.product.name}$wrap');
    }
    message.writeln('Total : ${_total.toStringAsFixed(2)} DT');

    // 2) Créer le lien WhatsApp (encodeComponent gère espaces et accents)
    final url = Uri.parse(
      'https://wa.me/$shopPhone?text=${Uri.encodeComponent(message.toString())}',
    );

    // 3) Ouvrir l'application externe (WhatsApp ou navigateur)
    final opened = await launchUrl(url, mode: LaunchMode.externalApplication);
    if (!opened && mounted) {
      _showMessage("Impossible d'ouvrir WhatsApp 😕");
    }
  }

  @override
  Widget build(BuildContext context) {
    final items = widget.items;

    return Scaffold(
      appBar: AppBar(title: const Text('Mon panier 🛒')),
      body: items.isEmpty
          // Panier vide : message + bouton de retour
          ? Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text('🛍️', style: TextStyle(fontSize: 64)),
                  const Text('Votre panier est vide', style: AppTheme.title),
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Retour au catalogue'),
                  ),
                ],
              ),
            )
          : Column(
              children: [
                // Liste des articles (ListView.builder = liste performante)
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.all(12),
                    itemCount: items.length,
                    itemBuilder: (context, index) {
                      final item = items[index];

                      // Dismissible : glisser vers la gauche = supprimer.
                      // La "key" doit être unique pour chaque ligne.
                      return Dismissible(
                        key: ValueKey('${item.product.id}-${item.giftWrap}'),
                        direction: DismissDirection.endToStart,
                        background: Container(
                          color: Colors.red,
                          alignment: Alignment.centerRight,
                          padding: const EdgeInsets.only(right: 20),
                          child: const Icon(Icons.delete, color: Colors.white),
                        ),
                        onDismissed: (direction) {
                          setState(() => items.remove(item));
                          _showMessage('${item.product.name} supprimé 🗑️');
                        },
                        child: Card(
                          child: ListTile(
                            // Petite image à gauche
                            leading: SizedBox(
                              width: 56,
                              height: 56,
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: ProductImage(
                                  product: item.product,
                                  emojiSize: 28,
                                ),
                              ),
                            ),
                            title: Text(item.product.name),
                            subtitle: Text(
                              item.giftWrap
                                  ? 'Emballage cadeau 🎀'
                                  : '${item.product.price.toStringAsFixed(2)} DT / unité',
                            ),
                            // Boutons - et + à droite
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                IconButton(
                                  icon: const Icon(Icons.remove),
                                  onPressed: item.quantity > 1
                                      ? () => setState(() => item.quantity--)
                                      : null,
                                ),
                                Text('${item.quantity}'),
                                IconButton(
                                  icon: const Icon(Icons.add),
                                  onPressed: () => setState(() => item.quantity++),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),

                // Zone du bas : nom, total et bouton de commande
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 6)],
                  ),
                  child: SafeArea(
                    top: false,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        TextField(
                          decoration: const InputDecoration(
                            labelText: 'Votre nom',
                            prefixIcon: Icon(Icons.person),
                            border: OutlineInputBorder(),
                          ),
                          onChanged: (value) => _customerName = value,
                        ),
                        const SizedBox(height: 12),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text('Total', style: AppTheme.title),
                            Text(
                              '${_total.toStringAsFixed(2)} DT',
                              style: AppTheme.price,
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton.icon(
                            icon: const Icon(Icons.send),
                            label: const Text('Commander via WhatsApp'),
                            onPressed: _sendOrder,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
    );
  }
}
