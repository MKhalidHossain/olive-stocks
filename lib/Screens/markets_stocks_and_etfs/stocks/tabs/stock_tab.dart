// lib/screens/markets/widgets/stocks_tab.dart

import 'package:flutter/material.dart';
import 'package:rafimssarwa/Screens/markets_stocks_and_etfs/stocks/models/stock_model.dart';
import 'package:rafimssarwa/Screens/markets_stocks_and_etfs/stocks/widgets/daily_analyst_rating.dart';
import 'package:rafimssarwa/Screens/markets_stocks_and_etfs/stocks/widgets/most_traded_stocks.dart';
import 'package:rafimssarwa/Screens/markets_stocks_and_etfs/stocks/widgets/top_daily_stocks.dart';
import 'package:rafimssarwa/Screens/markets_stocks_and_etfs/stocks/widgets/top_gainers_losers.dart';
import 'package:rafimssarwa/Screens/markets_stocks_and_etfs/stocks/widgets/upcoming_events.dart';


class StocksTab extends StatelessWidget {
  final List<dynamic> topDailyStocks; // Replace dynamic with your model if you have one

  const StocksTab({Key? key, required this.topDailyStocks}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          const TopGainersLosers(),
          const SizedBox(height: 16),
          const MostTradedStocks(),
          const SizedBox(height: 16),
          const UpcomingEvents(),
          const SizedBox(height: 16),
          TopDailyStocksWidget(stocks: List<Stock>.from(topDailyStocks)),
          const SizedBox(height: 16),
          const DailyAnalystRating(),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}