import 'package:flutter/material.dart';
import 'package:iti/Widgets/cart_items.dart';

class CartScreen extends StatelessWidget {
  CartScreen({super.key});

  List<String> CartName = ["Red Apple", "Orginal Banana", "Avocado Bowl", "Salmon"];
  List<String> CartImage = [
    "assets/images/Red Apple.png",
    "assets/images/Orginal Banana.png",
    "assets/images/Avocado Bowl.png",
    "assets/images/Salmon.png",
  ];
  List<String> Cartprice = [r"$4,99 kg",r'$5,99 kg', r"$24 Kg", r"$50 kg"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          centerTitle: true,
          leading: SizedBox(),
          title: Text("Cart",style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w700,
            color: Color(0xffFF5E00),
          ),
          ),
    ),

      body:Column(
        children: [
      Expanded(
        child: ListView.builder(
            scrollDirection: Axis.vertical,
            itemCount: CartName.length,
            itemBuilder: (context, index) {
              return CartItems(
                  CartName: CartName[index],
                  CartImage: CartImage[index],
                  CartPrice: Cartprice[index],
              );
            },
        ),
      ),
        Padding(
          padding: const EdgeInsets.only( left: 20,
            right: 20,
            bottom: 25,
            top: 5,),
          child: SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton(
                onPressed: () {},
              style: ElevatedButton.styleFrom(
                  backgroundColor:Colors.deepOrange,
                  fixedSize: Size.fromHeight(50)
              ),
              child:Text("CheckOut",
                style:TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ),
    ],
      ),
    );
  }
}
