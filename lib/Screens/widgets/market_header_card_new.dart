import 'package:flutter/material.dart';

import '../../../../models/market_item.dart';

class MarketHeaderCardNew extends StatelessWidget {
  const MarketHeaderCardNew({super.key});

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    final List<MarketItem> data = [
      MarketItem(
        title: 'S&P',
        price: '8,222.30',
        change: '+1.52 (+0.86%)',
        isPositive: true,
      ),
      MarketItem(
        title: 'B&Q',
        price: '17,890.11',
        change: '-15.67 (-0.09%)',
        isPositive: false,
      ),
      MarketItem(
        title: 'S&P',
        price: '38,150.45',
        change: '+112.34 (+0.29%)',
        isPositive: true,
      ),
      MarketItem(
        title: 'B&Q',
        price: '2,340.78',
        change: '-5.12 (-0.22%)',
        isPositive: false,
      ),
      MarketItem(
        title: 'S&P',
        price: '64,350.99',
        change: '+12.65 (+1.90%)',
        isPositive: true,
      ),
      MarketItem(
        title: 'B&Q',
        price: '2,340.78',
        change: '-5.12 (-0.22%)',
        isPositive: false,
      ),
      MarketItem(
        title: 'S&P',
        price: '64,350.99',
        change: '+12.65 (+1.90%)',
        isPositive: true,
      ),
      MarketItem(
        title: 'B&Q',
        price: '2,340.78',
        change: '-5.12 (-0.22%)',
        isPositive: false,
      ),
    ];

    return SizedBox(
      height: size.height * 0.1, // set height to fit the card content
      // set height to fit the card content
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: data.length,
        padding: const EdgeInsets.symmetric(horizontal: 0),
        itemBuilder: (context, index) {
          final item = data[index];
          return Container(
            width: size.width * 0.50, // set width to fit the card content
            margin: const EdgeInsets.only(right: 0),
            decoration: BoxDecoration(
              boxShadow: [
                BoxShadow(
                  color: Colors.blueGrey.withOpacity(0.1),
                  spreadRadius: 0,
                  blurRadius: 10,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Padding(
              padding: const EdgeInsets.all(0),
              child: Row(
                children: [
                  // Container(
                  //   width: 3,
                  //   height: size.height * 0.7,
                  //   decoration: BoxDecoration(
                  //     color: item.isPositive ? Colors.green : Colors.red,
                  //   ),
                  // ),
                  const SizedBox(width: 10),
                  Row(
                    children: [
                      const SizedBox(width: 10),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            item.title,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 13,
                              color: Colors.blue,
                            ),
                          ),
                          const SizedBox(height: 0),
                          Row(
                            children: [
                              Text(
                                item.price,
                                style: TextStyle(
                                  fontSize: 13,
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(width: 4),
                              // const Icon(Icons.info_outline, size: 12),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text(
                            item.change,
                            style: TextStyle(
                              color:
                                  item.isPositive ? Colors.black : Colors.red,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(width: 10),
                      Container(
                        width: size.width * 0.15,
                        child: Image.asset('assets/new_image/marketGraph.png'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
