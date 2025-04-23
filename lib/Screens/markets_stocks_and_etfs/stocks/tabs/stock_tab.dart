// lib/screens/markets/widgets/stocks_tab.dart

import 'package:flutter/material.dart';
import 'package:rafimssarwa/Screens/markets_stocks_and_etfs/table/most_traded.dart';
import 'package:rafimssarwa/Screens/markets_stocks_and_etfs/table_model/most_traded_model.dart';
import 'package:rafimssarwa/Screens/markets_stocks_and_etfs/table_model/stock_etf_model.dart';
import 'package:rafimssarwa/Screens/markets_stocks_and_etfs/stocks/models/stock_model.dart';
import 'package:rafimssarwa/Screens/markets_stocks_and_etfs/stocks/widgets/daily_analyst_rating.dart';
import 'package:rafimssarwa/Screens/markets_stocks_and_etfs/stocks/widgets/top_daily_stocks.dart';
import 'package:rafimssarwa/Screens/markets_stocks_and_etfs/table/top_daily_stock_gainer_losers.dart';
import 'package:rafimssarwa/Screens/markets_stocks_and_etfs/stocks/widgets/upcoming_events.dart';

class StocksTab extends StatelessWidget {
  final List<FinancialInstrument> stockList = [
    FinancialInstrument(
      ticker: 'MSFT',
      description: 'Microsoft Corp.\nTech Giant',
      currentValue: 330.22,
      percentageChange: 1.45,
      valueChange: 4.72,
    ),
    FinancialInstrument(
      ticker: 'NFLX',
      description: 'Netflix Inc.\nStreaming Leader',
      currentValue: 420.67,
      percentageChange: -0.98,
      valueChange: -4.12,
    ),
    FinancialInstrument(
      ticker: 'NVDA',
      description: 'NVIDIA Corp.\nAI & GPUs',
      currentValue: 690.35,
      percentageChange: 3.87,
      valueChange: 25.75,
    ),
    FinancialInstrument(
      ticker: 'MSFT',
      description: 'Microsoft Corp.\nTech Giant',
      currentValue: 330.22,
      percentageChange: 1.45,
      valueChange: 4.72,
    ),
    FinancialInstrument(
      ticker: 'NFLX',
      description: 'Netflix Inc.\nStreaming Leader',
      currentValue: 420.67,
      percentageChange: -0.98,
      valueChange: -4.12,
    ),
    FinancialInstrument(
      ticker: 'NVDA',
      description: 'NVIDIA Corp.\nAI & GPUs',
      currentValue: 690.35,
      percentageChange: 3.87,
      valueChange: 25.75,
    ),

    FinancialInstrument(
      ticker: 'MSFT',
      description: 'Microsoft Corp.\nTech Giant',
      currentValue: 330.22,
      percentageChange: 1.45,
      valueChange: 4.72,
    ),
    FinancialInstrument(
      ticker: 'NFLX',
      description: 'Netflix Inc.\nStreaming Leader',
      currentValue: 420.67,
      percentageChange: -0.98,
      valueChange: -4.12,
    ),
    FinancialInstrument(
      ticker: 'NVDA',
      description: 'NVIDIA Corp.\nAI & GPUs',
      currentValue: 690.35,
      percentageChange: 3.87,
      valueChange: 25.75,
    ),
    FinancialInstrument(
      ticker: 'MSFT',
      description: 'Microsoft Corp.\nTech Giant',
      currentValue: 330.22,
      percentageChange: 1.45,
      valueChange: 4.72,
    ),
  ];
  final List<MsFinancialInstrument> stockList1 = [
    MsFinancialInstrument(
      ticker: 'MSFT',
      description: 'Microsoft Corp.\nTech Giant',
      currentValue: 16.49,
      percentageChange: 1.45,
      valueChange: 4.72,
    ),
    MsFinancialInstrument(
      ticker: 'NFLX',
      description: 'Netflix Inc.\nStreaming Leader',
      currentValue: 420.67,
      percentageChange: -0.98,
      valueChange: -4.12,
    ),
    MsFinancialInstrument(
      ticker: 'NVDA',
      description: 'NVIDIA Corp.\nAI & GPUs',
      currentValue: 690.35,
      percentageChange: 3.87,
      valueChange: 25.75,
    ),
    MsFinancialInstrument(
      ticker: 'MSFT',
      description: 'Microsoft Corp.\nTech Giant',
      currentValue: 330.22,
      percentageChange: 1.45,
      valueChange: 4.72,
    ),
    MsFinancialInstrument(
      ticker: 'NFLX',
      description: 'Netflix Inc.\nStreaming Leader',
      currentValue: 420.67,
      percentageChange: -0.98,
      valueChange: -4.12,
    ),
    MsFinancialInstrument(
      ticker: 'NVDA',
      description: 'NVIDIA Corp.\nAI & GPUs',
      currentValue: 690.35,
      percentageChange: 3.87,
      valueChange: 25.75,
    ),
    MsFinancialInstrument(
      ticker: 'MSFT',
      description: 'Microsoft Corp.\nTech Giant',
      currentValue: 330.22,
      percentageChange: 1.45,
      valueChange: 4.72,
    ),
    MsFinancialInstrument(
      ticker: 'NFLX',
      description: 'Netflix Inc.\nStreaming Leader',
      currentValue: 420.67,
      percentageChange: -0.98,
      valueChange: -4.12,
    ),
    MsFinancialInstrument(
      ticker: 'NVDA',
      description: 'NVIDIA Corp.\nAI & GPUs',
      currentValue: 690.35,
      percentageChange: 3.87,
      valueChange: 25.75,
    ),
    MsFinancialInstrument(
      ticker: 'MSFT',
      description: 'Microsoft Corp.\nTech Giant',
      currentValue: 330.22,
      percentageChange: 1.45,
      valueChange: 4.72,
    ),
  ];

  final List<dynamic>
  topDailyStocks; // Replace dynamic with your model if you have one

  StocksTab({Key? key, required this.topDailyStocks}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          TopGainersLosers(stocks: stockList),
          const SizedBox(height: 16),
          MostTradedTable(stocks: stockList1),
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
