// import 'package:flutter/material.dart';
// import 'package:rafimssarwa/Screens/markets_stocks_and_etfs/etfs/widgets/etf_analysts_top.dart';
// import 'package:rafimssarwa/Screens/markets_stocks_and_etfs/etfs/widgets/etf_daily_ratings.dart';
// import 'package:rafimssarwa/Screens/markets_stocks_and_etfs/etfs/widgets/etf_most_traded.dart';
// import 'package:rafimssarwa/Screens/markets_stocks_and_etfs/etfs/widgets/etf_top_daily.dart';
// import 'package:rafimssarwa/Screens/markets_stocks_and_etfs/etfs/widgets/etf_upcoming_events.dart';
// import 'package:rafimssarwa/Screens/markets_stocks_and_etfs/stocks/models/analysis_model.dart';
// import 'package:rafimssarwa/Screens/markets_stocks_and_etfs/stocks/models/event_model.dart';
// import 'package:rafimssarwa/Screens/markets_stocks_and_etfs/stocks/models/stock_model.dart';
// import 'package:rafimssarwa/Screens/markets_stocks_and_etfs/stocks/tabs/etfs_tab.dart';
// import 'package:rafimssarwa/Screens/markets_stocks_and_etfs/stocks/tabs/stock_tab.dart';
// import 'package:rafimssarwa/Screens/markets_stocks_and_etfs/stocks/widgets/top_daily_stocks.dart';
// import 'package:rafimssarwa/Screens/markets_stocks_and_etfs/stocks/widgets/daily_analyst_rating.dart';
// import 'package:rafimssarwa/Screens/markets_stocks_and_etfs/stocks/widgets/market_header_card.dart';
// import 'package:rafimssarwa/Screens/markets_stocks_and_etfs/stocks/widgets/most_traded_stocks.dart';
// import 'package:rafimssarwa/Screens/markets_stocks_and_etfs/stocks/widgets/top_gainers_losers.dart';
// import 'package:rafimssarwa/Screens/markets_stocks_and_etfs/stocks/widgets/upcoming_events.dart';
// import 'package:rafimssarwa/common_widgets/custom_appbar.dart';
// import 'package:rafimssarwa/common_widgets/tow_tabs_bar_custom.dart';
// // Added import for MarketHeaderCards

// class MarketScreen extends StatefulWidget {
//   const MarketScreen({super.key});

//   @override
//   State<MarketScreen> createState() => _MarketScreenState();
// }
// final List<Stock> topDailyStocks = [
//   Stock(company: 'AAPL', value1: '\$145.00', value2: '+3.25%', isPositive: true),
//   Stock(company: 'GOOG', value1: '\$2734.50', value2: '+1.78%', isPositive: true),
//   Stock(company: 'MSFT', value1: '\$299.10', value2: '+2.45%', isPositive: true),
// ];

// final List<Stock> mostTradedStocks = [
//   Stock(company: 'NVDA', value1: '10.5M', value2: '-1.23%', isPositive: false),
//   Stock(company: 'TSLA', value1: '8.3M', value2: '-2.11%', isPositive: false),
// ];

// final List<Event> upcomingEvents = [
//   Event(symbol: 'META', event: 'Earnings Call', date: 'Today'),
//   Event(symbol: 'AMZN', event: 'Dividend', date: 'Tomorrow'),
// ];

// final List<AnalystStock> analystsTopStocks = [
//   AnalystStock(analyst: 'Analyst A', company: 'NFLX', price: '\$610.00'),
//   AnalystStock(analyst: 'Analyst B', company: 'TSLA', price: '\$720.00'),
// ];

// final List<AnalystStock> dailyAnalystRatings = [
//   AnalystStock(analyst: 'John Doe', company: 'AAPL', price: '\$145.10'),
//   AnalystStock(analyst: 'Jane Smith', company: 'GOOG', price: '\$2734.50'),
// ];


// class _MarketScreenState extends State<MarketScreen>
//     with TickerProviderStateMixin {
//   late TabController _tabController;
//   final ScrollController _scrollController = ScrollController();

//   @override
//   void initState() {
//     super.initState();
//     _tabController = TabController(length: 2, vsync: this);
//   }

//   @override
//   void dispose() {
//     _tabController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return SafeArea(
//       child: Scaffold(
//         body: CustomScrollView(
//           slivers: [
//             SliverAppBar(
//               toolbarHeight: MediaQuery.of(context).size.height * 0.2,
//               automaticallyImplyLeading: false,
//               pinned: true,
//               title: Column(
//                 children: [
//                   CustomAppBar(
//                     appBarTitle: "Markets",
//                     isDefaultIcon: true,
//                   ),
      
//                   const Padding(
//                     padding: EdgeInsets.all(0),
//                     child: MarketHeaderCards(), // Shared header
//                   ),
                  
