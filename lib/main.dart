import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'routes.dart';
import 'provider/shopProvider.dart';

void main() {
  runApp(const BigabyApp());
}

class BigabyApp extends StatelessWidget {
  const BigabyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => Shopprovider(),
      child: MaterialApp(
        title: 'Bigaby Sweety',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          primarySwatch: Colors.pink,
          useMaterial3: true,
        ),
        initialRoute: Routes.splash,
        routes: Routes.routes,
      ),
    );
  }
}
