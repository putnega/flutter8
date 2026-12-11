import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:kasirku51/models/product_model.dart';
import 'package:kasirku51/pages/checkout.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../components/regular_form_input.dart';
import 'package:kasirku51/colors.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';

class CashierPage extends StatefulWidget {
  const CashierPage({super.key});

  @override
  State<CashierPage> createState() => _CashierPageState();
}

final List<ProductModel> products = [
  ProductModel(
    id: '1',
    image: 'https://picsum.org/id/1001538861/800/600.webp',
    name: 'Pizza Italiano',
    price: 50000,
    unit: 'pcs',
  ),
  ProductModel(
    id: '2',
    image: 'https://picsum.org/id/1000886566/800/600.webp',
    name: 'Pizza Americano',
    price: 50000,
    unit: 'pcs',
  ),
  ProductModel(
    id: '3',
    image: 'https://picsum.org/id/1000743419/800/600.webp',
    name: 'Pizza Indonesiano',
    price: 50000,
    unit: 'pcs',
  ),
  ProductModel(
    id: '4',
    image: 'https://picsum.org/id/1000710678/800/600.webp',
    name: 'Pizza Javano',
    price: 50000,
    unit: 'pcs',
  ),
];

class _CashierPageState extends State<CashierPage> {
  final SearchController controller = SearchController();

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        centerTitle: false,
        title: Text(
          'Silahkan Pesan...',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Appcolors.primary,
          ),
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            child: RegularFormInput(
              controller: controller,
              hintText: 'Search by product name or SKU',
              icon: Icon(LucideIcons.search, size : 22),
            ),
          ),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.fromLTRB(24, 12, 24, 100),
              itemCount: products.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 3 / 4,
              ),
              itemBuilder: (context, index) {
                final product = products[index];
                final qty = context.watch<CartProvider>().qtyOf(product.id);
                return Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    border: Border.all(color: Appcolors.primary),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    spacing: 8,
                    children: [
                      Expanded(
                        child: Container(
                          width: double.infinity,
                          decoration: BoxDecoration(
                            border: Border.all(color: Appcolors.primary),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: Image.network(
                              product.image,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ),
                      Text(
                        product.name,
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                      Text(NumberFormat.currency(
                        locale: 'id',
                        symbol: 'Rp ',
                        decimalDigits: 0,
                      ).format(product.price)),
                      QtyControl(
                        qty: qty,
                        onMinus: () => context
                            .read<CartProvider>()
                            .removeFromCart(product),
                        onPlus: () {
                          context.read<CartProvider>().addToCart(product);
                          ScaffoldMessenger.of(context).hideCurrentSnackBar();
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('${product.name} masuk keranjang!'),
                              duration: const Duration(seconds: 1),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: SizedBox(
          width: double.infinity,
          child: GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const CheckoutPage()),
              );
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: Appcolors.primary,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                spacing: 16,
                children: [
                  Icon(LucideIcons.shoppingCart, color: Appcolors.whites),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          '${cart.totalItems} item',
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            color: Appcolors.whites,
                          ),
                        ),
                        Text(
                          NumberFormat.currency(
                            locale: 'id',
                            symbol: 'Rp ',
                            decimalDigits: 0,
                          ).format(cart.totalPrice),
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            color: Appcolors.whites,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Icon(LucideIcons.chevronsRight, color: Appcolors.whites),
                ],
              ),
            ),
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}
class QtyControl extends StatelessWidget {
  final int qty;
  final VoidCallback onMinus;
  final VoidCallback onPlus;

  const QtyControl({
    super.key,
    required this.qty,
    required this.onMinus,
    required this.onPlus,
  });

  Widget _button(IconData icon, VoidCallback onTap, {bool filled = false}) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(6),
      child: Container(
        width: 28,
        height: 28,
        decoration: BoxDecoration(
          color: filled ? Appcolors.primary : Colors.white,
          border: Border.all(color: Appcolors.primary),
          borderRadius: BorderRadius.circular(6),
        ),
        child: Icon(
          icon,
          size: 16,
          color: filled ? Colors.white : Appcolors.primary,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _button(LucideIcons.minus, onMinus),
        const SizedBox(width: 6),
        Expanded(
          child: Container(
            height: 28,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: Colors.grey.shade200,
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              '$qty',
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
        ),
        const SizedBox(width: 6),
        _button(LucideIcons.plus, onPlus, filled: true),
      ],
    );
  }
}