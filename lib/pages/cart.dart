import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';
import 'package:kasirku51/colors.dart';

String rupiah(num value) => NumberFormat.currency(
      locale: 'id',
      symbol: 'Rp ',
      decimalDigits: 0,
    ).format(value);

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Daftar Pesanan',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Appcolors.primary,
          ),
        ),
      ),
      body: Consumer<CartProvider>(
        builder: (context, cart, child) {
          if (cart.items.isEmpty) {
            return const Center(child: Text('Keranjang kosong'));
          }
          return ListView.builder(
            itemCount: cart.items.length,
            itemBuilder: (context, index) {
              final item = cart.items[index];
              return ListTile(
                title: Text(item.title),
                subtitle: Text(rupiah(item.price)),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.remove),
                      onPressed: () => cart.decrementQuantity(item.id),
                    ),
                    Text('${item.quantity}',
                        style: const TextStyle(fontSize: 14)),
                    IconButton(
                      icon: const Icon(Icons.add),
                      onPressed: () => cart.incrementQuantity(item.id),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
      bottomNavigationBar: Consumer<CartProvider>(
  builder: (context, cart, child) {
    final subtotal = cart.totalAmount;
    final discount = cart.totalItems >= 4 ? subtotal * 0.10 : 0.0;
    final afterDiscount = subtotal - discount;
    final tax = afterDiscount * 0.11;
    final total = afterDiscount + tax;

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 0, 24, 40),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 8,
          children: [
            const Divider(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [const Text('Subtotal'), Text(rupiah(subtotal))],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Diskon${discount > 0 ? ' (10%)' : ''}'),
                Text(discount > 0 ? '- ${rupiah(discount)}' : rupiah(0)),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [const Text('Pajak (11%)'), Text(rupiah(tax))],
            ),
            const Divider(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Total',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                Text(rupiah(total),
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 18)),
              ],
            ),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: () {
                showModalBottomSheet(
                  context: context,
                  isScrollControlled: true,
                  builder: (context) => _BottomSheetPaymentSection(total: total),
                );
              },
              child: const Text('Pembayaran'),
            ),
          ],
        ),
      ),
    );
  },
),
    );
  }
}
class _BottomSheetPaymentSection extends StatelessWidget {
  final double total;
  const _BottomSheetPaymentSection({required this.total});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Text('Pembayaran ${rupiah(total)}'),
    );
  }
}