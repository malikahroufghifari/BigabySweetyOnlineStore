import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../provider/shopProvider.dart';
import '../widgets/produKS.dart';
import '../widgets/categoryChip.dart';
import '../pages/kategoriHal.dart';


class MenuPage extends StatefulWidget {
  const MenuPage({super.key});
  @override
  State<MenuPage> createState() => _MenuPageState();
}

class _MenuPageState extends State<MenuPage> {
  String selectedCategory = 'best';
  String search = '';

  @override
  Widget build(BuildContext context) {
    final shop = Provider.of<Shopprovider>(context);
    final filteredProducts = search.isEmpty ? shop.products : shop.searchProducts(search);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Menu'),
        backgroundColor: Colors.green.shade300,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Search
          TextField(
            decoration: InputDecoration(
              hintText: 'Cari kue, mis. coklat, cookies...',
              prefixIcon: const Icon(Icons.search),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
              filled: true,
              fillColor: Colors.white,
            ),
            onChanged: (v) => setState(() => search = v),
          ),
          const SizedBox(height: 12),

          // Promo / Big Sale
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: Colors.yellow.shade50, borderRadius: BorderRadius.circular(12)),
            child: Row(
              children: const [
                Icon(Icons.flash_on, color: Colors.orange),
                SizedBox(width: 12),
                Expanded(child: Text('Big Sale! Diskon sampai 50% di item pilihan. Buru sebelum habis!')),
              ],
            ),
          ),
          const SizedBox(height: 12),

          // categories chips
          SizedBox(
            height: 44,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: shop.categories.map((c) =>
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: CategoryChip(
                    label: c.nama,
                    selected: selectedCategory == c.id,
                    onTap: () {
                      // buka category page
                      Navigator.push(context, MaterialPageRoute(builder: (_) => CategoryPage(categoryId: c.id, categoryName: c.nama)));
                    },
                  ),
                )
              ).toList(),
            ),
          ),
          const SizedBox(height: 12),

          // product list (filtered)
          const Text('Produk', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 8),
          ...filteredProducts.map((p) => ProductCard(product: p)).toList(),
        ],
      ),
    );
  }
}
