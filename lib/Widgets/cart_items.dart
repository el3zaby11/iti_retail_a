import 'package:flutter/material.dart';

import 'counter.dart';

class CartItems extends StatelessWidget {
  CartItems({
    super.key,
    required this.CartName,
    required this.CartImage,
    required this.CartPrice,
  });

  final String CartName;
  final String CartImage;
  final String CartPrice;

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: UniqueKey(),
      direction: DismissDirection.endToStart,
      background: Container(
        alignment:Alignment.centerRight,
        color: Colors.red,
        child: Icon(Icons.delete,color:Colors.white),
      ),
      child: Column(
        children: [
          Container(
            margin: EdgeInsets.symmetric(vertical: 10),
            padding: EdgeInsetsGeometry.all(2),
            child: Row(
              children: [
                Expanded(child: Image.asset(CartImage, width: 60, height: 60)),
                Expanded(
                  flex: 3,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        CartName,
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: Color(0xff6D3805),
                        ),
                      ),
                      Row(
                        children: [
                          Counter(),
                        ],
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 44),
                  child: Text(
                    CartPrice,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: Color(0xff983d08),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Divider(),
        ],
      ),
    );
  }
}
