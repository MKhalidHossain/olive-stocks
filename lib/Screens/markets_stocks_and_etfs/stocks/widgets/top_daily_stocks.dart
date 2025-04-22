import 'package:flutter/material.dart';
import 'package:rafimssarwa/Screens/markets_stocks_and_etfs/stocks/models/stock_model.dart';

import 'package:rafimssarwa/common_widgets/custom_stock_card.dart';

class TopDailyStocksWidget extends StatelessWidget {
  final List<Stock> stocks;

  const TopDailyStocksWidget({super.key, required this.stocks});

  @override
  Widget build(BuildContext context) {
    return CustomStockCard(title: 'Top Daily Stocks', stocks: stocks);
  }
}
