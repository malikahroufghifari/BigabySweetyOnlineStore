import 'package:flutter/material.dart';

class NastarDetailpage extends StatelessWidget {
  const NastarDetailpage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 13, left: 20, right: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  //Back Start
                  Container(
                    padding: EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: const Color(0xCC4C763B),
                      borderRadius: BorderRadius.circular(28),
                    ),
                    child: Icon(Icons.arrow_back_rounded, color: Colors.white),
                  ),
                  //Back End

                  //Share Start
                  Container(
                    padding: EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: const Color(0xCC4C763B),
                      borderRadius: BorderRadius.circular(28),
                    ),
                    child: Icon(Icons.share_rounded, color: Colors.white),
                  ),
                  //Share End
                ],
              ),
            ),

            SizedBox(height: 12),

            //Image 1 Start
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18),
              child: Container(
                height: 300,
                width: double.maxFinite,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage("assets/pict1_nastar.jpg"),
                    fit: BoxFit.cover,
                  ),
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(
                    color: const Color(0xCC4C763B),
                    style: BorderStyle.solid,
                  ),
                ),
              ),
            ),
            //Image 1 End
            SizedBox(height: 12),
            //Tittle Start
            Padding(
              padding: const EdgeInsets.only(left: 32),
              child: Text(
                "Nastar",
                style: TextStyle(
                  color: Color(0xFF043915),
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            //Tittle End

            //Price Start
            Padding(
              padding: const EdgeInsets.only(left: 32),
              child: Text(
                "Rp125.000,-",
                style: TextStyle(
                  color: Color(0xFF8FA31E),
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            //Price End
            SizedBox(height: 8),
            //garis Start
            Padding(
              padding: const EdgeInsets.only(left: 32, right: 32),
              child: Container(
                height: 2,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: const Color(0x99043915),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            //garis End
            SizedBox(height: 8),
            //Text Start
            Padding(
              padding: const EdgeInsets.only(left: 32, right: 32),
              child: Text(
                "Nastar kemasan 500 gram merupakan pilihan praktis bagi pecinta kue tradisional khas Indonesia yang ingin menikmati cita rasa lembut dan manisnya dalam jumlah cukup banyak. Dengan berat setengah kilogram, kemasan ini biasanya berisi sekitar 25–35 potong nastar berukuran sedang, tergantung produsen dan bentuknya. Kue nastar terkenal dengan teksturnya yang renyah di luar namun lembut di dalam, berpadu dengan isian selai nanas yang manis-asam menyegarkan. Kemasan 500 gram umumnya menggunakan toples plastik atau wadah kedap udara agar menjaga kesegaran dan aroma kue lebih lama, sehingga cocok dijadikan hidangan saat hari raya, oleh-oleh, maupun camilan keluarga sehari-hari.",
                style: TextStyle(
                  color: const Color(0xCC043915),
                  fontWeight: FontWeight.w200,
                ),
              ),
            ),
            //Text End
            SizedBox(height: 18),
            //Opsi Start
            Padding(
              padding: const EdgeInsets.only(left: 32, right: 32),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  //add to cart Start
                  Container(
                    
                    height: 50,
                    width: 200,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      border: Border.all(color: const Color(0xCC4C763B)),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      "Add to Cart",
                      style: TextStyle(color: Color(0xFF043915)),
                    ),
                  ),
                  //add to cart End
                ],
              ),
            ),
            //Opsi End
          ],
        ),
      ),
    );
  }
}
