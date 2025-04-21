import 'package:flutter/material.dart';

class EtfTopGainersLosers extends StatelessWidget {
  const EtfTopGainersLosers({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> etfs = List.generate(
      6,
      (index) => {
        'symbol': 'SPY',
        'price': '\$514.55',
        'change': '+1.25%',
        'isPositive': true,
      },
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Top Daily ETF Gainers/Losers', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        Row(
          children: ['Top Gainers', 'Top Losers'].map((label) {
            return Padding(
              padding: const EdgeInsets.only(right: 8.0),
              child: ChoiceChip(
                label: Text(label),
                selected: label == 'Top Gainers',
                onSelected: (_) {},
              ),
            );
          }).toList(),
        ),
        const SizedBox(height: 8),
        ...etfs.map((etf) => ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(etf['symbol']),
              subtitle: const Text("ETF"),
              trailing: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisAlignment: MainAxisAlignment.center,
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
    );
  }
}