//                 ],
//               ),
//             ),
      
           
//             SliverFillRemaining(
//               child: TabBarView(
//                 controller: _tabController,
//                 children: [
//                   Flexible(
//                   child: StocksTab(topDailyStocks: topDailyStocks,

//                   ),
//                   ),
//                    EtfsTab(tabController: _tabController,),],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   // Widget _buildStocksTab() {
//   //   return SingleChildScrollView(
//   //     child: Column(
//   //       children: [
//   //         SizedBox(
//   //           height: MediaQuery.of(context).size.height * 0.08,
//   //           child: Padding(
//   //                 padding: const EdgeInsets.symmetric(
//   //                   horizontal: 16.0,
//   //                   vertical: 16,
//   //                 ),
//   //                 child: TwoTabsBarCustom(
//   //                   tabController: _tabController,
//   //                   firstTabText: "Stocks",
//   //                   secondTabText: "ETFs",
//   //                 ),
//   //               ),
//   //         ),
//   //         const TopGainersLosers(),
//   //         const SizedBox(height: 16),
//   //         const MostTradedStocks(),
//   //         const SizedBox(height: 16),
//   //         const UpcomingEvents(),
//   //         const SizedBox(height: 16),
//   //          TopDailyStocksWidget(stocks: topDailyStocks,),
//   //         const SizedBox(height: 16),
//   //         const DailyAnalystRating(),
//   //         const SizedBox(height: 16),
//   //       ],
//   //     ),
//   //   );
//   // }

//   // // ETFs tab content
//   // Widget _buildEtfsTab() {
//   //   return SingleChildScrollView(
//   //     child: Column(
//   //       children: [
//   //         SizedBox(
//   //           height: MediaQuery.of(context).size.height * 0.08,
//   //           child: Padding(
//   //                 padding: const EdgeInsets.symmetric(
//   //                   horizontal: 16.0,
//   //                   vertical: 16,
//   //                 ),
//   //                 child: TwoTabsBarCustom(
//   //                   tabController: _tabController,
//   //                   firstTabText: "Stocks",
//   //                   secondTabText: "ETFs",
//   //                 ),
//   //               ),
//   //         ),
//   //         const SizedBox(height: 16),
//   //         //const EtfTopGainersLosers(),
//   //         const SizedBox(height: 16),
//   //         const EtfMostTraded(),
//   //         const SizedBox(height: 16),
//   //         const EtfUpcomingEvents(),
//   //         const SizedBox(height: 16),
//   //         const EtfAnalystsTop(),
//   //         const SizedBox(height: 16),
//   //         const EtfDailyRatings(),
//   //       ],
//   //     ),
//   //   );
//   // }
// }

import 'package:flutter/material.dart';
import 'package:rafimssarwa/Screens/markets_stocks_and_etfs/stocks/models/stock_model.dart';
import 'package:rafimssarwa/Screens/markets_stocks_and_etfs/stocks/tabs/etfs_tab.dart';
import 'package:rafimssarwa/Screens/markets_stocks_and_etfs/stocks/tabs/stock_tab.dart';
import 'package:rafimssarwa/common_widgets/custom_appbar.dart';
import 'package:rafimssarwa/common_widgets/tow_tabs_bar_custom.dart';
import 'package:rafimssarwa/Screens/markets_stocks_and_etfs/stocks/widgets/market_header_card.dart';

class MarketScreen extends StatefulWidget {
  const MarketScreen({super.key});

  @override
  State<MarketScreen> createState() => _MarketScreenState();
}

class _MarketScreenState extends State<MarketScreen> {
  int selectedTabIndex = 0;

  final List<Stock> topDailyStocks = [
    Stock(company: 'AAPL', value1: '\$145.00', value2: '+3.25%', isPositive: true),
    Stock(company: 'GOOG', value1: '\$2734.50', value2: '+1.78%', isPositive: true),
    Stock(company: 'MSFT', value1: '\$299.10', value2: '+2.45%', isPositive: true),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          const SizedBox(height: 20),
          /// Fixed Top AppBar
          CustomAppBar(appBarTitle: "Markets", isDefaultIcon: true),

          /// Fixed Header Cards
          const MarketHeaderCards(),

          /// Scrollable Content: Tabs + Content
          Expanded(
            child: ListView(
              padding: const EdgeInsets.only(top: 8),
              children: [
                /// Tabs
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: TwoTabsBarCustom(
                    firstTabText: "Stocks",
                    secondTabText: "ETFs",
                    selectedIndex: selectedTabIndex,
                    onTabChanged: (index) {
                      setState(() {
                        selectedTabIndex = index;
                      });
                    },
                  ),
                ),
                const SizedBox(height: 12),

                /// Tab Content
                if (selectedTabIndex == 0)
                  StocksTab(topDailyStocks: topDailyStocks)
                else
                  const EtfsTab(
                    // here show null can not be assgn to tabController parameter type 
                    tabController: null, // Pass the actual TabController if needed
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
