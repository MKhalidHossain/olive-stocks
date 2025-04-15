import 'package:flutter/material.dart';
import 'package:rafimssarwa/Screens/news_screen/widgets/bottom_nev_bar.dart';
import 'package:rafimssarwa/Screens/news_screen/widgets/news_card.dart';
import 'package:rafimssarwa/Screens/news_screen/widgets/news_filter_tabs.dart';


class NewsScreen extends StatelessWidget {
  const NewsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNavBar(currentIndex: 1),
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text("News", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                  Row(
                    children: [
                      Icon(Icons.file_copy_outlined),
                      SizedBox(width: 10),
                      Icon(Icons.search),
                      SizedBox(width: 10),
                      Icon(Icons.notifications_none),
                      
                    ],
                  )
                ],
              ),
            ),
            // Search Bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: SizedBox(
                height: 45,
                child: TextField(
                  decoration: InputDecoration(
                    hintText: 'Search news',
                    suffixIcon: Icon(Icons.search),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(8.0)),
                  ),
                ),
              ),
            ),

            // Tabs
            NewsFilterTabs(),

            // News Cards
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                itemCount: 10,
                itemBuilder: (context, index) {
                  if (index == 5) {
                    return Column(
                      children: const [
                        SizedBox(height: 12),
                        TipCard(),
                        SizedBox(height: 12),
                        NewsCard(),
                      ],
                    );
                  }
                  return const NewsCard();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}