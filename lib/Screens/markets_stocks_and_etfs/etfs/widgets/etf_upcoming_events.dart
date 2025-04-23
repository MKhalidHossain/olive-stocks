import 'package:flutter/material.dart';

class EtfUpcomingEvents extends StatelessWidget {
  const EtfUpcomingEvents({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> data = List.generate(
      3,
      (index) => {
        'country': '🇺🇸',
        'event': 'ETF Rebalance',
        'estimate': 'N/A',
        'date': 'Today',
      },
    );

    final List<String> filters = ['Distributions', 'Rebalancing', 'Dividends'];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Upcoming Events', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Row(
            children: filters.map((filter) {
              return Padding(
                padding: const EdgeInsets.only(right: 8.0),
                child: ChoiceChip(
                  label: Text(filter),
                  selected: filter == 'Rebalancing',
                  onSelected: (_) {},
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 8),
          ...data.map((event) => ListTile(
                contentPadding: EdgeInsets.zero,
                leading: Text(event['country']!, style: const TextStyle(fontSize: 24)),
                title: Text(event['event']!),
                subtitle: Text('Est: ${event['estimate']}'),
                trailing: Text(event['date']!),
              )),
        ],
      ),
    );
  }
}
