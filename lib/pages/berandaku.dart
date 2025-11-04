import 'package:flutter/material.dart';
import 'package:ta_bigabysweety/pages/kategoriHal.dart';
import 'package:provider/provider.dart';
import 'package:ta_bigabysweety/provider/shopProvider.dart';
import 'package:ta_bigabysweety/routes.dart';
import 'package:ta_bigabysweety/widgets/infoBox.dart';
import 'package:ta_bigabysweety/widgets/maskotku.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final shop = Provider.of<Shopprovider>(context);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.green.shade300,
        elevation: 0,
        actions: [
          Stack(
            alignment: Alignment.topRight,
            children: [
              IconButton(
                icon: Icon(Icons.shopping_cart_outlined),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("Cart page belum dibuat")),
                  );
                },
              ),
              if (shop.cartCount() > 0)
                Positioned(
                  right: 8,
                  top: 8,
                  child: CircleAvatar(
                    radius: 9,
                    backgroundColor: Colors.deepOrangeAccent,
                    child: Text(
                      '${shop.cartCount}',
                      style: const TextStyle(fontSize: 10, color: Colors.white),
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Halo, ${shop.userName}',
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 6),
          Text(
            'Selamat datang di Bigaby Sweety — nikmati kue kering spesial kami!',
          ),
          SizedBox(height: 16),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: InfoBox(
                  title: 'Saldo',
                  value: 'Rp ${shop.saldo.toStringAsFixed(0)}',
                  icon: Icons.account_balance_wallet,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: InfoBox(
                  title: 'Poin',
                  value: '${shop.points}',
                  icon: Icons.star,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: InfoBox(
                  title: 'Voucher',
                  value: '${shop.voucher}',
                  icon: Icons.card_giftcard,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: InfoBox(
                  title: 'Stamp',
                  value: '${shop.stamps}',
                  icon: Icons.local_activity,
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          MascotSection(
            onMenuPressed: () {
              Navigator.pushNamed(context, Routes.menu);
            },
          ),

          const SizedBox(height: 20),

          // promo sample
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.pink.shade50,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: const [
                Icon(Icons.local_offer, size: 36, color: Colors.pink),
                SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Dapatkan diskon 20% untuk pembelian pertama! Gunakan kode: BIGABY20',
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // quick categories preview (click to go to menu)
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Kategori populer',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              TextButton(
                onPressed: () => Navigator.pushNamed(context, Routes.menu),
                child: const Text('Lihat Semua'),
              ),
            ],
          ),

          SizedBox(
            height: 110,
            child: ListView(
              scrollDirection: Axis.horizontal,
              shrinkWrap: true,
              physics: const ClampingScrollPhysics(),
              children: shop.categories.map(
                (c) => GestureDetector(
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                        CategoryPage(categoryId: c.id, categoryName: c.nama)  
                    ),
                  ),
                  child: Container(
                    width: 120,
                    margin: const EdgeInsets.only(right: 12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                      boxShadow: [
                        BoxShadow(color: Colors.black12, blurRadius: 4),
                      ],
                    ),
                    padding: EdgeInsets.all(12),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Icon(
                          Icons.cookie_outlined,
                          size: 28,
                          color: Colors.brown.shade700,
                        ),
                        SizedBox(height: 8),
                        Text(c.nama, textAlign: TextAlign.center),
                        SizedBox(height: 4,),
                      ],
                    ),
                  ),
                )
              ).toList(),
            ),
          ),
          const SizedBox(height:80),
        ],
      ),
      ),
    );
  }
}
