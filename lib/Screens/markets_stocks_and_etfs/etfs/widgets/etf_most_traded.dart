import 'package:flutter/material.dart';

class EtfMostTraded extends StatelessWidget {
  const EtfMostTraded({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> etfs = List.generate(
      6,
      (index) => {
        'symbol': 'QQQ',
        'volume': '30.2M',
        'price': '\$412.00',
        'change': '-0.75%',
        'isPositive': false,
      },
    );

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Most Traded ETFs', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          ...etfs.map((etf) => ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(etf['symbol']),
                subtitle: Text('Volume: ${etf['volume']}'),
                trailing: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(etf['price']),
                    Text(
                      etf['change'],
                      style: TextStyle(color: etf['isPositive'] ? Colors.green : Colors.red),
                    ),
                  ],
                ),
              )),
        ],
      ),
    );
  }
}
