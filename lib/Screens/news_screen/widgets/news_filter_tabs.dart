import 'package:flutter/material.dart';

class NewsFilterTabs extends StatefulWidget {
  const NewsFilterTabs({super.key});

  @override
  _NewsFilterTabsState createState() => _NewsFilterTabsState();
}

class _NewsFilterTabsState extends State<NewsFilterTabs> {
  bool isNewsTab = false;
  String selectedFilter = 'Watchlist';

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          // News / Breaking News toggle
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () {
                    setState(() {
                      isNewsTab = true;
                    });
                  },
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size.fromHeight(50),
                    side: BorderSide(color: Colors.green),
                    backgroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: Text(
                    "News",
                    style: TextStyle(
                      fontSize: 20,
                      color: Colors.black,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
              SizedBox(width: 5),
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    setState(() {
                      isNewsTab = false;
                    });
                  },
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size.fromHeight(50),
                    backgroundColor: Colors.green,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: Text(
                    "Breaking News",
                    style: TextStyle(
                      fontSize: 20,
                        color: Colors.white, 
                        fontWeight: FontWeight.w500
                      ),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 12),

          // Watchlist and All News pills
          Row(
            children: [
              GestureDetector(
                onTap: () {
                  setState(() {
                    selectedFilter = 'Watchlist';
                  });
                },
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: selectedFilter == 'Watchlist'
                        ? Colors.green
                        : Colors.grey.shade200,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    'Watchlist',
                    style: TextStyle(
                      color: selectedFilter == 'Watchlist'
                          ? Colors.white
                          : Colors.black,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
              SizedBox(width: 10),
              GestureDetector(
                onTap: () {
                  setState(() {
                    selectedFilter = 'All News';
                  });
                },
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: selectedFilter == 'All News'
                        ? Colors.green
                        : Colors.grey.shade200,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    'All News',
                    style: TextStyle(
                      color: selectedFilter == 'All News'
                          ? Colors.white
                          : Colors.black,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}