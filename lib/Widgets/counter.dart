import 'package:flutter/material.dart';

class Counter extends StatefulWidget {
  const Counter({super.key});

  @override
  State<Counter> createState() => _CounterState();
}

class _CounterState extends State<Counter> {
  int counter = 0;

  @override
  Widget build(BuildContext context) {
    return Container(
        height: 26,
        decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(15),
            border: Border.all(
              color: Colors.grey.shade300,
            ),
                ),
      child: Row(
        children: [
          GestureDetector(
      onTap:(){
    setState(() {
      if(counter>0){
    counter--;
    }
    });
    },

     child: Padding(
       padding: const EdgeInsets.symmetric(horizontal: 7),
       child: Container(
       decoration: BoxDecoration(
        shape: BoxShape.circle
        ),
           child: Icon(Icons.remove)),
     ),
       ),
     Text("$counter"),

    GestureDetector(
    onTap: (){
    setState(() {
    counter++;
    });
    },
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 7),
      child: Container(
      decoration: BoxDecoration(
      shape: BoxShape.circle
      ),
      child: Icon(Icons.add)
      ),
    ),
     ),
     ],
      ),
    );
  }
}
