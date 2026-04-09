import 'package:flutter/material.dart';
import 'package:gahak/utils/models/UserModel.dart';
import 'package:gahak/utils/routes.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../loginsignup.dart';
import '../wishlistproducts.dart';
import 'Colors.dart';

class BuyerDrawer extends StatefulWidget {
  
  @override
  _BuyerDrawerState createState() => _BuyerDrawerState();
}

class _BuyerDrawerState extends State<BuyerDrawer> {
  bool physical = false;
  bool virtual = false,all=false,location=false;
  double radius=0.0;
  @override
  Widget build(BuildContext context) {
    return Drawer(
      elevation: 3,
      child:ListView(
        children: [
          Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                SizedBox(
                  height: MediaQuery.of(context).size.height*.03,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: MediaQuery.of(context).size.width*.5,
                      height: MediaQuery.of(context).size.height*.12,
                      decoration: BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage("images/logo.png"),
                          fit: BoxFit.fill
                        )
                      ),
                    ),
                  ],
                ),
              SizedBox(
                height: MediaQuery.of(context).size.height*.06,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  GestureDetector(
                    onTap: ()
                    {

                    },
                    child: Text("E-Wallet",style: TextStyle(
                      color: darkgrey,
                      fontSize: 18,
                      fontWeight: FontWeight.bold
                    ),),
                  ),
                ],
              ),
            SizedBox(
                height: 10,
              ),
              separator(),
              SizedBox(
                height: 15,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  GestureDetector(
                    onTap: ()
                    {
                      AppRoutes.push(context, WishProducts());
                    },
                    child: Text("WishList",style: TextStyle(
                      color: darkgrey,
                      fontSize: 18,
                      fontWeight: FontWeight.bold
                    ),),
                  ),
                ],
              ),
             
             SizedBox(
                height: 10,
              ),
              separator(),
              SizedBox(
                height: 15,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  GestureDetector(
                    onTap: ()
                    {

                    },
                    child: Text("Settings",style: TextStyle(
                      color: darkgrey,
                      fontSize: 18,
                      fontWeight: FontWeight.bold
                    ),),
                  ),
                ],
              ),
             SizedBox(
                height: 10,
              ),
              separator(),
              SizedBox(
                height: 15,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  GestureDetector(
                    onTap: ()
                    {

                    },
                    child: Text("Receipt",style: TextStyle(
                      color: darkgrey,
                      fontSize: 18,
                      fontWeight: FontWeight.bold
                    ),),
                  ),
                ],
              ),
             SizedBox(
                height: 10,
              ),
              separator(),
              SizedBox(
                height: 15,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  GestureDetector(
                    onTap: ()
                    {

                    },
                    child: Text("About",style: TextStyle(
                      color: darkgrey,
                      fontSize: 18,
                      fontWeight: FontWeight.bold
                    ),),
                  ),
                ],
              ),
             SizedBox(
                height: 10,
              ),
              separator(),
              SizedBox(
                height: 15,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  GestureDetector(
                    onTap: ()
                    {
                      if(User.userData.userResult==null)
                      {
                        AppRoutes.push(context, Login());
                      }
                      else
                      {
                        logoutDialog();
                      }
                      
                    },
                    child: Text(
                     User.userData.userResult==null?
                      "LogIn":"Logout"
                      ,style: TextStyle(
                      color: darkgrey,
                      fontSize: 18,
                      fontWeight: FontWeight.bold
                    ),),
                  ),
                ],
              ),
              SizedBox(
                height: 10,
              ),
              separator(),
              ],
            ),
        ],
      )

    );
  }

Widget separator()
{
  return Container(
    width: MediaQuery.of(context).size.width,
    height: 2,
    color: grey,
  );
}
  void logoutDialog() {
    showDialog(
        context: context,
        child: AlertDialog(
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(15.0))),
          contentPadding: EdgeInsets.only(top: 10.0),
          content: Container(
            width: MediaQuery.of(context).size.width / 1.2,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                     Container(
                        child: Text(
                      "Log Out",
                      textAlign: TextAlign.center,
                      style:
                          TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                    ))
                  ],
                ),
                                   SizedBox(
                 height: 25,
               ),
               Row(
                 mainAxisAlignment: MainAxisAlignment.center,
                 children: <Widget>[
                   Text(
                      "Are you sure you want to log out?",
                      textAlign: TextAlign.center,
                      style:
                          TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                    )
                 ],
               ),
               SizedBox(
                 height: 25,
               ),
             Row(
               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
               children: <Widget>[
                    GestureDetector(
                  onTap: () async{
                    setState(() {
                      User.userData.userResult=null;
                    });
                   SharedPreferences prefs =
                                      await SharedPreferences.getInstance();
                                  await prefs.clear();
                                  //User.userData.City = "";
                                  
                        
                        AppRoutes.makeFirst(context, Login());
                  },
                  child: Container(
                    width: MediaQuery.of(context).size.width*.3,
                    height: MediaQuery.of(context).size.height * .055,
                    decoration: BoxDecoration(
                      color: pink,
                      borderRadius: BorderRadius.all(Radius.circular(12)),
                    ),
                    child: Center(
                      child: Text(
                        "Yes",
                        style: TextStyle(color: Colors.white),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                ),
             
                GestureDetector(
                  onTap: () {
                    Navigator.of(context).pop();
                  },
                  child: Container(
                    width: MediaQuery.of(context).size.width*.3,
                    height: MediaQuery.of(context).size.height * .055,
                    decoration: BoxDecoration(
                      color: pink,
                      borderRadius: BorderRadius.all(Radius.circular(12)),
                    ),
                    child: Center(
                      child: Text(
                        "No",
                        style: TextStyle(color: Colors.white),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                ),
             
               ],
             ),
                            SizedBox(
                 height: 15,
               ),
              ],
            ),
          ),
        ));
  }


}
