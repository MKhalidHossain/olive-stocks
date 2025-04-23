import 'package:flutter/material.dart';

class EtfDailyRatings extends StatelessWidget {
  const EtfDailyRatings({super.key});

  @override
  Widget build(BuildContext context) {
    final filters = ['Upgraded', 'Downgraded', 'Initiated'];
    String selected = filters[0];

    final data = List.generate(
      3,
      (index) => {
        'analyst': 'BlackRock',
        'symbol': 'IVV',
        'price': '\$412.00',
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
          ...data.map((etf) => ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(etf['analyst']!),
                subtitle: Text(etf['symbol']!),
                trailing: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(etf['price']!),
                    Text(
                      etf['rating']!,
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
