



import 'package:flutter/material.dart';
import 'package:rafimssarwa/Screens/Experts%20Screens/tabs/corporate_insider_tab.dart';
import 'package:rafimssarwa/Screens/Experts%20Screens/tabs/expert_category_page.dart';
import 'package:rafimssarwa/Screens/Experts%20Screens/tabs/financial_bloggers_tab.dart';
import 'package:rafimssarwa/Screens/Experts%20Screens/tabs/hege_fund_tab.dart';
import 'package:rafimssarwa/Screens/Experts%20Screens/tabs/individual_investors_tab.dart';
import 'package:rafimssarwa/Screens/Experts%20Screens/tabs/research_firms_tab.dart';
import 'package:rafimssarwa/Screens/Experts%20Screens/tabs/wall_street_tab.dart';
import 'package:rafimssarwa/common_widgets/bottom_nev_bar.dart';
import 'package:rafimssarwa/common_widgets/tab_switcher_screen.dart';


class TopExpertsScreen extends StatefulWidget {
  const TopExpertsScreen({super.key});

  @override
  State<TopExpertsScreen> createState() => _TopExpertsScreenState();
}

class _TopExpertsScreenState extends State<TopExpertsScreen> {
  int selectedTopTab = 0;

  final topTabs = [
    "Wall Street Analysts",
    "Hedge Fund Managers",
    "Corporate Insiders",
    "Financial Bloggers",
    "Individual Investors",
    "Research Firms",
  ];






  Widget getSelectedTabView(int index) {
    switch (index) {
      case 0:
        return  WallStreetTab(title: topTabs[index],);
      case 1:
        return  HedgeFundTab(title: topTabs[index],);
      case 2:
        return  CorporateInsiderTab(title: topTabs[index],);
      case 3:
        return  FinancialBloggersTab(title: topTabs[index],); // Duplicate tab
      case 4:
        return  IndividualInvestorsTab(title: topTabs[index],); // Duplicate tab
      case 5:
        return  ResearchFirmsTab(title: topTabs[index],); 
      default:
        return  ExpertCategoryPage(title: topTabs[index]);
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text("Top Experts", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                  Row(
                    children: [
                      Icon(Icons.search),
                      SizedBox(width: 15),
                      Icon(Icons.file_copy_outlined),
                      SizedBox(width: 15),
                      Icon(Icons.notifications_none),
                    ],
                  )
                ],
              ),
            ),

            // Top Tab Switcher
            TabSwitcherScreen(
              tabs: topTabs,
              selectedIndex: selectedTopTab,
              onSelected: (index) {
                setState(() => selectedTopTab = index);
              },
            ),

            // Selected tab content
            Expanded(child: getSelectedTabView(selectedTopTab)),
          ],
        ),

        // Bottom nav
        bottomNavigationBar: BottomNavBar(
          currentIndex: 3,
          onTap: (index) {
            // handle bottom nav logic
          },
        ),
      ),
    );
  }
}
