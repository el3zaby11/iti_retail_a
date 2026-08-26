import 'package:flutter/material.dart';

class OrderItems extends StatelessWidget {
   OrderItems({super.key, required this.price, required this.OrderNumber, required this.OrderStatus, required this.OrderDate});

  final String price;
  final String OrderNumber;
   final String OrderStatus;
   final String OrderDate;
  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading:CircleAvatar(
        backgroundColor: Color(0xffFF5E00),
        child: Icon(Icons.shopping_basket,color: Colors.white,),
      ) ,
      title: Text("Order$OrderNumber",style: TextStyle(
        color: Color(0xff804F1E),
            fontSize: 18,
        fontWeight: FontWeight(700),
      ),),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(OrderStatus,style: TextStyle(
            fontWeight: FontWeight(400),
            fontSize: 14,
            color: OrderStatus == "Delivered"
                ? Colors.green
                : Colors.red,),
            ),

          Text(OrderDate,style: TextStyle(
            color: Color(0xff804F1E),
            fontWeight: FontWeight(400),
            fontSize: 14,
          ),),
        ],
      ),
      trailing:Text(price,style: TextStyle(
        color: Color(0xffF37A20),
        fontWeight: FontWeight(700),
        fontSize: 20,
      ),) ,
    );
  }
}
