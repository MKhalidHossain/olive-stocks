import 'package:flutter/material.dart';
import 'package:rafimssarwa/Screens/analyst_profile/data/analyst_data.dart';
import 'package:rafimssarwa/common_widgets/custom_circular_percent_widget.dart';


class StockRatingDistribution extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final data = AnalystData.ratingDistribution;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Stock Rating Distribution",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 8),

          CustomCircularPercentWidget(
            maxValue: 3000,
            currentValue: 1460,
          ),
          Text("${data[0]} Rating",
              style: TextStyle(fontSize: 14, color: Colors.black87)),
          const SizedBox(height: 12),
          Row(
            children: [
              _buildRatingDot(color: Colors.green),
              const SizedBox(width: 8),
              Text("Buy - ${data[1]}", style: TextStyle(fontSize: 14)),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              _buildRatingDot(color: Colors.orange),
              const SizedBox(width: 8),
              Text("Hold - ${data[2]}", style: TextStyle(fontSize: 14)),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              _buildRatingDot(color: Colors.red),
              const SizedBox(width: 8),
              Text("Sell - ${data[3]}", style: TextStyle(fontSize: 14)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildRatingDot({required Color color}) {
    return Container(
      width: 12,
      height: 12,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }
}
