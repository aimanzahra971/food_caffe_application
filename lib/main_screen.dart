import 'package:flutter/material.dart';
import 'package:food_caffe/product_detail.dart';
//import 'package:food_caffe/product_detail.dart';

class MainScreenWidget extends StatefulWidget {
  const MainScreenWidget({super.key});

  @override
  State<MainScreenWidget> createState() {
    return _MainScreenWidget();
  }
}

class _MainScreenWidget extends State<MainScreenWidget> {
  int selectedCategoryIndex = 0;
  List<String> categories = [
    "Burger",
    "Pizza",
    "Deserts",
    "Tea",
    "Coffee",
    "Drinks",
  ];
  Map<String, List<List<dynamic>>> menuByCategory = {
    "Burger": [
      [
        1,
        "Zinger Burger",
        "zinger_burger.jpeg",
        5.56,
        4.6,
        "Crispy, spicy fried chicken fillet served with lettuce and mayonnaise",
      ],
      [
        2,
        "Cheese Burger",
        "cheese_burger.jpeg",
        5.01,
        4.4,
        "Juicy grilled beef or chicken patty topped with melted cheese",
      ],
      [
        3,
        "Chicken Burger",
        "chicken_burger.jpeg",
        5.49,
        4.5,
        "Crispy, spicy grilled chicken fillet served with lettuce and mayonnaise",
      ],
      [
        4,
        "Beef Burger",
        "beef_burger.jpeg",
        4.99,
        4.6,
        "Soft, spicy grilled beef fillet served with lettuce and mayonnaise",
      ],
      [
        5,
        "Classic Burger",
        "classic_burger.jpeg",
        5.67,
        4.5,
        "Perfectly grilled patty layered with fresh lettuce",
      ],
    ],
    "Pizza": [
      [
        1,
        "BBQ Pizza",
        "bbq_pizza.jpeg",
        6.87,
        4.4,
        "Smoky barbecue with tender grilled chicken & melted cheese",
      ],
      [
        2,
        "Tikka Boti Pizza",
        "tikka_botti_pizza.jpeg",
        6.54,
        4.8,
        "Spicy tikka chicken cubes topped with fresh mozzarella cheese",
      ],
      [
        3,
        "Malai Boti Pizza",
        "malai_botti_pizza.jpeg",
        6.77,
        4.7,
        "Creamy malai chicken with soft cheese and aromatic spices",
      ],
      [
        4,
        "Zinger Pizza",
        "zinger_pizza.jpeg",
        6.89,
        4.8,
        "Crispy zinger chicken strips layered over tangy tomato sauce",
      ],
      [
        5,
        "Cheese Pizza",
        "cheese_pizza.jpeg",
        6.69,
        4.8,
        "Classic pizza loaded with gooey melted cheese and herbs",
      ],
    ],
    "Deserts": [
      [
        1,
        "Blueberry Ice Cream",
        "blueberry_icecream.jpeg",
        4.78,
        4.9,
        "Creamy ice cream swirled with fresh blueberry puree",
      ],
      [
        2,
        "Butterscotch Ice Cream",
        "butterscotch_icecream.jpeg",
        4.38,
        4.8,
        "Rich flavor with crunchy caramel bits inside",
      ],
      [
        3,
        "Vanilla Ice Cream",
        "vanilla_icecream.jpeg",
        4.98,
        4.7,
        "Smooth vanilla ice cream with natural vanilla bean taste",
      ],
      [
        4,
        "Strawberry Ice Cream",
        "strawberry_icecream.jpeg",
        4.69,
        4.8,
        "Sweet strawberry ice cream blended with real fruit pieces",
      ],
      [
        5,
        "Chocolate Ice Cream",
        "chocholate_icecream.jpeg",
        4.88,
        4.9,
        "Decadent chocolate ice cream with intense cocoa flavor",
      ],
    ],
    "Tea": [
      [
        1,
        "Pink Tea",
        "pink_tea.jpeg",
        2.9,
        4.7,
        "Traditional pink tea with a hint of salt and cream",
      ],
      [
        2,
        "Black Tea",
        "black_tea.jpeg",
        2.9,
        4.8,
        "Strong black tea served hot with aromatic spices",
      ],
      [
        3,
        "Milk Tea",
        "milk_tea.jpeg",
        3.2,
        4.9,
        "Creamy milk tea with balanced sweetness and warm flavor",
      ],
      [
        4,
        "Green Tea",
        "green_tea.jpeg",
        2.9,
        4.7,
        "Refreshing green tea with delicate herbal taste and aroma",
      ],
      [
        5,
        "Lemon Tea",
        "lemon_tea.jpeg",
        3.1,
        4.8,
        "Tangy lemon-infused tea with light sweetness and refreshing flavor",
      ],
    ],
    "Coffee": [
      [
        1,
        "Espresso Coffee",
        "espresso_coffe.jpeg",
        3.5,
        4.7,
        "Strong and bold espresso with intense aromatic coffee flavor",
      ],
      [
        2,
        "Vanilla Cream Coffee",
        "vanilla_cream_coffe.jpeg",
        3.7,
        4.9,
        "Smooth coffee infused with sweet vanilla creaminess",
      ],
      [
        3,
        "Cappuccino Coffee",
        "capaccino_coffee.jpeg",
        3.4,
        4.7,
        "Frothy cappuccino with perfect balance of milk and espresso",
      ],
      [
        4,
        "Latte Coffee",
        "latte_coffe.jpeg",
        3.5,
        4.8,
        "Creamy latte coffee with steamed milk and subtle espresso taste",
      ],
      [
        5,
        "Salted Caramel Coffee",
        "salted_caramel_coffe.jpeg",
        3.4,
        4.7,
        "Sweet caramel coffee with a hint of saltiness",
      ],
    ],
    "Drinks": [
      [
        1,
        "Cherry Lemonade Drink",
        "cherry_drink.jpeg",
        4.1,
        4.9,
        "Fresh citrus zing and ice",
      ],
      [
        2,
        "Watermelon Lemonade Drink",
        "watermelon_drink.jpeg",
        4.0,
        4.7,
        "Chilled to perfection",
      ],
      [
        3,
        "Lemonade Drink",
        "lemonade_drink.jpeg",
        3.7,
        4.9,
        "Classic lemonade with tangy citrus and subtle sweetness",
      ],
      [
        4,
        "Pfirsich Sirup Drink",
        "pfirsich_sirup_drinks.jpeg",
        3.8,
        4.8,
        "Peach-flavored syrup mixed with soda for fruity refreshment",
      ],
      [
        5,
        "Peach Aperritivo Spritz Drink",
        "peach_aperitivo_spritz.jpeg",
        3.9,
        4.9,
        "Fizzy, light, citrusy notes",
      ],
    ],
  };

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        centerTitle: false,
        title: Text(
          "Food Caffe",
          style: TextStyle(
            color: Colors.orange,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        leading: IconButton(
          icon: Icon(Icons.menu, color: Colors.white),
          onPressed: () { },
        ),
        actions: [IconButton(
          icon: Icon(Icons.person_2_outlined, color: Colors.orange),
          onPressed: () { },
        ),
        ],
      ),
      backgroundColor: Colors.black,

      //for whole screen column
      body: Padding(
        padding: const EdgeInsets.all(18.0),
        child: Column(
          //to start all the contant of column to begin from start
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            //1st child to add a text
            Container(
              width: 300,
              margin: EdgeInsets.only(top: 40, bottom: 30),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Welcome to Food Caffe",
                    style: TextStyle(color: Colors.white, fontSize: 30),
                  ),
                  const Text(
                    "All Kinds Of Food Available",
                    style: TextStyle(color: Colors.white, fontSize: 24),
                  ),
                ],
              ),
            ),

