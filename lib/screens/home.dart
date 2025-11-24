import 'package:flutter/material.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  double totalprice = 0;
  @override
  Widget build(BuildContext context) {
    List<Map<String, dynamic>> burgers = [
      {
        "name": "Classic Burger",
        "price": 30,
        "image": "assets/images/classic1.jpg",
        "ingredients": "groundbeef\n salt\n cheese\n buns\n lettuce\n pepper",
      },
      {
        "name": "Bacon Burger",
        "price": 45,
        "image": "assets/images/bacon.jpg",
        "ingredients":
            "groundbeef\n buns\n  bacon\n salt\n, cheese\n lettuce\n tomato\n pepper",
      },

      {
        "name": "Double Patty Burger",
        "price": 50,
        "image": "assets/images/double.jpg",
        "ingredients":
            " two groundbeef\n buns\n   salt\n cheese\n lettuce\n tomato\n pepper",
      },
      {
        "name": "Chicken Burger",
        "price": 45,
        "image": "assets/images/chicken.jpg",
        "ingredients": " chiken\n buns\n   salt\n cheese\n  lettuce\n pepper",
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text("Burger Shop"),
        centerTitle: true,
        backgroundColor: Colors.redAccent,
      ),

      // Parang maging scrollable list
      body: ListView.builder(
        itemCount: burgers.length,
        itemBuilder: (context, index) {
          final burger = burgers[index];

          return Card(
            margin: EdgeInsets.all(12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            elevation: 4,
            child: ListTile(
              onTap: () {
                showDialog(
                  context: context,
                  builder: (_) {
                    return AlertDialog(
                      title: Text(burger["name"]),
                      content: Text(burger["ingredients"]),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: Text("Close"),
                        ),
                      ],
                    );
                  },
                );
              },
              leading: Image.asset(
                burger["image"],
                width: 60,
                fit: BoxFit.cover,
              ),
              title: Text(burger["name"]),
              subtitle: Text("₱${burger["price"].toStringAsFixed(2)}"),
              trailing: ElevatedButton(
                onPressed: () {

                  setState(() {
                    totalprice += burger["price"];
                  });
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("${burger["name"]} addded to cart. Total: ₱${totalprice.toStringAsFixed(2)}"),
                    duration: Duration(seconds: 1),)
                  );
                },
                child: Text("Order"),
              ),
            ),
          );
        },
      ),

        // Bottom bar showing total price
      bottomNavigationBar: Container(
        padding: EdgeInsets.all(16),
        color: Colors.redAccent,
        child: Text("Total: ₱${totalprice.toStringAsFixed(2)}",
        style: TextStyle(
          color: Colors.white,
          fontSize: 18,
          fontWeight: FontWeight.bold
        ),
        textAlign: TextAlign.center,),
        
      ),
    );
  }
}
