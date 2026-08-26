import 'package:flutter/material.dart';
import 'package:iti/Widgets/categories_items.dart';

class CategoriesScreen extends StatelessWidget {
   CategoriesScreen({super.key});
  List<String> CategoryName = ["Fruits", "Vegetables", "Meat", "Fish","Sea food","Juice","Egg & Milk","Ice cream","Cake","Oil","Hand Wash","Fruits", "Vegetables", "Meat", "Fish","Sea food","Juice","Egg & Milk","Ice cream","Cake","Oil","Hand Wash",];
  List<String> CategoryImage = [
    "assets/images/enab.png",
    "assets/images/vegetables.png",
    "assets/images/meat.png",
    "assets/images/fish.png",
    "assets/images/Sea food.png",
    "assets/images/Juice.png",
    "assets/images/egg&milk.png",
    "assets/images/icecream.png",
    "assets/images/cake.png",
    "assets/images/OIl.png",
    "assets/images/handwash.png",
    "assets/images/enab.png",
    "assets/images/vegetables.png",
    "assets/images/meat.png",
    "assets/images/fish.png",
    "assets/images/Sea food.png",
    "assets/images/Juice.png",
    "assets/images/egg&milk.png",
    "assets/images/icecream.png",
    "assets/images/cake.png",
    "assets/images/OIl.png",
    "assets/images/handwash.png",


  ];
  List<int> CategoryColor = [0xffEDD0FF, 0xffFFD9BA, 0xffFACCCC, 0xffFACCCC,0xffFFE299,0xffD3E5C4,0xffDAF2FC,0xffFFDEF6,0xffFECA97,0xffFFC0C0,0xffD6FAE9,0xffEDD0FF, 0xffFFD9BA, 0xffFACCCC, 0xffFACCCC,0xffFFE299,0xffD3E5C4,0xffDAF2FC,0xffFFDEF6,0xffFECA97,0xffFFC0C0,0xffD6FAE9];


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,

        centerTitle: true,
        leading: SizedBox(),
        title: Text("Categories",style: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.w700,
          color: Color(0xffFF5E00),
        ),
        ),
        bottom: PreferredSize(
            preferredSize:Size.fromHeight(50) ,
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: TextFormField(
                decoration: InputDecoration(
                  hintText: "Search",
                  filled: true,
                  fillColor: Color(0xffF3F3F3),
                  enabledBorder:OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide(color: Colors.white)
                  ) ,
                  focusedBorder:OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide(color: Colors.deepOrange)
                  ) ,
                ),
              ),
            ),
        ),
      ),
      body: GridView.builder(
        itemCount:CategoryColor.length,
          gridDelegate:SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3) ,
          itemBuilder:(context, index) {
             return CategoriesItems(
              CategoryName: CategoryName[index],
              CategoryImage: CategoryImage[index],
              CategoryColor: CategoryColor[index],
            );
          },
    ),

    );
  }
}
