import 'package:flutter/material.dart';
import 'package:rafimssarwa/Screens/analyst_profile/data/analyst_data.dart';
import 'package:rafimssarwa/common_widgets/default_circular_percent_widget.dart';

class PerformanceSection extends StatelessWidget {
  const PerformanceSection({super.key});

  @override
  Widget build(BuildContext context) {
    final data = AnalystData.performanceInfo;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Alex Mitchell Performance",
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Container(
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey.shade300),
              borderRadius: BorderRadius.circular(10),
              color: Colors.grey.shade100,
            ),
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(child: _buildStatColumn("Success Rate", data[0], subtitle: data[2])),
                const SizedBox(width: 12),
                Container(
                  height: 100,
                  width: 1,
                  color: Colors.grey.shade400,
                ),
                const SizedBox(width: 12),
                Expanded(child: _buildStatColumn("Average Return", data[1], subtitle: "Average Return per rating")),
              ],
            ),
          ),
          const SizedBox(height: 8),
          RichText(
            text: const TextSpan(
              style: TextStyle(color: Colors.black, fontSize: 14),
              children: [
                TextSpan(text: 'Each rating measured over '),
                TextSpan(text: '1 Year ', style: TextStyle(fontWeight: FontWeight.bold)),
                TextSpan(text: 'period and compared to '),
                TextSpan(text: 'No Benchmark', style: TextStyle(fontWeight: FontWeight.bold)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatColumn(String title, String value, {String? subtitle}) {
    final isSuccessRate = title == "Success Rate";

    return Column(

      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(title, style: const TextStyle(fontSize: 14)),
        const SizedBox(height: 20),
        isSuccessRate
            ? DefaultCircularPercentWidget(
                percent : double.tryParse(value.replaceAll('%', '')) ?? 0,
                selectedSortTab: 0,
              )
            : Text(
                value,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.green,
                ),
              ),
        
              
        if (subtitle != null) ...[
          const SizedBox(height: 20),
          Text(
            subtitle,
            style: TextStyle(fontSize: 12, color: Colors.grey.shade700),
            textAlign: TextAlign.center,
          ),
        ],
      ],
    );
  }
}
