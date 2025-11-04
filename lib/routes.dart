import 'package:flutter/material.dart';
import 'pages/splashScreen.dart';
import 'pages/berandaku.dart';
import 'pages/menuku.dart';

class Routes {
  static const splash = '/';
  static const home = '/home';
  static const menu = '/menu';
  static const category = '/category';
  static const productDetail = '/product';

  static final routes = <String, WidgetBuilder>{
    splash: (_) => const SplashPage(),
    home: (_) => const HomePage(),
    menu: (_) => const MenuPage(),
  };
}