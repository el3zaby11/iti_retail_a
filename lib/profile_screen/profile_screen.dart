import 'package:flutter/material.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool notifications = true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

        appBar: AppBar(
          backgroundColor: Colors.white,

          centerTitle: true,
          leading: SizedBox(),
          title: Text("Profile",style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w700,
            color: Color(0xffFF5E00),
          ),
          ),
        ),
        body:  Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              SizedBox(height: 20),
              Row(
                children: [
                  Icon(Icons.person,
                  color: Color(0xff804F1E),size: 33,),
                  SizedBox(width: 12,),
                  Text("Edit Profile",style: TextStyle(
                    fontSize:18,
                    fontWeight: FontWeight.w700,
                    color: Color(0xff804F1E),
                  ),
                  ),
                  Spacer(),
                  Icon(
                    Icons.arrow_forward_ios,
                    color: Color(0xff804F1E),
                  ),

                ],
              ),
              SizedBox(height: 22),
              Row(
                children: [
                  Icon(  Icons.lock_outline,
                    color: Color(0xff804F1E),size: 33,),
                  SizedBox(width: 12,),
                  Text("Change Password",style: TextStyle(
                    fontSize:18,
                    fontWeight: FontWeight.w700,
                    color: Color(0xff804F1E),
                  ),
                  ),
                  Spacer(),
                  Icon(
                    Icons.arrow_forward_ios,
                    color: Color(0xff804F1E),
                  ),

                ],
              ),
              SizedBox(height: 22),
              Row(
                children: [
                  Icon(  Icons.credit_card,
                    color: Color(0xff804F1E),size: 33,),
                  SizedBox(width: 12,),
                  Text("My Cards",style: TextStyle(
                    fontSize:18,
                    fontWeight: FontWeight.w700,
                    color: Color(0xff804F1E),
                  ),
                  ),
                  Spacer(),
                  Icon(
                    Icons.arrow_forward_ios,
                    color: Color(0xff804F1E),
                  ),

                ],
              ),
              SizedBox(height: 32),
              Row(
                children: [
                  Text("App Settings",style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                    color: Color(0xffFF5E00),
                  ),

                  ),
                ],
              ),
              SizedBox(height: 22),

              SwitchListTile(
                activeTrackColor: Color(0xffFF5E00),
                contentPadding: EdgeInsets.zero,
                dense: true,
                visualDensity: VisualDensity(horizontal: -4, vertical: -2),
                  value: notifications,
                  onChanged: (value) {
                    setState(() {
                    notifications = value;
                    }
                    );
                  },
                title: Text("Notifications",style: TextStyle(
                  fontSize:18,
                  fontWeight: FontWeight.w700,
                  color: Color(0xff804F1E),
                ),),
                secondary: Padding(
                  padding: const EdgeInsets.only(left: 0,right: 5),
                  child: Icon(Icons.notifications,color: Color(0xff804F1E),size: 33,),
                ),
              ),









              // Row(
              //   children: [
              //     Icon(  Icons.notifications,
              //       color: Color(0xff804F1E),size: 33,),
              //     SizedBox(width: 12,),
              //     Text("Notifications",style: TextStyle(
              //       fontSize:18,
              //       fontWeight: FontWeight.w700,
              //       color: Color(0xff804F1E),
              //     ),
              //     ),
              //     Spacer(),
              //     Switch(
              //       value: notifications,
              //       onChanged: (value) {
              //         setState(() {
              //           notifications = value;
              //         });
              //       },
              //       activeTrackColor: Color(0xffFF5E00),
              //     )
              //
              //   ],
              // ),
              SizedBox(height: 22,),
              Row(
                children: [
                  Icon(  Icons.language,
                    color: Color(0xff804F1E),size: 33,),
                  SizedBox(width: 12,),
                  Text("Language",style: TextStyle(
                    fontSize:18,
                    fontWeight: FontWeight.w700,
                    color: Color(0xff804F1E),
                  ),
                  ),
                  SizedBox(width: 166,),
                  Text("English",style: TextStyle(
                    fontSize:18,
                    fontWeight: FontWeight.w700,
                    color: Color(0xff804F1E),
                  ),
                  ),


                  Spacer(),
                  Icon(
                    Icons.arrow_forward_ios,
                    color: Color(0xff804F1E),
                  ),

                ],
              ),
              SizedBox(height: 25,),
              Row(
                children: [
                  Icon(  Icons.logout,
                    color: Color(0xff804F1E),size: 33,),
                  SizedBox(width: 12,),
                  Text("Logout",style: TextStyle(
                    fontSize:18,
                    fontWeight: FontWeight.w700,
                    color: Color(0xff804F1E),
                  ),
                  ),

                  Spacer(),
                  Icon(
                    Icons.arrow_forward_ios,
                    color: Color(0xff804F1E),
                  ),

                ],
              ),



            ],
          ),
        ),
    );
  }
}
