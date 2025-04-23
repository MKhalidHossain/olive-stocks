// lib/screens/markets/widgets/etfs_tab.dart

import 'package:flutter/material.dart';
import 'package:rafimssarwa/Screens/markets_stocks_and_etfs/etfs/widgets/etf_analysts_top.dart';
import 'package:rafimssarwa/Screens/markets_stocks_and_etfs/etfs/widgets/etf_daily_ratings.dart';
import 'package:rafimssarwa/Screens/markets_stocks_and_etfs/etfs/widgets/etf_most_traded.dart';
import 'package:rafimssarwa/Screens/markets_stocks_and_etfs/etfs/widgets/etf_upcoming_events.dart';
import 'package:rafimssarwa/common_widgets/tow_tabs_bar_custom.dart';

// import 'etf_top_gainers_losers.dart'; // Uncomment when ready

class EtfsTab extends StatelessWidget {
  final TabController ?tabController;

  const EtfsTab({Key? key, required this.tabController}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          const SizedBox(height: 16),
          // const EtfTopGainersLosers(),
          const SizedBox(height: 16),
          const EtfMostTraded(),
          const SizedBox(height: 16),
          const EtfUpcomingEvents(),
          const SizedBox(height: 16),
          const EtfAnalystsTop(),
          const SizedBox(height: 16),
          const EtfDailyRatings(),
        ],
      ),
    );
  }
}
