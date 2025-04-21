import 'package:flutter/material.dart';

class TopGainersLosers extends StatefulWidget {
  const TopGainersLosers({super.key});

  @override
  State<TopGainersLosers> createState() => _TopGainersLosersState();
}

class _TopGainersLosersState extends State<TopGainersLosers> {
  bool showGainers = true;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Top Daily Stock Gainers/Losers', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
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
              label:  Text('Top Losers'),
              selected: !showGainers,
              showCheckmark: false,
              onSelected: (_) => setState(() => showGainers = false),
              selectedColor: Colors.red.shade600,
              labelStyle: TextStyle(color: !showGainers ? Colors.white : Colors.black),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            ),
          ],
        ),
        const SizedBox(height: 8),
        ...List.generate(
          5,
          (index) => ListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('BRZE'),
            subtitle: const Text('Braze, Inc.'),
            trailing: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  showGainers ? '+11.58%' : '-11.58%',
                  style: TextStyle(color: showGainers ? Colors.green : Colors.red),
                ),
                Text(showGainers ? '+\$4.25' : '-\$4.25',
                style: TextStyle(color: showGainers ? Colors.green : Colors.red)
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
