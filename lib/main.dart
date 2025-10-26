import 'package:flutter/material.dart';

void main() {
  runApp(TotersLiteApp());
}

class TotersLiteApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Toters Lite',
      debugShowCheckedModeBanner: false,
      home: DeliveryPage(),
    );
  }
}

class DeliveryPage extends StatefulWidget {
  @override
  State<DeliveryPage> createState() => _DeliveryPageState();
}

class _DeliveryPageState extends State<DeliveryPage> {
  // الأكلات والأسعار
  final Map<String, double> menu = {
    'Burger 🍔': 5.0,
    'Pizza 🍕': 7.0,
    'Shawarma 🌯': 4.0,
    'Sushi 🍣': 10.0,
  };

  Map<String, int> quantities = {
    'Burger 🍔': 0,
    'Pizza 🍕': 0,
    'Shawarma 🌯': 0,
    'Sushi 🍣': 0,
  };

  String deliveryType = 'Normal';
  double totalPrice = 0;

  void calculateTotal() {
    double sum = 0;
    quantities.forEach((key, value) {
      sum += menu[key]! * value;
    });
    if (deliveryType == 'Express') sum *= 1.2; // زيادة 20% للتوصيل السريع
    setState(() {
      totalPrice = sum;
    });
  }

  void resetOrder() {
    quantities.updateAll((key, value) => 0);
    deliveryType = 'Normal';
    totalPrice = 0;
    setState(() {});
  }

  void sendOrder() {
    if (totalPrice == 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Please select at least one item!')),
      );
      return;
    }
    // حساب وقت التوصيل تقريبا
    int eta = deliveryType == 'Normal' ? 30 : 15;
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text('Order Sent! ✅'),
        content: Text(
          'Your order totaling \$${totalPrice.toStringAsFixed(2)} has been sent.\n'
              'Estimated delivery time: $eta minutes.',
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              resetOrder();
            },
            child: Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Toters Lite Delivery'),
        backgroundColor: Colors.green,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Expanded(
              child: ListView(
                children: menu.keys.map((item) {
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(item, style: TextStyle(fontSize: 18)),
                      Row(
                        children: [
                          IconButton(
                            icon: Icon(Icons.remove),
                            onPressed: () {
                              if (quantities[item]! > 0) {
                                quantities[item] = quantities[item]! - 1;
                                calculateTotal();
                              }
                            },
                          ),
                          Text(quantities[item].toString(), style: TextStyle(fontSize: 18)),
                          IconButton(
                            icon: Icon(Icons.add),
                            onPressed: () {
                              quantities[item] = quantities[item]! + 1;
                              calculateTotal();
                            },
                          ),
                        ],
                      ),
                    ],
                  );
                }).toList(),
              ),
            ),
            SizedBox(height: 10),
            Row(
              children: [
                Text('Delivery: ', style: TextStyle(fontSize: 16)),
                Radio<String>(
                  value: 'Normal',
                  groupValue: deliveryType,
                  onChanged: (value) {
                    setState(() {
                      deliveryType = value!;
                      calculateTotal();
                    });
                  },
                ),
                Text('Normal'),
                Radio<String>(
                  value: 'Express',
                  groupValue: deliveryType,
                  onChanged: (value) {
                    setState(() {
                      deliveryType = value!;
                      calculateTotal();
                    });
                  },
                ),
                Text('Express (+20%)'),
              ],
            ),
            SizedBox(height: 10),
            Text('Total Price: \$${totalPrice.toStringAsFixed(2)}', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: sendOrder,
                  child: Text('Send Order'),
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.green, padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15)),
                ),
                ElevatedButton(
                  onPressed: resetOrder,
                  child: Text('Reset'),
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.red, padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15)),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
