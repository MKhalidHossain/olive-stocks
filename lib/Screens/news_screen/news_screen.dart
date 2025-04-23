// import 'package:flutter/material.dart';
// import 'package:rafimssarwa/Screens/news_screen/widgets/bottom_nev_bar.dart';
// import 'package:rafimssarwa/Screens/news_screen/widgets/breaking_news_card.dart';
// import 'package:rafimssarwa/Screens/news_screen/widgets/featured_news_card.dart';
// import 'package:rafimssarwa/Screens/news_screen/widgets/news_card.dart';
// import 'package:rafimssarwa/Screens/news_screen/widgets/tip_card.dart';

// class NewsScreen extends StatefulWidget {
//   const NewsScreen({super.key});

//   @override
//   State<NewsScreen> createState() => _NewsScreenState();
// }

// class _NewsScreenState extends State<NewsScreen> with TickerProviderStateMixin {
//   late TabController _tabController;
//   String selectedFilter = 'Watchlist';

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

//   Widget _buildFilterButton(String label) {
//     final bool isSelected = selectedFilter == label;
//     return GestureDetector(
//       onTap: () {
//         setState(() {
//           selectedFilter = label;
//         });
//       },
//       child: Container(
//         padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
//         decoration: BoxDecoration(
//           color: isSelected ? Colors.green : Colors.grey.shade200,
//           borderRadius: BorderRadius.circular(20),
//         ),
//         child: Text(
//           label,
//           style: TextStyle(
//             color: isSelected ? Colors.white : Colors.black,
//             fontWeight: FontWeight.w500,
//           ),
//         ),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       bottomNavigationBar: const BottomNavBar(currentIndex: 1),
//       body: SafeArea(
//         child: Column(
//           children: [
//             // Header
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: const [
//                   Text("News", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
//                   Row(
//                     children: [
//                       Icon(Icons.file_copy_outlined),
//                       SizedBox(width: 15),
//                       Icon(Icons.search),
//                       SizedBox(width: 15),
//                       Icon(Icons.notifications_none),
//                     ],
//                   )
//                 ],
//               ),
//             ),
//             const SizedBox(height: 10),
//             // Search Bar
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 16.0),
//               child: SizedBox(
//                 height: 45,
//                 child: TextField(
//                   decoration: InputDecoration(
//                     hintText: 'Search news',
//                     suffixIcon: const Icon(Icons.search),
//                     border: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(8.0),
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//             const SizedBox(height: 18),
//             // Tabs
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 16.0),
//               // make this tabbar to reuseable widget called two_tabs_bar_custom.dart
//               child: TabBar(
//                 controller: _tabController,
//                 indicatorSize: TabBarIndicatorSize.tab,
//                 dividerColor: Colors.transparent,
//                 indicatorWeight: 3,
//                 indicatorColor: Colors.green,
//                 labelColor: Colors.white,
//                 unselectedLabelColor: Colors.black,
//                 labelStyle: const TextStyle(fontWeight: FontWeight.bold),
//                 indicator: BoxDecoration(
//                   borderRadius: BorderRadius.circular(10),
//                   color: Colors.green,
//                 ),
//                 tabs: const [
//                   Tab(text: "News"),
//                   Tab(text: "Breaking News"),
//                 ],
//               ),
//             ),
//             // Filter Buttons
//             Padding(
//               padding: const EdgeInsets.only(top: 18, left: 16, right: 16, bottom: 10),
//               child: Row(
//                 children: [
//                   _buildFilterButton('Watchlist'),
//                   const SizedBox(width: 10),
//                   _buildFilterButton('All News'),
//                 ],
//               ),
//             ),
//             // News Cards
//             Expanded(
//               child: TabBarView(
//                 controller: _tabController,
//                 children: [
//                   // News Tab
//                   ListView.builder(
//                     padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
//                     itemCount: 11,
//                     itemBuilder: (context, index) {
//                       if (index == 0) {
//                         return const FeaturedNewsCard();
//                       } else if (index == 6) {
//                         return Column(
//                           children: const [
//                             SizedBox(height: 12),
//                             TipCard(),
//                             SizedBox(height: 12),
//                             NewsCard(),
//                           ],
//                         );
//                       }
//                       return const NewsCard();
//                     },
//                   ),
//                   // Breaking News Tab
//                   ListView.builder(
//                     padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
//                     itemCount: 11,
//                     itemBuilder: (context, index) {
//                       if (index == 0) {
//                         return const BreakingNewsCard();
//                       } else if (index == 6) {
//                         return Column(
//                           children: const [
//                             SizedBox(height: 12),
//                             TipCard(),
//                             SizedBox(height: 12),
//                             BreakingNewsCard(),
//                           ],
//                         );
//                       }
//                       return const BreakingNewsCard();
//                     },
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

