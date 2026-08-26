import 'package:flutter/material.dart';
import 'package:iti/Widgets/categories_items.dart';
import 'package:iti/Widgets/deals_items.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});
  List<String> CategoryName = ["Fruits", "Vegetables", "Meat", "Fish"];
  List<String> CategoryImage = [
    "assets/images/enab.png",
    "assets/images/vegetables.png",
    "assets/images/meat.png",
    "assets/images/fish.png",
  ];
  List<int> CategoryColor = [0xffEDD0FF, 0xffFFD9BA, 0xffFACCCC, 0xffFACCCC];

  List<String> DealsName = ["Red Apple", "Orginal Banana", "Avocado Bowl", "Salmon"];
  List<String> DealsImage = [
    "assets/images/Red Apple.png",
    "assets/images/Orginal Banana.png",
    "assets/images/Avocado Bowl.png",
    "assets/images/Salmon.png",
  ];
  List<String> Dealsprice = [r"$4,99 kg",r'$5,99 kg', r"$24 Kg", r"$50 kg"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            SizedBox(height: 55),
            Image.asset(
              "assets/images/home.png",
              width: double.infinity,
              fit: BoxFit.contain,
            ),
            SizedBox(height: 22),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Categories",
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 22,
                    color: Color(0xff6D3805),
                  ),
                ),
                Text(
                  "See All",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w400,
                    color: Color(0xffFF5E00),
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),
            SizedBox(
              height: 190,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: CategoryColor.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: CategoriesItems(
                      CategoryName: CategoryName[index],
                      CategoryImage: CategoryImage[index],
                      CategoryColor: CategoryColor[index],
                    ),
                  );
                },
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Popular deals",
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 22,
                    color: Color(0xff6D3805),
                  ),
                ),
                Text(
                  "See All",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w400,
                    color: Color(0xffFF5E00),
                  ),
                ),
              ],
            ),
            SizedBox(height: 25,),
            SizedBox(
              height: 200,
              child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: DealsName.length,
                  itemBuilder:(context, index) {
                    return DealsItems(
                        DealsImage: DealsImage[index]
                        , DealsName: DealsName[index],
                        DealsPrice: Dealsprice[index]
                    );
                  },
              ),
            )

          ],
        ),
      ),
    );
  }
}
