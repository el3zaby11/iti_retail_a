import 'package:flutter/material.dart';
import 'package:iti/nav_bar/nav_bar.dart';
import 'package:iti/sign_up_screen/sign_up_screen.dart';

class SignInScreen extends StatelessWidget {
  const SignInScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Sign In",
          style: TextStyle(
            fontSize:24,
            fontWeight:FontWeight.w400,
            color: Color(0xffFF5E00),
          ),
        ),
        centerTitle:true,
        leading:GestureDetector(
          onTap: () {
            Navigator.pop(context);
          },
          child: Icon(Icons.arrow_back_ios_new_outlined,
            color: Color(0xffFF5E00),
          ),
        ),
      ),
      body:SingleChildScrollView(
        child: Padding(
          padding:EdgeInsetsGeometry.all(12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Image.asset('assets/images/Sign_in.png',height:300),
              SizedBox(height: 40,),
              Text("Enter your Email and\npassword to access your account",
                style: TextStyle(
                    fontSize:18,
                  fontWeight: FontWeight.w400,
                 color: Color(0xff6D3805),
                ),
              ),
              SizedBox(height: 20,),
              TextFormField(
                decoration: InputDecoration(
                  hintText: "Email",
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
              SizedBox(height: 10,),
              TextFormField(
                decoration: InputDecoration(
                  hintText: "Password",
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
            Text("Forget Password",style: TextStyle(
              color: Colors.deepOrange,
            ),
            textAlign:TextAlign.end,),
              SizedBox(height: 30,),

              ElevatedButton(onPressed: () {
                Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (context) => NavBar(),));
              },
                  style: ElevatedButton.styleFrom(
                    backgroundColor:Colors.deepOrange,
                    fixedSize: Size.fromHeight(50)
                  ),
                  child:Text("Sign in",
                style:TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
                  ),
              ),
              SizedBox(height: 20,),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Don’t have an account?",
                    style: TextStyle(
                      fontSize:16,
                      fontWeight: FontWeight.w400,
                      color: Color(0xff7F4E1D),
                    ),

                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.of(context).push(MaterialPageRoute(builder: (context) => SignUpScreen(),));
                    },
                    child: Text("Sign Up",
                      style: TextStyle(
                        fontSize:16,
                        fontWeight: FontWeight.w400,
                        color: Color(0xffFF5E00),
                      ),

                    ),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
