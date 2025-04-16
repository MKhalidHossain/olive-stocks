import 'package:flutter/material.dart';
import 'package:rafimssarwa/Screens/notification_screen/widgets/notification_list.dart';


class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  _NotificationScreenState createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    _tabController = TabController(length: 3, vsync: this);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications'),
        leading: const BackButton(),
      ),
      body: Column(
        children: [
          // Custom Tab Row with "Clear all"
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: Row(
              children: [
                Expanded(
                  child: TabBar(
                    controller: _tabController,
                    isScrollable: true,
                    indicatorColor: Colors.green,
                    labelColor: Colors.green,
                    unselectedLabelColor: Colors.black,
                    tabs: const [
                      Tab(text: 'Today(10)'),
                      Tab(text: 'Previous'),
                      Tab(text: 'Mark as read'),
                    ],
                  ),
                ),
                TextButton(
                  onPressed: () {
                    // clear all action
                  },
                  child: const Text(
                    'Clear all',
                    style: TextStyle(color: Colors.red),
                  ),
                ),
              ],
            ),
          ),

          const Divider(height: 1),

          // Tab Views
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: const [
                NotificationList(),
                NotificationList(),
                NotificationList(),
                NotificationList(),
                NotificationList(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
