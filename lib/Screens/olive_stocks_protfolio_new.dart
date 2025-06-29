import 'package:flutter/material.dart';
import 'package:percent_indicator/percent_indicator.dart';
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
        actions: [],
      ),
      body: Column(
        children: [
          MarketHeaderCardNew(),
          const SizedBox(height: 10),
          Expanded(
            child: ListView(
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 0),
                  child: Container(
                    margin: const EdgeInsets.only(left: 8, top: 8),
                    padding: const EdgeInsets.symmetric(
                      vertical: 8,
                      horizontal: 16,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade100,
                      borderRadius: BorderRadius.circular(8),
                    ),

                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: DataTable(
                        columnSpacing: 20,
                        columns: [
                          const DataColumn(
                            label: Text(
                              "Company",
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                          ),
                          const DataColumn(
                            label: Text(
                              "Date",
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                          ),
                          const DataColumn(
                            label: Text(
                              "Sector",
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                          ),
                          const DataColumn(
                            label: Text(
                              "Stock Ratting",
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                          ),
                          const DataColumn(
                            label: Text(
                              "Analysis Price Terget",
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                          ),
                          const DataColumn(
                            label: Text(
                              "Ratting(72 Hours)",
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                          ),
                          const DataColumn(
                            label: Text(
                              "Months",
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                          ),
                          const DataColumn(
                            label: Text(
                              "Market Cap",
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                          ),
                          const DataColumn(
                            label: Text(
                              "Action",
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

                              const DataCell(Text('Jun 27, 2025')),
                              const DataCell(Text('Technology')),
                              DataCell(
                                Container(
                                  child: Image.asset(
                                    'assets/new_image/olive_table.png',

                                    height: 25,
                                  ),
                                ),
                              ),
                              const DataCell(Text(r"$178.79 (0.00%)")),
                              const DataCell(
                                Row(
                                  children: [
                                    PortfolioHealthIndicatorTable(index: 7),
                                    const SizedBox(width: 8),
                                    RattingsColumn(
                                      greenText: '25 Buy',
                                      yellowText: '13 Hold',
                                      redText: '1 Sell',
                                    ),
                                    Text(''),
                                  ],
                                ),
                              ),
                              const DataCell(Text('14.83%')),
                              DataCell(Text(r'$ 3,003,295.927')),
                              DataCell(
                                IconButton(
                                  icon: Icon(
                                    Icons.notifications_outlined,
                                    color: Colors.black,
                                  ),
                                  onPressed: () {},
                                ),
                              ),
                            ],
                          );
                        }),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Container(
                  height: 500,
                  width: double.infinity,
                  margin: const EdgeInsets.all(16),
                  padding: const EdgeInsets.all(16),
                  color: Colors.white,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Latest News ",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                    ],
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

class PortfolioHealthIndicatorTable extends StatelessWidget {
  final int index; // Must be between 1 to 10

  const PortfolioHealthIndicatorTable({super.key, required this.index})
    : assert(index >= 1 && index <= 10);

  // Color based on health index
  Color getIndexColor(int i) {
    if (i <= 3) return Colors.redAccent;
    if (i <= 5) return Colors.amber;
    if (i <= 6) return Colors.yellow[700]!;
    if (i == 7) return Colors.green[700]!;
    return Colors.lightGreen;
  }

  // Text label based on index
  String getIndexLabel(int i) {
    if (i <= 3) return "Poor";
    if (i <= 5) return "Fair";
    if (i == 6 || i == 7) return "Balanced";
    return "Healthy";
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        CircularPercentIndicator(
          radius: 15.0,
          lineWidth: 4.0,
          percent: index / 10,
          center: Text(
            "$index",
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
          progressColor: Colors.yellow[700]!,
          backgroundColor: Colors.grey[200]!,
          circularStrokeCap: CircularStrokeCap.round,
        ),
        const SizedBox(height: 8),
      ],
    );
  }
}

class RattingsColumn extends StatelessWidget {
  final String greenText;
  final String yellowText;
  final String redText;

  const RattingsColumn({
    super.key,
    required this.greenText,
    required this.yellowText,
    required this.redText,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              height: 10,
              width: 10,
              decoration: BoxDecoration(
                color: Colors.green,
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 1),
              ),
            ),
            const SizedBox(width: 2),
            Text(
              greenText,
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.w400,
                fontSize: 11,
              ),
            ),
          ],
        ),
        Row(
          children: [
            Container(
              height: 10,
              width: 10,
              decoration: BoxDecoration(
                color: Colors.yellow[700],
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 1),
              ),
            ),
            const SizedBox(width: 2),
            Text(
              yellowText,
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.w400,
                fontSize: 11,
              ),
            ),
          ],
        ),
        Row(
          children: [
            Container(
              height: 10,
              width: 10,
              decoration: BoxDecoration(
                color: Colors.red,
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 1),
              ),
            ),
            const SizedBox(width: 2),
            Text(
              redText,
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.w400,
                fontSize: 11,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
