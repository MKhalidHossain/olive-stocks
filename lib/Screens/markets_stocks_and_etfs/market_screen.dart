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
import 'package:rafimssarwa/common_widgets/tow_tabs_bar_custom.dart';
// Added import for MarketHeaderCards


class MarketScreen extends StatefulWidget {
  const MarketScreen({super.key});

  @override
  State<MarketScreen> createState() => _MarketScreenState();
}

class _MarketScreenState extends State<MarketScreen> with TickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Markets'),
      ),
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            toolbarHeight: 100,
            automaticallyImplyLeading: false,
            pinned: true,
            title: const Padding(
              padding: EdgeInsets.all(0),
              child: MarketHeaderCards(), // Shared header
            ),
          ),
          
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0,vertical: 16),
              child: TwoTabsBarCustom(
                tabController: _tabController,
                firstTabText: "Stocks",
                secondTabText: "ETFs",
              ),
            ),
          ), 
          SliverFillRemaining(
            child: TabBarView(
              controller: _tabController,
              children: [
                Flexible(child: _buildStocksTab()),
                _buildEtfsTab(),
              ],
            ),
          ),               
        ],
      ),
    );
  }
Widget _buildStocksTab() {
    return ListView(
      padding: const EdgeInsets.all(12),
      children: const [
        SizedBox(height: 16),
        UpcomingEvents(),
        SizedBox(height: 16),
        AnalystsTopStocks(),
        SizedBox(height: 16),
        DailyAnalystRating(),
        SizedBox(height: 16),
        
        MostTradedStocks(),
        SizedBox(height: 16),
        
      ],
    );
  }

  // ETFs tab content
  Widget _buildEtfsTab() {
    return ListView(
      padding: const EdgeInsets.all(12),
      children: const [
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
    );
  }
}