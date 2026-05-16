import 'package:flutter/material.dart';
import '../widgets/bottom_nav.dart';
import 'pizza_screen.dart';
import 'burger_screen.dart';
import 'noodle_screen.dart';
import 'orders_screen.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xfff6f1ee),

      bottomNavigationBar: BottomNav(0),

      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 50),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("🍔", style: TextStyle(fontSize: 32)),

                SizedBox(width: 10),

                Text(
                  "FoodHub",
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                ),
              ],
            ),

            SizedBox(height: 25),

            Container(
              width: double.infinity,
              padding: EdgeInsets.all(20),
              color: Colors.orange,

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  Text(
                    "Fresh Food Delivery",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 20),

                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 15),

                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15),
                    ),

                    child: TextField(
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        hintText: "Search food",
                        icon: Icon(Icons.search),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 20),

            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),

              child: Row(
                children: [
                  Text(
                    "Special Offers",
                    style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),

            SizedBox(height: 15),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,

              children: [
                Container(
                  height: 100,
                  width: 160,

                  decoration: BoxDecoration(
                    color: Colors.orange,
                    borderRadius: BorderRadius.circular(18),
                  ),

                  child: Padding(
                    padding: EdgeInsets.all(15),

                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "40% OFF",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        SizedBox(height: 10),

                        Text(
                          "Weekend Deal",
                          style: TextStyle(color: Colors.white),
                        ),
                      ],
                    ),
                  ),
                ),

                Container(
                  height: 100,
                  width: 160,

                  decoration: BoxDecoration(
                    color: Colors.green,
                    borderRadius: BorderRadius.circular(18),
                  ),

                  child: Padding(
                    padding: EdgeInsets.all(15),

                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Free Delivery",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        SizedBox(height: 10),

                        Text(
                          "Today Only",
                          style: TextStyle(color: Colors.white),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),

            SizedBox(height: 30),

            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),

              child: Row(
                children: [
                  Text(
                    "Restaurants",
                    style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),

            SizedBox(height: 20),

            foodCard(
              context,
              "🍕",
              "Pizza Palace",
              "Italian Food",
              PizzaScreen(),
            ),

            SizedBox(height: 20),

            foodCard(
              context,
              "🍔",
              "Burger House",
              "Fast Food",
              BurgerScreen(),
            ),

            SizedBox(height: 20),

            foodCard(
              context,
              "🍜",
              "Noodle Garden",
              "Asian Food",
              NoodleScreen(),
            ),

            SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget foodCard(
    BuildContext context,
    String emoji,
    String title,
    String subtitle,
    Widget screen,
  ) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => screen),
        );
      },

      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 20),

        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
        ),

        child: Column(
          children: [
            Container(
              height: 220,
              width: double.infinity,

              decoration: BoxDecoration(
                color: Colors.orange.shade300,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                ),
              ),

              child: Center(child: Text(emoji, style: TextStyle(fontSize: 90))),
            ),

            Padding(
              padding: EdgeInsets.all(15),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  Text(
                    title,
                    style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                  ),

                  SizedBox(height: 8),

                  Text(
                    subtitle,
                    style: TextStyle(color: Colors.grey, fontSize: 18),
                  ),

                  SizedBox(height: 10),

                  Container(
                    padding: EdgeInsets.all(8),
                    color: Colors.grey.shade200,
                    child: Text("30 mins"),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
