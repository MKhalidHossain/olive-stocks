import 'package:flutter/material.dart';
import '../Screens/markets_stocks_and_etfs/stocks/models/stock_model.dart';

class CustomStockCard extends StatelessWidget {
  final String title;
  final List<Stock> stocks;

  const CustomStockCard({super.key, required this.title, required this.stocks});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.all(8),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Table(
              columnWidths: const {
                0: FlexColumnWidth(3),
                1: FlexColumnWidth(2),
                2: FlexColumnWidth(2),
              },
              children: [
                const TableRow(children: [
                  Text('Company', style: TextStyle(fontWeight: FontWeight.bold)),
                  Text('Value 1', style: TextStyle(fontWeight: FontWeight.bold)),
                  Text('Value 2', style: TextStyle(fontWeight: FontWeight.bold)),
                ]),
                ...stocks.map((stock) => TableRow(children: [
                  Text(stock.company),
                  Text(stock.value1),
                  Text(
                    stock.value2,
                    style: TextStyle(
                      color: stock.isPositive ? Colors.green : Colors.red,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ])),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
