import 'package:flutter/material.dart';
import 'package:rafimssarwa/Screens/explore_plan_screen/widget/plan_card.dart';

class ExplorePlanScreen extends StatelessWidget {
  const ExplorePlanScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: Text(
          'Explore Plan',
          style: TextStyle(color: Colors.black),
        ),
        centerTitle: false,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Gaining knowledge is the most\nrewarding investment",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold,color: Colors.black),
            ),
            SizedBox(height: 8),
            Text(
              "Real-time data & AI-powered insights for smarter investing",
              style: TextStyle(fontSize: 14, color: Colors.black54),
            ),
            SizedBox(height: 20),
            PlanCard(
              title: "Premium Plan",
              price: "\$99",
              features: [
                "Premium Stock Analysis",
                "New Investment Ideas",
                "Smart Portfolio Research",
                "Premium Research Tools",
                "Daily Expert Insights",
                "Premium Expert Access",
                "Follow 30 Stocks",
                "PDF Export",
                "Priority Support",
              ],
              guarantee: "30 day money-back guarantee on yearly plan",
            ),
            SizedBox(height: 20),
            PlanCard(
              title: "Ultimate Plan",
              price: "\$199",
              features: [
                "Premium Stock Analysis",
                "New Investment Ideas",
                "Smart Portfolio Research",
                "Premium Research Tools",
                "Daily Expert Insights",
                "Premium Expert Access",
                "Follow 30 Stocks",
                "PDF Export",
                "Priority Support",
              ],
              guarantee: "30 day money-back guarantee",
            ),
          ],
        ),
      ),
    );
  }
}