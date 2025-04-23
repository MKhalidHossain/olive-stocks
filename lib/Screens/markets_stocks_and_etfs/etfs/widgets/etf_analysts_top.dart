import 'package:flutter/material.dart';

class EtfAnalystsTop extends StatelessWidget {
  const EtfAnalystsTop({super.key});

  @override
  Widget build(BuildContext context) {
    final data = List.generate(
      4,
      (index) => {
        'symbol': 'VOO',
        'rating': 'Buy',
        'price': '\$410.00',
        'change': '+1.45%',
      },
    );

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Analysts Top ETFs', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          ...data.map((etf) => Card(
                margin: const EdgeInsets.symmetric(vertical: 4),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                child: ListTile(
                  title: Text(etf['symbol']!),
                  subtitle: Text(etf['rating']!),
                  trailing: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(etf['price']!),
                      Text(
                        etf['change']!,
                        style: const TextStyle(color: Colors.green),
                      ),
                    ],
                  ),
                ),
              )),
        ],
      ),
    );
  }
}