//
//Code for reusable widget called two_tabs_bar_custom.dart
//

import 'package:flutter/material.dart';
import 'package:rafimssarwa/Screens/news_screen/widgets/bottom_nev_bar.dart';
import 'package:rafimssarwa/Screens/news_screen/widgets/breaking_news_card.dart';
import 'package:rafimssarwa/Screens/news_screen/widgets/featured_news_card.dart';
import 'package:rafimssarwa/Screens/news_screen/widgets/news_card.dart';
import 'package:rafimssarwa/Screens/news_screen/widgets/tip_card.dart';
import 'package:rafimssarwa/common_widgets/tow_tabs_bar_custom.dart';

class NewsScreen extends StatefulWidget {
  const NewsScreen({super.key});

  @override
  State<NewsScreen> createState() => _NewsScreenState();
}

class _NewsScreenState extends State<NewsScreen> with TickerProviderStateMixin {
  late TabController _tabController;
  int selectedTabIndex = 0; // Track the selected tab index
  String selectedFilter = 'Watchlist';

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

  Widget _buildFilterButton(String label) {
    final bool isSelected = selectedFilter == label;
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedFilter = label;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: isSelected ? Colors.green : Colors.grey.shade200,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.black,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: const BottomNavBar(currentIndex: 1),
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 16.0,
                vertical: 10,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text(
                    "News",
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  Row(
                    children: [
                      Icon(Icons.file_copy_outlined),
                      SizedBox(width: 15),
                      Icon(Icons.search),
                      SizedBox(width: 15),
                      Icon(Icons.notifications_none),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            // Search Bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: SizedBox(
                height: 45,
                child: TextField(
                  decoration: InputDecoration(
                    hintText: 'Search news',
                    suffixIcon: const Icon(Icons.search),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 18),
            // Tabs (Reusable)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child:
              // TwoTabsBarCustom(
              //   tabController: _tabController,
              //   firstTabText: "News",
              //   secondTabText: "Breaking News",
              // ),
              //here" selectedTabIndex" how to call
              TwoTabsBarCustom(
                firstTabText: "News",
                secondTabText: "Breaking News",
                selectedIndex: selectedTabIndex,
                onTabChanged: (index) {
                  setState(() {
                    selectedTabIndex = index;
                  });
                },
              ),
            ),
            // Filter Buttons
            Padding(
              padding: const EdgeInsets.only(
                top: 18,
                left: 16,
                right: 16,
                bottom: 10,
              ),
              child: Row(
                children: [
                  _buildFilterButton('Watchlist'),
                  const SizedBox(width: 10),
                  _buildFilterButton('All News'),
                ],
              ),
            ),
            // News Cards
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  // News Tab
                  ListView.builder(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 10,
                    ),
                    itemCount: 11,
                    itemBuilder: (context, index) {
                      if (index == 0) {
                        return const FeaturedNewsCard();
                      } else if (index == 6) {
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
                  // Breaking News Tab
                  ListView.builder(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 10,
                    ),
                    itemCount: 11,
                    itemBuilder: (context, index) {
                      if (index == 0) {
                        return const BreakingNewsCard();
                      } else if (index == 6) {
                        return Column(
                          children: const [
                            SizedBox(height: 12),
                            TipCard(),
                            SizedBox(height: 12),
                            BreakingNewsCard(),
                          ],
                        );
                      }
                      return const BreakingNewsCard();
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
