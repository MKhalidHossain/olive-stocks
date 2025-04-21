import 'package:flutter/material.dart';

class TwoTabsBarCustom extends StatelessWidget {
  final TabController tabController;
  final String firstTabText;
  final String secondTabText;

  const TwoTabsBarCustom({
    super.key,
    required this.tabController,
    required this.firstTabText,
    required this.secondTabText,
  });

  @override
  Widget build(BuildContext context) {
    return TabBar(
      controller: tabController,
      indicatorSize: TabBarIndicatorSize.tab,
      dividerColor: Colors.transparent,
      indicatorWeight: 3,
      indicatorColor: Colors.green,
      labelColor: Colors.white,
      unselectedLabelColor: Colors.black,
      labelStyle: const TextStyle(fontWeight: FontWeight.bold),
      indicator: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: Colors.green,
      ),
      tabs: [
        Tab(text: firstTabText),
        Tab(text: secondTabText),
      ],
    );
  }
}