            //search bar
            Container(
              width: double.infinity, // cover all the available width
              height: 50,
              decoration: BoxDecoration(
                color: Colors.grey.withOpacity(0.5),
                borderRadius: BorderRadius.circular(15),
              ),
              child: TextField(
                keyboardType: TextInputType.text,
                decoration: InputDecoration(
                  border: InputBorder.none,
                  hintText: "Search...",
                  hintStyle: TextStyle(color: Colors.white54, fontSize: 20),
                  prefixIcon: Icon(Icons.search),
                  prefixIconColor: Colors.white54,
                ),
              ),
            ),

            //list of categories conatiner
            Container(
              height: 50,
              margin: EdgeInsets.only(top: 10, bottom: 10),
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: categories.length,
                itemBuilder: (context, index) {
                  bool isSelected = index == selectedCategoryIndex;
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedCategoryIndex =
                            index; // update selected category
                      });
                    },
                    child: Container(
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          categories[index],
                          style: TextStyle(
                            color: isSelected ? Colors.orange : Colors.white,
                            fontSize: 20,
                            fontWeight: isSelected
                                ? FontWeight.bold
                                : FontWeight.normal,
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),

            //cardlist
            SizedBox(
              height: 290,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: 5,
                itemBuilder: (context, index) {
                  String selectedCategory = categories[selectedCategoryIndex];
                  List<List<dynamic>> selectedMenu =
                      menuByCategory[selectedCategory]!;
                  var item = selectedMenu[index];
                  int p_id = item[0];
                  String name = item[1];
                  String image = item[2];
                  double price = item[3];
                  double rating = item[4];
                  String descript = item[5];
                  return Container(
                    width: 170,
                    margin: EdgeInsets.only(right: 15),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      color: Colors.white12,
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Stack(
                            children: [
                              Container(
                                width: double.infinity,
                                height: 120,
                                margin: EdgeInsets.only(bottom: 10),
                                decoration: BoxDecoration(
                                  color: Colors.orange.withOpacity(0.5),
                                  borderRadius: BorderRadius.circular(15),
                                ),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(15),
                                  child: GestureDetector(
                                    child: Image.asset(
                                      "assets/images/$image",
                                      fit: BoxFit.cover,
                                    ),
                                    onTap: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) => productDetailWidget(
                                            name: name,
                                            image: image,
                                            rating: rating,
                                            description: descript,
                                            category: selectedCategory,
                                            price: price,
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              ),
                              Align(
                                alignment: Alignment.topRight,
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: Colors.black.withOpacity(0.2),
                                    borderRadius: BorderRadius.only(
                                      topRight: Radius.circular(15),
                                      bottomLeft: Radius.circular(15),
                                    ),
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Icon(Icons.star, color: Colors.orange),
                                        Text(
                                          "$rating",
                                          style: TextStyle(
                                            letterSpacing: 3,
                                            color: Colors.white,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text
                                  (
                                  name,
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 17,
                                  ),
                                ),
                                Text(
                                  descript,
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 15,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(top: 7.0),
                            child: Row(
                              children: [
                                Text(
                                  "\$ $price",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 17,
                                  ),
                                ),
                                Spacer(),
                                Container(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(15),
                                    color: Colors.orange.shade400,
                                  ),
                                  child: IconButton(
                                    onPressed: () {},
                                    icon: Icon(Icons.add),
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
