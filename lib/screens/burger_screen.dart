import 'package:flutter/material.dart';

class BurgerScreen extends StatefulWidget {
  @override
  State<BurgerScreen> createState() => _BurgerScreenState();
}

class _BurgerScreenState extends State<BurgerScreen> {
  List burgerItems = [
    {"name": "Classic Burger", "price": "\$9", "emoji": "🍔"},

    {"name": "Double Burger", "price": "\$12", "emoji": "🍔"},

    {"name": "Chicken Sandwich", "price": "\$9", "emoji": "🍔"},

    {"name": "French Fries", "price": "\$5", "emoji": "🍟"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xfff6f1ee),

      appBar: AppBar(
        backgroundColor: Colors.orange,

        title: Text("Burger House"),
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              height: 250,
              width: double.infinity,
              color: Colors.orange.shade300,

              child: Center(child: Text("🍔", style: TextStyle(fontSize: 120))),
            ),

            SizedBox(height: 20),

            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),

              child: Column(
                children: List.generate(burgerItems.length, (index) {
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
                              burgerItems[index]["emoji"],
                              style: TextStyle(fontSize: 40),
                            ),

                            SizedBox(width: 15),

                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,

                              children: [
                                Text(
                                  burgerItems[index]["name"],
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),

                                SizedBox(height: 5),

                                Text(
                                  burgerItems[index]["price"],
                                  style: TextStyle(
                                    color: Colors.grey,
                                    fontSize: 18,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),

                        GestureDetector(
                          onTap: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text("Added to cart")),
                            );
                          },

                          child: Container(
                            padding: EdgeInsets.all(10),

                            decoration: BoxDecoration(
                              color: Colors.orange,
                              borderRadius: BorderRadius.circular(10),
                            ),

                            child: Text(
                              "+",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 20,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                }),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
