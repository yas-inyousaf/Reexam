import 'package:flutter/material.dart';

class OrdersScreen extends StatelessWidget {
  List orders = [
    {
      "name": "Pizza Combo",
      "price": "\$18",
      "emoji": "🍕",
      "status": "Delivered",
    },

    {
      "name": "Burger Meal",
      "price": "\$14",
      "emoji": "🍔",
      "status": "On The Way",
    },

    {
      "name": "Noodles Box",
      "price": "\$11",
      "emoji": "🍜",
      "status": "Preparing",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xfff6f1ee),

      appBar: AppBar(backgroundColor: Colors.orange, title: Text("My Orders")),

      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(20),

          child: Column(
            children: List.generate(orders.length, (index) {
              return Container(
                margin: EdgeInsets.only(bottom: 20),

                padding: EdgeInsets.all(15),

                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),

                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,

                  children: [
                    Row(
                      children: [
                        Text(
                          orders[index]["emoji"],
                          style: TextStyle(fontSize: 40),
                        ),

                        SizedBox(width: 15),

                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,

                          children: [
                            Text(
                              orders[index]["name"],
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            SizedBox(height: 5),

                            Text(
                              orders[index]["price"],
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: 18,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),

                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),

                      decoration: BoxDecoration(
                        color: Colors.orange.shade100,
                        borderRadius: BorderRadius.circular(12),
                      ),

                      child: Text(
                        orders[index]["status"],
                        style: TextStyle(fontSize: 14),
                      ),
                    ),
                  ],
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}
