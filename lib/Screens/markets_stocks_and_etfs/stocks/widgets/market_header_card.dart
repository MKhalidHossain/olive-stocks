import 'package:flutter/material.dart';

class MarketHeaderCards extends StatelessWidget {
  const MarketHeaderCards({super.key});

  @override
  Widget build(BuildContext context) {
    final List <Map<String, dynamic>>data = [
      {'title': 'US 500 Futures', 'price': '5,121.23', 'change': '+0.22 (+0.00%)', 'isPositive': true},
      {'title': 'US 500 Futures', 'price': '5,121.23', 'change': '-0.22 (0.00%)', 'isPositive': false},
      {'title': 'US 500 Futures', 'price': '5,121.23', 'change': '+0.22 (+0.00%)', 'isPositive': true},
    ];

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: data.map((item) {
        return Expanded(
          child: Card(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            color: Colors.grey.shade100,
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: [
                  Text(item['title']!, style: const TextStyle(fontSize: 12)),
                  Text(item['price']!, style: const TextStyle(fontWeight: FontWeight.bold)),
                  Text(
                    item['change']!,
                    style: TextStyle(
                      color: item['isPositive']! ? Colors.green : Colors.red,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}
