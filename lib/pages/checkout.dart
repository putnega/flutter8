import 'package:flutter/material.dart';
import 'package:kasirku51/colors.dart';
import 'package:kasirku51/components/regular_text.dart';
import 'package:kasirku51/components/subtitle_text.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';
import 'cashier.dart';

String rupiah(num value) => NumberFormat.currency(
      locale: 'id',
      symbol: 'Rp ',
      decimalDigits: 0,
    ).format(value);

class CheckoutPage extends StatelessWidget {
  const CheckoutPage({super.key});

   @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();
    final subtotal = cart.totalPrice;
    final discount = cart.totalItems >= 4 ? subtotal * 0.10 : 0.0;
    final afterDiscount = subtotal - discount;
    final tax = afterDiscount * 0.11;
    final total = afterDiscount + tax;

    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        title: Text(
          'Daftar Pesanan',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Appcolors.primary,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 12,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              spacing: 12,
              children: [
                SubtitleText(text: 'Pesanan'),
                InkWell(
                  child: SubtitleText(
                    text: '+ Diskon',
                    color: Appcolors.primary,
                  ),
                  onTap: () {
                    showModalBottomSheet(
                      context: context,
                      isScrollControlled: true,
                      builder: (context) {
                        return _BottomSheetDiscountSection();
                      },
                    );
                  },
                ),
              ],
            ),
            Divider(),
            _ItemCheckoutSection(),
            Divider(),
            Column(
  spacing: 8,
  children: [
    _buildTile(title: 'Jumlah pesanan', value: '${cart.totalItems}'),
    _buildTile(title: 'Subtotal', value: rupiah(subtotal)),
    _buildTile(title: 'Pajak (11%)', value: rupiah(tax)),
    _buildTile(
      title: 'Diskon${discount > 0 ? ' (10%)' : ''}',
      value: discount > 0 ? '- ${rupiah(discount)}' : rupiah(0),
    ),
  ],
),
            Divider(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              spacing: 12,
              children: [
                RegularText.semiBold('Total Pembayaran'),
                RegularText.semiBold(rupiah(total)),
              ],
            ),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            spacing: 12,
            children: [
              Row(
                spacing: 12,
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {},
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Appcolors.primary,
                      ),
                      child: Text('Batalkan'),
                    ),
                  ),
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {},
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Appcolors.primary,
                      ),
                      child: Text('Draft'),
                    ),
                  ),
                ],
              ),
              ElevatedButton(
                onPressed: () {
                  showModalBottomSheet(
                    context: context,
                    isScrollControlled: true,
                    builder: (context) {
                      return _BottomSheetPaymentSection(total: total);
                    },
                  );
                },
                child: const Text('Bayar'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTile({required String title, required String value}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      spacing: 12,
      children: [
        RegularText(text: title),
        RegularText(text: value),
      ],
    );
  }
}

class _BottomSheetDiscountSection extends StatelessWidget {
  const _BottomSheetDiscountSection();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.all(24),
      child: Text('Diskon 10% untuk pembelian 4 item atau lebih'),
    );
  }
}

class _ItemCheckoutSection extends StatelessWidget {
  const _ItemCheckoutSection();

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();
    final selected = products.where((p) => cart.qtyOf(p.id) > 0).toList();

    return Column(
      children: selected.map((p) {
        final qty = cart.qtyOf(p.id);
        return Row(
          children: [
            Expanded(child: Text(p.name)),
            IconButton(
              icon: const Icon(Icons.remove),
              onPressed: () => cart.decrementQuantity(p.id),
            ),
            Text('$qty', style: const TextStyle(fontSize: 18)),
            IconButton(
              icon: const Icon(Icons.add),
              onPressed: () => cart.addToCart(p),
            ),
            SizedBox(
              width: 90,
              child: Text(
                rupiah(p.price * qty),
                textAlign: TextAlign.right,
              ),
            ),
          ],
        );
      }).toList(),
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