import 'package:flutter/material.dart';
import 'package:rafimssarwa/Screens/analyst_profile/widgets/additional_info.dart';
import 'package:rafimssarwa/Screens/analyst_profile/widgets/best_rating.dart';
import 'package:rafimssarwa/Screens/analyst_profile/widgets/performance_section.dart';
import 'package:rafimssarwa/Screens/analyst_profile/widgets/profile_header.dart';
import 'package:rafimssarwa/Screens/analyst_profile/widgets/stock_rating_distribution.dart';
import 'package:rafimssarwa/common_widgets/custom_button.dart';

import 'widgets/stock_coverage_table.dart';

class AnalystProfileScreen extends StatelessWidget {
  AnalystProfileScreen({super.key});

  final stockData = [
    {
      "company": "VRNT",
      "subtitle": "Verint Systems",
      "position": "BUY",
      "price": "\$33.00",
      "date": "04/01/2025",
      "change": "+12.30%",
      "status": "Upside",
    },
    {
      "company": "VRNT",
      "subtitle": "Verint Systems",
      "position": "Hold",
      "price": "\$31.00",
      "date": "03/30/2025",
      "change": "-0.75%",
      "status": "Downside",
    },
    {
      "company": "VRNT",
      "subtitle": "Verint Systems",
      "position": "BUY",
      "price": "\$32.50",
      "date": "03/25/2025",
      "change": "+15.00%",
      "status": "Upside",
    },
    {
      "company": "VRNT",
      "subtitle": "Verint Systems",
      "position": "BUY",
      "price": "\$30.00",
      "date": "03/28/2025",
      "change": "+9.45%",
      "status": "Upside",
    },
    {
      "company": "VRNT",
      "subtitle": "Verint Systems",
      "position": "Sell",
      "price": "\$29.00",
      "date": "04/02/2025",
      "change": "-5.80%",
      "status": "Downside",
    },
    {
      "company": "VRNT",
      "subtitle": "Verint Systems",
      "position": "Hold",
      "price": "\$28.50",
      "date": "03/29/2025",
      "change": "+2.50%",
      "status": "Upside",
    },
    {
      "company": "VRNT",
      "subtitle": "Verint Systems",
      "position": "BUY",
      "price": "\$34.00",
      "date": "04/03/2025",
      "change": "+18.20%",
      "status": "Upside",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Analyst Profile"),
        leading: const BackButton(),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            HeaderSection(),
            SizedBox(height: 16),
            PerformanceSection(),
            SizedBox(height: 16),
            CustomButton(
              text: 'Follow',
              textSize: 18,
              hasIcon: true,
              icon: Icons.person,
              borderRadius: 8,
              verticalPadding: 8,
              // need to nevigate for follow button
              onPressed: () {},
            ),
            SizedBox(height: 16),

            StockRatingDistribution(),
            SizedBox(height: 16),
            AdditionalInfoSection(),
            SizedBox(height: 16),
            BestRatingSection(),
            const SizedBox(height: 16),
            StockCoverageTable(stockData: stockData),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 3,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.pie_chart),
            label: 'Portfolio',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.article), label: 'News'),
          BottomNavigationBarItem(
            icon: Icon(Icons.bar_chart),
            label: 'Markets',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.star), label: 'Experts'),
          BottomNavigationBarItem(icon: Icon(Icons.menu), label: 'Menu'),
        ],
      ),
    );
  }
}
