import 'package:flutter/material.dart';
import 'package:rafimssarwa/Screens/widgets/market_stocks_middle_widget.dart';

class MarketStocksTestScreen extends StatelessWidget {
  const MarketStocksTestScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        child: Column(children: [MarketStocksMiddleWidget()]),
      ),
    );
  }
}
