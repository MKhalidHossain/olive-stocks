import 'package:flutter/material.dart';
import 'package:rafimssarwa/Screens/markets_stocks_and_etfs/stocks/models/top_daily_stock_data.dart';

class TopGainersLosers extends StatefulWidget {
  const TopGainersLosers({super.key});

  @override
  State<TopGainersLosers> createState() => _TopGainersLosersState();
}

class _TopGainersLosersState extends State<TopGainersLosers> {
  bool showGainers = true;

  final List<EtfData> etfList = [
    EtfData(symbol: 'BRZE', name: 'Invesco FTSE\nRAFI US 1000 E...', price: 40.95, percentChange: 11.58, valueChange: 4.25),
    EtfData(symbol: 'VTI', name: 'Vanguard Total\nStock Market ETF', price: 225.30, percentChange: 1.24, valueChange: 2.76),
    EtfData(symbol: 'ARKK', name: 'ARK Innovation\nETF', price: 42.10, percentChange: 3.75, valueChange: 1.52),
    EtfData(symbol: 'QQQ', name: 'Invesco QQQ\nTrust', price: 365.80, percentChange: 0.98, valueChange: 3.56),
    EtfData(symbol: 'XLF', name: 'Financial Select\nSector SPDR ETF', price: 38.25, percentChange: 2.12, valueChange: 0.79),
    EtfData(symbol: 'XLK', name: 'Technology Select\nSector SPDR ETF', price: 185.60, percentChange: 1.42, valueChange: 2.60),
    EtfData(symbol: 'SPY', name: 'SPDR S&P 500\nETF Trust', price: 430.10, percentChange: 0.85, valueChange: 3.65),
    EtfData(symbol: 'IWM', name: 'iShares Russell\n2000 ETF', price: 192.74, percentChange: 1.11, valueChange: 2.11),
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Top Daily Stock Gainers/Losers',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              ChoiceChip(
                label: const Text('Top Gainers'),
                selected: showGainers,
                showCheckmark: false,
                onSelected: (_) => setState(() => showGainers = true),
                selectedColor: Colors.green.shade600,
                labelStyle: TextStyle(color: showGainers ? Colors.white : Colors.black),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
              ),
              const SizedBox(width: 8),
              ChoiceChip(
                label: const Text('Top Losers'),
                selected: !showGainers,
                showCheckmark: false,
                onSelected: (_) => setState(() => showGainers = false),
                selectedColor: Colors.red.shade600,
                labelStyle: TextStyle(color: !showGainers ? Colors.white : Colors.black),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
            color: Colors.grey.shade200,
            child: Row(
              children: const [
                Expanded(flex: 4, child: Text('company', style: TextStyle(fontWeight: FontWeight.bold))),
                Expanded(flex: 2, child: Text('Price', style: TextStyle(fontWeight: FontWeight.bold))),
                Expanded(flex: 3, child: Text('Price \nChange', textAlign: TextAlign.right, style: TextStyle(fontWeight: FontWeight.bold))),
              ],
            ),
          ),
          ...etfList.map((etf) => _buildRow(etf)).toList(),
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

  Widget _buildRow(EtfData etf) {
    final isGainer = showGainers;
    final percentChange = isGainer ? '+${etf.percentChange.toStringAsFixed(2)}%' : '-${etf.percentChange.toStringAsFixed(2)}%';
    final valueChange = isGainer ? '+\$${etf.valueChange.toStringAsFixed(2)}' : '-\$${etf.valueChange.toStringAsFixed(2)}';
    final color = isGainer ? Colors.green : Colors.red;
    final arrowIcon = isGainer ? Icons.arrow_drop_up : Icons.arrow_drop_down;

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
                Text(etf.symbol, style: const TextStyle(fontWeight: FontWeight.bold)),
                Text(etf.name, style: const TextStyle(fontSize: 12)),
              ],
            ),
          ),
          Expanded(
            flex: 2,
            child: Text('\$${etf.price.toStringAsFixed(2)}', style: const TextStyle(fontSize: 14)),
          ),
          Expanded(
            flex: 3,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Icon(arrowIcon, color: color, size: 20),
                    Text(
                      percentChange,
                      style: TextStyle(color: color, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
                Text(valueChange, style: TextStyle(color: color, fontSize: 12)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
