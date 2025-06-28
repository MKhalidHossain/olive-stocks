import 'package:flutter/material.dart';
import 'package:get/get_connect/http/src/utils/utils.dart';

import 'widgets/market_header_card_new.dart';

class OliveStocksProtfolioNew extends StatefulWidget {
  const OliveStocksProtfolioNew({super.key});

  @override
  State<OliveStocksProtfolioNew> createState() =>
      _OliveStocksProtfolioNewState();
}

class _OliveStocksProtfolioNewState extends State<OliveStocksProtfolioNew> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text("The olive stocks under radar"),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            MarketHeaderCardNew(),
            const SizedBox(height: 10),
            Container(
              color: Colors.grey.shade200,
              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: DataTable(
                  columnSpacing: 20,
                  columns: [
                    const DataColumn(
                      label: Text(
                        "Stock Name",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                    const DataColumn(
                      label: Text(
                        "Economic Moat",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                    const DataColumn(
                      label: Text(
                        "Capital Allocation",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                    const DataColumn(
                      label: Text(
                        "Uncertainty",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                    const DataColumn(
                      label: Text(
                        "Fair Value",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                    const DataColumn(
                      label: Text(
                        "Dividend Yield",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                  rows: List.generate(10, (index) {
                    return DataRow(
                      cells: [
                        DataCell(
                          Row(
                            children: [
                              CircleAvatar(
                                radius: 12,
                                backgroundColor: Colors.black,
                                child: Text(
                                  'A',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              const Text('AAPL'),
                            ],
                          ),
                        ),

                        const DataCell(Text('Strong')),
                        const DataCell(Text('Strong')),
                        const DataCell(Text('Low')),
                        const DataCell(Text('Strong')),
                        const DataCell(Text('N/A')),
                      ],
                    );
                  }),
                ),

                //  Row(
                //   children: const [
                //     Text(
                //       "Stock Name",
                //       style: TextStyle(fontWeight: FontWeight.bold),
                //     ),
                //     const SizedBox(width: 20),
                //     Text(
                //       "Economic Moat",
                //       style: TextStyle(fontWeight: FontWeight.bold),
                //     ),
                //     const SizedBox(width: 20),
                //     Text(
                //       "Capital Allocation",
                //       style: TextStyle(fontWeight: FontWeight.bold),
                //     ),
                //     const SizedBox(width: 20),
                //     Text(
                //       "Uncertainty",
                //       style: TextStyle(fontWeight: FontWeight.bold),
                //     ),
                //     const SizedBox(width: 20),
                //     Text(
                //       "Fair Value",
                //       style: TextStyle(fontWeight: FontWeight.bold),
                //     ),
                //     const SizedBox(width: 20),
                //     Text(
                //       "Dividend Yield",
                //       style: TextStyle(fontWeight: FontWeight.bold),
                //     ),
                //     const SizedBox(width: 20),
                //     Text(
                //       "Notification/Dev",
                //       style: TextStyle(fontWeight: FontWeight.bold),
                //     ),
                //   ],
                // ),
              ),
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }
}
