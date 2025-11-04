import 'package:flutter/material.dart';
import '../models/category.dart';
import '../models/product.dart';

class Shopprovider extends ChangeNotifier {
  String userName = 'Malikah';

  double saldo = 120000;
  int points = 12000;
  int voucher = 2;
  int stamps = 3;

  final List<CategoryModel> categories = [
    CategoryModel(id: 'Chocolate', nama: 'Chocolate'),
    CategoryModel(id: 'Chese', nama: 'Chese'),
    CategoryModel(id: 'Nusantara', nama: 'Nusantara Series'),
  ];

  final List<ProductModel> products = [
    ProductModel(
      id: '01',
      namaProduk: 'Chocochips Cookies',
      harga: 12000,
      categoryId: 'Chocolate',
      deskripsiSingkat: 'Original Cookies with Chococips on top',
      deskripsiPanjang:
          '"Original Cookies with Chocochips on top" menggambarkan kue kering klasik yang selalu disukai banyak orang. Setiap gigitan menawarkan perpaduan sempurna antara tekstur renyah dari kue dan lelehan cokelat chocochips di atasnya yang menggugah selera. Aroma khas mentega dan vanila yang menguar saat kue baru matang menciptakan sensasi kehangatan dan kenyamanan. Inovasi ini tidak hanya menambah cita rasa, tetapi juga estetika visual yang menarik, menjadikannya camilan ideal untuk dinikmati kapan saja, baik sebagai teman minum teh santai atau sebagai hidangan penutup yang memuaskan. Kehadiran chocochips di bagian atas juga memberikan janji kenikmatan manis di setiap kepingnya.',
      beratBersih: '25gr',
      packaging: 'plastic',
      tanggalKadaluarsa: '25 November 2025',
    ),
    ProductModel(
      id: '02',
      namaProduk: 'Double Chocochips Cookies',
      harga: 12000,
      categoryId: 'Chocolate',
      deskripsiSingkat: 'Original Cookies with Chococips on top',
      deskripsiPanjang:
          '"Original Cookies with Chocochips on top" menggambarkan kue kering klasik yang selalu disukai banyak orang. Setiap gigitan menawarkan perpaduan sempurna antara tekstur renyah dari kue dan lelehan cokelat chocochips di atasnya yang menggugah selera. Aroma khas mentega dan vanila yang menguar saat kue baru matang menciptakan sensasi kehangatan dan kenyamanan. Inovasi ini tidak hanya menambah cita rasa, tetapi juga estetika visual yang menarik, menjadikannya camilan ideal untuk dinikmati kapan saja, baik sebagai teman minum teh santai atau sebagai hidangan penutup yang memuaskan. Kehadiran chocochips di bagian atas juga memberikan janji kenikmatan manis di setiap kepingnya.',
      beratBersih: '25gr',
      packaging: 'plastic',
      tanggalKadaluarsa: '25 November 2025',
    ),
    ProductModel(
      id: '01',
      namaProduk: 'Chese Cookies',
      harga: 12000,
      categoryId: 'Chese',
      deskripsiSingkat: 'Original Cookies with Chococips on top',
      deskripsiPanjang:
          '"Original Cookies with Chocochips on top" menggambarkan kue kering klasik yang selalu disukai banyak orang. Setiap gigitan menawarkan perpaduan sempurna antara tekstur renyah dari kue dan lelehan cokelat chocochips di atasnya yang menggugah selera. Aroma khas mentega dan vanila yang menguar saat kue baru matang menciptakan sensasi kehangatan dan kenyamanan. Inovasi ini tidak hanya menambah cita rasa, tetapi juga estetika visual yang menarik, menjadikannya camilan ideal untuk dinikmati kapan saja, baik sebagai teman minum teh santai atau sebagai hidangan penutup yang memuaskan. Kehadiran chocochips di bagian atas juga memberikan janji kenikmatan manis di setiap kepingnya.',
      beratBersih: '25gr',
      packaging: 'plastic',
      tanggalKadaluarsa: '25 November 2025',
    ),
    ProductModel(
      id: '01',
      namaProduk: 'Kastengel',
      harga: 12000,
      categoryId: 'Chese',
      deskripsiSingkat: 'Original Cookies with Chococips on top',
      deskripsiPanjang:
          '"Original Cookies with Chocochips on top" menggambarkan kue kering klasik yang selalu disukai banyak orang. Setiap gigitan menawarkan perpaduan sempurna antara tekstur renyah dari kue dan lelehan cokelat chocochips di atasnya yang menggugah selera. Aroma khas mentega dan vanila yang menguar saat kue baru matang menciptakan sensasi kehangatan dan kenyamanan. Inovasi ini tidak hanya menambah cita rasa, tetapi juga estetika visual yang menarik, menjadikannya camilan ideal untuk dinikmati kapan saja, baik sebagai teman minum teh santai atau sebagai hidangan penutup yang memuaskan. Kehadiran chocochips di bagian atas juga memberikan janji kenikmatan manis di setiap kepingnya.',
      beratBersih: '25gr',
      packaging: 'plastic',
      tanggalKadaluarsa: '25 November 2025',
    ),
  ];

  final Set<String> favorites = {};
  final Map<String, int> cart = {};

  List<ProductModel> searchProducts(String query) {
    final q = query.toLowerCase();
    return products
        .where(
          (p) =>
              p.namaProduk.toLowerCase().contains(q) ||
              p.deskripsiSingkat.toLowerCase().contains(q),
        )
        .toList();
  }

  List<ProductModel> productsByCategory(String categoryId) {
    return products.where((p) => p.categoryId == categoryId).toList();
  }

  bool isFavorite(String productId) => favorites.contains(productId);
  void toggleFavorite(String productId) {
    if (favorites.contains(productId)) {
      favorites.remove(productId);
    } else {
      favorites.add(productId);
    }
    notifyListeners();
  }

  void addToCart(String productId){
    cart.update(productId, (qty) => qty+1, ifAbsent: () => 1);
    notifyListeners();
  }

  void removeFromCart(String productId) {
    if (!cart.containsKey(productId)) return;
    final current = cart[productId]!;
    if (current <= 1) cart.remove(productId);
    else cart[productId] = current - 1;
    notifyListeners();
  }

  int cartCount() {
    return cart.values.fold(0, (a, b) => a + b);
  }
}
