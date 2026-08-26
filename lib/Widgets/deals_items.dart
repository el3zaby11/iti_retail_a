import 'package:flutter/material.dart';

class DealsItems extends StatelessWidget {
 DealsItems({super.key, required this.DealsImage, required this.DealsName, required this.DealsPrice});

 final String DealsImage;
 final String  DealsName;
 final String  DealsPrice;


  @override
  Widget build(BuildContext context) {
    return  Container(
      height: 190,
      width: 180,
      margin: EdgeInsets.only(right: 18),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          color: Colors.white
      ),
      padding: EdgeInsets.symmetric(horizontal: 12),
      child:
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(child: Image.asset(DealsImage,width: double.infinity,)),
          SizedBox(height: 12,),
          Text(DealsName,style:TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w700,
            color: Color(0xff6D3805),
          ) ,),
          SizedBox(height: 2,),

          Text("1kg,price",style:TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w400,
            color: Color(0xff929292),
          ) ,),
          SizedBox(height: 5,),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Transform.translate(
                offset: Offset(0, -5),
                child: Text(DealsPrice,style:TextStyle(
                  fontSize:20,
                  fontWeight: FontWeight.w700,
                  color: Color(0xffFF5E00),
                ) ,
                ),
              ),
              Transform.translate(
                offset: Offset(0, -12),
                child: CircleAvatar(
                  backgroundColor: Color(0xff3AA14C),
                  radius: 18,
                  child: Icon(Icons.add,color: Colors.white,),
                ),
              )
            ],
          ),


        ],
      ),
    );
  }
}
