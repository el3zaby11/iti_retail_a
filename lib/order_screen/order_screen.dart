import 'package:flutter/material.dart';
import 'package:iti/Widgets/order_items.dart';

class OrderScreen extends StatelessWidget {
   OrderScreen({super.key});

  List<String> Orderprice = [r"$499 ",r'$599', r"$24", r"$50"];
   List<String> OrderNumber = [r"#499",r'#599 ', r"#244", r"#500 "];
   List<String> OrderStatus = ["Delivered","Cancelled", "Delivered", "Cancelled"];
   List<String>OrderDate = ["October 26, 2014","October 26, 2014", "October 26, 2014", "October 26, 2014"];

   @override
  Widget build(BuildContext context) {
   return DefaultTabController(
      initialIndex: 0,
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.white,

          leading: SizedBox(),
          title: const Text('Orders',style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w700,
            color: Color(0xffFF5E00),
          ),
          ),
          centerTitle: true,
          bottom: const TabBar(
            indicatorColor:Color(0xffFF5E00),
            labelStyle: TextStyle(
              color: Color(0xffFF5E00),
              fontWeight: FontWeight(400),
              fontSize: 20,
              backgroundColor: Colors.white,

            ),
            unselectedLabelStyle: TextStyle(
                color: Color(0xff6D3805),
                fontWeight: FontWeight(400),
                fontSize: 20,
            ),
            tabs: <Widget>[
              Tab(text: "Ongoing",),
              Tab(text: "History",),
            ],
          ),
        ),
        body:  TabBarView(
          children: <Widget>[
            Center(child: Text("No Items.")),
            ListView.separated(
              itemCount: Orderprice.length,
              separatorBuilder:(context, index) =>
                Divider(),
              itemBuilder: (context, index) {
                return OrderItems(
                    price: Orderprice[index],
                    OrderNumber: OrderNumber[index],
                    OrderStatus: OrderStatus[index],
                    OrderDate: OrderDate[index],
                );
              },
            ),
            Center(child: Text("No Items.")),
          ],
        ),
      ),
    );
  }
}
