import 'package:flutter/material.dart';

class DailyAnalystRating extends StatelessWidget {
  const DailyAnalystRating({super.key});

  @override
  Widget build(BuildContext context) {
    final filters = ['Upgraded', 'Downgraded', 'New Rating'];
    String selected = filters[0];

    final data = List.generate(
      3,
      (index) => {
        'analyst': 'Deutsche Bank',
        'ticker': 'MSFT',
        'price': '\$420.00',
        'rating': 'Buy',
      },
    );

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Daily Analyst Rating', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Row(
            children: filters.map((filter) {
              return Padding(
                padding: const EdgeInsets.only(right: 8.0),
                child: ChoiceChip(
                  label: Text(filter),
                  selected: selected == filter,
                  onSelected: (_) {},
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 8),
          ...data.map((item) => ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(item['analyst']!),
                subtitle: Text(item['ticker']!),
                trailing: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(item['price']!),
                    Text(
                      item['rating']!,
                      style: const TextStyle(color: Colors.green),
                    ),
                  ],
                ),
              )),
        ],
      ),
    );
  }
}
