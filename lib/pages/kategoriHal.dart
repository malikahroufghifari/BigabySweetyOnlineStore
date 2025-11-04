import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:ta_bigabysweety/widgets/produKS.dart';
import '../provider/shopProvider.dart';


class CategoryPage extends StatelessWidget {
  final String categoryId;
  final String categoryName;
  const CategoryPage({super.key, required this.categoryId, required this.categoryName});

  @override
  Widget build(BuildContext context) {
    final shop = Provider.of<Shopprovider>(context);
    final list = shop.productsByCategory(categoryId);

    return Scaffold(
      appBar: AppBar(title: Text(categoryName), backgroundColor: Colors.pink.shade300),
      body: list.isEmpty
        ? const Center(child: Text('Belum ada produk di kategori ini'))
        : ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: list.length,
            itemBuilder: (context, i) => ProductCard(product: list[i]),
          ),
    );
  }
}
