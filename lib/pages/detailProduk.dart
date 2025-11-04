import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../provider/shopProvider.dart';
import '../models/product.dart';

class ProductDetailPage extends StatelessWidget {
  final String productId;
  const ProductDetailPage({super.key, required this.productId});

  @override
  Widget build(BuildContext context) {
    final shop = Provider.of<Shopprovider>(context);
    final ProductModel p = shop.products.firstWhere(
      (x) => x.id == productId,
      orElse: () => throw Exception('Product not found'),
    );

    return Scaffold(
      appBar: AppBar(
        title: Text(p.namaProduk),
        backgroundColor: Colors.pink.shade300,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            // placeholder image
            Container(
              height: 200,
              decoration: BoxDecoration(
                color: Colors.brown.shade100,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Center(
                child: Icon(Icons.cookie, size: 80, color: Colors.white),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              p.namaProduk,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            Text(
              p.deskripsiSingkat,
              style: const TextStyle(color: Colors.black54),
            ),
            const SizedBox(height: 12),
            Text(
              'Rp ${p.harga.toStringAsFixed(0)}',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Chip(label: Text('Berat: ${p.beratBersih}')),
                const SizedBox(width: 8),
                Chip(label: Text('Kemasan: ${p.packaging}')),
                const SizedBox(width: 8),
                Chip(label: Text('Simpan: ${p.tanggalKadaluarsa}')),
              ],
            ),
            const SizedBox(height: 12),
            const Text(
              'Deskripsi',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            Text(p.deskripsiPanjang),
            const SizedBox(height: 12),
            const Text(
              'Cara Penyimpanan',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            const Text(
              'Simpan di tempat sejuk dan kering. Hindari paparan sinar matahari langsung. Untuk menjaga kerenyahan, simpan dalam wadah kedap udara.',
            ),

            const SizedBox(height: 20),

            // action buttons: love, add to cart, order
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    icon: Icon(
                      shop.isFavorite(p.id)
                          ? Icons.favorite
                          : Icons.favorite_border,
                      color: Colors.pink,
                    ),
                    label: Text(shop.isFavorite(p.id) ? 'Favorit' : 'Love'),
                    onPressed: () => shop.toggleFavorite(p.id),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      shop.addToCart(p.id);
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Ditambahkan ke keranjang'),
                        ),
                      );
                    },
                    child: const Text('Add to Cart'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
              onPressed: () {
                // simple simulation of order creation
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Pesanan dibuat (simulasi)')),
                );
              },
              child: const Text('Buat Pesanan'),
            ),
          ],
        ),
      ),
    );
  }
}
