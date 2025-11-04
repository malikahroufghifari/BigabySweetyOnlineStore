import 'package:flutter/material.dart';
import '../models/product.dart';
import '../pages/detailProduk.dart';

class ProductCard extends StatelessWidget {
  final ProductModel product;
  const ProductCard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ListTile(
        leading: Container(
          width: 56,
          height: 56,
          decoration: BoxDecoration(color: Colors.brown.shade100, borderRadius: BorderRadius.circular(8)),
          child: const Icon(Icons.cookie, color: Colors.white),
        ),
        title: Text(product.namaProduk),
        subtitle: Text(product.deskripsiSingkat),
        trailing: Text('Rp ${product.harga.toStringAsFixed(0)}'),
        onTap: () {
          Navigator.push(context, MaterialPageRoute(builder: (_) => ProductDetailPage(productId: product.id)));
        },
      ),
    );
  }
}
