import 'package:flutter/material.dart';

class PaymentMethodIcons extends StatelessWidget {
  const PaymentMethodIcons({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: const [
            Image(image: AssetImage('assets/images/cards/visaCard.png'), height: 50 ,width: 100,),
            Image(image: AssetImage('assets/images/cards/paypalCard.png'), height: 50, width: 100,),
            Image(image: AssetImage('assets/images/cards/Xcard.png'), height: 50, width: 100,),
          ],
        ),
        const SizedBox(height: 24),
        const Text(
          'Total: \$359.00',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 24),
        DropdownButtonFormField<String>(
          decoration: const InputDecoration(
            border: OutlineInputBorder(),
            prefixIcon: Icon(Icons.flag),
          ),
          value: 'United States',
          items: const [
            DropdownMenuItem(value: 'United States', child: Text('United States')),
            DropdownMenuItem(value: 'Canada', child: Text('Canada')),
          ],
          onChanged: (value) {},
        ),
        const SizedBox(height: 16),
        TextField(
          decoration: const InputDecoration(
            labelText: 'Email',
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 16),
        Wrap(
          spacing: 16,
          runSpacing: 16,
          alignment: WrapAlignment.center,
          children: const [
            PaymentIcon('assets/images/paymentMethod/google_pay.png'),
            PaymentIcon('assets/images/paymentMethod/mastercard_logo.png'),
            PaymentIcon('assets/images/paymentMethod/paypal_logo.png'),
            PaymentIcon('assets/images/paymentMethod/visa_logo.png'),
            PaymentIcon('assets/images/paymentMethod/amex_logo.png'),
          ],
        ),
      ],
    );
  }
}

class PaymentIcon extends StatelessWidget {
  final String assetPath;
  const PaymentIcon(this.assetPath, {super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 80,
      height: 50,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Image.asset(assetPath, fit: BoxFit.contain),
    );
  }
}