import 'package:flutter/material.dart';

class AnalystsTopStocks extends StatelessWidget {
  const AnalystsTopStocks({super.key});

  @override
  Widget build(BuildContext context) {
    final data = List.generate(
      4,
      (index) => {
        'company': 'MSFT',
        'rating': 'Strong Buy',
        'price': '\$420.00',
        'change': '+2.31%',
      },
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Analysts Top Stocks', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        ...data.map((stock) => Card(
              margin: const EdgeInsets.symmetric(vertical: 4),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              child: ListTile(
                title: Text(stock['company']!),
                subtitle: Text(stock['rating']!, style: TextStyle(color: Colors.orange.shade800)),
                trailing: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(stock['price']!),
                    Text(
                      stock['change']!,
                      style: const TextStyle(color: Colors.green),
                    ),
                  ],
                ),
              ),
            )),
      ],
    );
  }
}
