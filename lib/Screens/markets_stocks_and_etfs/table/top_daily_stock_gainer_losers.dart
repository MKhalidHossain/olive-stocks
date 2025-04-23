// 

import 'package:flutter/material.dart';
import 'package:rafimssarwa/Screens/markets_stocks_and_etfs/table_model/stock_etf_model.dart';


class TopGainersLosers extends StatefulWidget {
  final List<FinancialInstrument>? stocks;
  final List<FinancialInstrument>? etfs;

  const TopGainersLosers({
    super.key,
    this.stocks,
    this.etfs,
  }) : assert(stocks != null || etfs != null, 'Either stocks or etfs must be provided');

  @override
  State<TopGainersLosers> createState() => _TopGainersLosersState();
}

class _TopGainersLosersState extends State<TopGainersLosers> {
  bool showGainers = true;

  List<FinancialInstrument> get instrumentList =>
      widget.stocks ?? widget.etfs ?? [];

  bool get isStockList => widget.stocks != null;

  List<FinancialInstrument> get displayList => showGainers
      ? instrumentList.where((item) => item.percentageChange >= 0).toList()
      : instrumentList.where((item) => item.percentageChange < 0).toList();

  @override
  Widget build(BuildContext context) {
    final title = isStockList ? 'Top Stock Gainers/Losers' : 'Top ETF Gainers/Losers';

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              ChoiceChip(
                label: const Text('Gainers'),
                selected: showGainers,
                showCheckmark: false,
                onSelected: (_) => setState(() => showGainers = true),
                selectedColor: Colors.green.shade600,
                labelStyle: TextStyle(
                  color: showGainers ? Colors.white : Colors.black,

                ),
              ),
              const SizedBox(width: 8),
              ChoiceChip(
                label: const Text('Losers'),
                selected: !showGainers,
                showCheckmark: false,
                onSelected: (_) => setState(() => showGainers = false),
                selectedColor: Colors.red.shade600,
                labelStyle: TextStyle(
                  color: !showGainers ? Colors.white : Colors.black,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
            color: Colors.grey.shade200,
            child: const Row(
              children: [
                Expanded(
                  flex: 4,
                  child: Text('Company', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                ),
                Expanded(
                  flex: 2,
                  child: Text('Price', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                ),
                Expanded(
                  flex: 3,
                  child: Text(
                    'Price \nChange',
                    textAlign: TextAlign.right,
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ),
          ...displayList.map(_buildRow).toList(),
          const SizedBox(height: 12),
          Center(
            child: Text(
              'See more',
              style: TextStyle(
                color: Colors.green.shade600,
                fontWeight: FontWeight.bold,
                decoration: TextDecoration.underline,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRow(FinancialInstrument instrument) {
    final isPositive = instrument.percentageChange >= 0;
    final percentText = '${isPositive ? '+' : ''}${instrument.percentageChange.toStringAsFixed(2)}%';
    final valueText = '${isPositive ? '+' : '-'}\$${instrument.valueChange.abs().toStringAsFixed(2)}';
    final color = isPositive ? Colors.green : Colors.red;
    final icon = isPositive ? Icons.arrow_drop_up : Icons.arrow_drop_down;

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: Colors.grey, width: 0.2)),
      ),
      child: Row(
        children: [
          Expanded(
            flex: 4,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  instrument.ticker,
                  style: const TextStyle(fontWeight: FontWeight.bold,fontSize: 14),
                ),
                Text(
                  instrument.description,
                  style: const TextStyle(fontSize: 12),
                ),
              ],
            ),
          ),
          Expanded(
            flex: 2,
            child: Text(
              '\$${instrument.currentValue.toStringAsFixed(2)}',
              style: const TextStyle(fontSize: 16),
            ),
          ),
          Expanded(
            flex: 3,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Icon(icon, color: color, size: 30),
                    Text(
                      percentText,
                      style: TextStyle(
                        color: color,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                Text(
                  valueText,
                  style: TextStyle(
                    color: color,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
