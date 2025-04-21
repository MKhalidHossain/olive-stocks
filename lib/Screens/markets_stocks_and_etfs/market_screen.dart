import 'package:flutter/material.dart';
import 'package:rafimssarwa/Screens/markets_stocks_and_etfs/etfs/widgets/etf_analysts_top.dart';
import 'package:rafimssarwa/Screens/markets_stocks_and_etfs/etfs/widgets/etf_daily_ratings.dart';
import 'package:rafimssarwa/Screens/markets_stocks_and_etfs/etfs/widgets/etf_most_traded.dart';
import 'package:rafimssarwa/Screens/markets_stocks_and_etfs/etfs/widgets/etf_top_gainers_losers.dart';
import 'package:rafimssarwa/Screens/markets_stocks_and_etfs/etfs/widgets/etf_upcoming_events.dart';
import 'package:rafimssarwa/Screens/markets_stocks_and_etfs/stocks/widgets/analysis_top_stocks.dart';
import 'package:rafimssarwa/Screens/markets_stocks_and_etfs/stocks/widgets/daily_analyst_rating.dart';
import 'package:rafimssarwa/Screens/markets_stocks_and_etfs/stocks/widgets/market_header_card.dart';
import 'package:rafimssarwa/Screens/markets_stocks_and_etfs/stocks/widgets/most_traded_stocks.dart';
import 'package:rafimssarwa/Screens/markets_stocks_and_etfs/stocks/widgets/top_gainers_losers.dart';
import 'package:rafimssarwa/Screens/markets_stocks_and_etfs/stocks/widgets/upcoming_events.dart';
import 'package:rafimssarwa/common_widgets/tab_switcher_screen.dart';

class MarketScreen extends StatefulWidget {
  const MarketScreen({super.key});

  @override
  State<MarketScreen> createState() => _MarketScreenState();
}

class _MarketScreenState extends State<MarketScreen> {
  int selectedIndex = 0;

  final List<String> tabLabels = ['Stocks', 'ETFs'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Markets'),
      ),
      body: Column(
        children: [
          const Padding(
            padding: EdgeInsets.all(12.0),
            child: MarketHeaderCards(), // Shared header
          ),
          TabSwitcherScreen(
            tabs: tabLabels,
            selectedIndex: selectedIndex,
            onSelected: (index) {
              setState(() {
                selectedIndex = index;
              });
            },
          ),
          Expanded(
            child: selectedIndex == 0 ? _buildStocksTab() : _buildEtfsTab(),
          ),
        ],
      ),
    );
  }

  Widget _buildStocksTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(12),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 16),
          TopGainersLosers(),
          SizedBox(height: 16),
          MostTradedStocks(),
          SizedBox(height: 16),
          UpcomingEvents(),
          SizedBox(height: 16),
          AnalystsTopStocks(),
          SizedBox(height: 16),
          DailyAnalystRating(),
        ],
      ),
    );
  }

  Widget _buildEtfsTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(12),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 16),
          EtfTopGainersLosers(),
          SizedBox(height: 16),
          EtfMostTraded(),
          SizedBox(height: 16),
          EtfUpcomingEvents(),
          SizedBox(height: 16),
          EtfAnalystsTop(),
          SizedBox(height: 16),
          EtfDailyRatings(),
        ],
      ),
    );
  }
}
