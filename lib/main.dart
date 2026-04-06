import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_shopper/pages/history/history_provider.dart';
import 'package:provider_shopper/pages/main/main_page.dart';

import 'pages/order/order_provider.dart';

void main() {
  runApp(const ShopApp());
}

class ShopApp extends StatelessWidget {
  const ShopApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => OrderProvider()),
        ChangeNotifierProvider(create: (context) => HistoryProvider()),  // HistoryProvider qo'shildi
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: const MainPage(),
        routes: {
          MainPage.id: (context) => const MainPage(),
        },
      ),
    );
  }
}