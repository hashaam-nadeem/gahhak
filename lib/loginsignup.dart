import 'dart:io';

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:gahak/home.dart';
import 'package:gahak/signup.dart';
import 'package:gahak/utils/Colors.dart';
import 'package:gahak/utils/models/UserModel.dart';
import 'package:gahak/utils/models/apismodel.dart';
import 'package:gahak/utils/models/userdatamodel.dart';
import 'package:gahak/utils/routes.dart';
import 'package:http/http.dart'as http;
import 'package:progress_dialog/progress_dialog.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import 'dashboard.dart';
class Login extends StatefulWidget
{
  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    return _LoginSignUp();
  }
}
class _LoginSignUp extends State<Login>
{
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
   TextEditingController newpass = TextEditingController();
  TextEditingController confirmpass = TextEditingController();
  UserDataModel userDataModel=UserDataModel();
   setsharedpreferencedata()
  async
  {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString("email",email.text);
    await prefs.setString("password", password.text);
  }
  
  ProgressDialog pr;
    emptycheck() {
    if (email.text.isEmpty ||
        password.text.isEmpty 
        ) {
      Fluttertoast.showToast(
          msg: "please enter required field",
          textColor: white,
          gravity: ToastGravity.CENTER,
          backgroundColor: pink);
    // } else if (password.text != confirmpassword.text) {
    //   Fluttertoast.showToast(
    //       msg: "password doesn't match",
    //       textColor: Colors.white,
    //       gravity: ToastGravity.CENTER,
    //       backgroundColor: Colors.blue);
     }
     else {
      loginUser();
    }
  }
  
   loginUser() async {
    print("feature properties");
    var client = http.Client();
    pr.show();
    try {
// print("feature image");
//          var header =            {
//       "Authorization": AuthenticationUser.getbasicauth(),
//     };
//     print(API.GetFeaturedProperties);
//     print(header);

      //   String username = 'QWRtaW5AMzIxMkBwcm9wZXJ0aWVzIQ==';
      // String password = 'UVdSdGFXNUFNekl4TWtCd2NtOXdaWEowYVdWeklRPT0=';
      // String basicAuth =
      //     'Basic UVdSdGFXNUFNekl4TWtCd2NtOXdaWEowYVdWeklRPT06VVZkU2RHRlhOVUZOZWtsNFRXdENkMk50T1hkYVdFb3dZVmRXZWtsUlBUMD0=';
      // print(basicAuth);
      // final Map<String, String> tokenData = {
      //  "Authorization": 'Basic UVdSdGFXNUFNekl4TWtCd2NtOXdaWEowYVdWeklRPT06VVZkU2RHRlhOVUZOZWtsNFRXdENkMk50T1hkYVdFb3dZVmRXZWtsUlBUMD0=',
      // };

      // print(tokenData);
      // var header = {
      //   "Authorization": AuthenticationUser.getbasicauth(),
      //   "Content-Type": "application/json"
      // };
      //print(header);
      // var url="https://properties.kingbhai.com:9020/api/GetFeaturedProperties";
      // print(url);

      
      var body = 
          {
        
        "email": "${email.text}",
        "password": "${password.text}",
       
          };
          print("${API.API_URL}${API.Signup}");
      print(body);
      http.Response response = await client.post(
        "${API.API_URL}${API.login}",
        body: body,
        // headers: header,
        //   body:body
      );
      // print(response);
      // print(response.statusCode);
      print(json.decode(response.body));
      var Json = json.decode(response.body);

      print(json.decode(response.body));

      if (response.statusCode == 200) {
        pr.hide();
        
        if(Json['data']['code']==200)
        { 
          setState(() {
          userDataModel=UserDataModel.fromJson(Json['data']);
          User.userData.userResult=userDataModel.result;
        });
        setsharedpreferencedata();
          AppRoutes.replace(context, Home());
        }
        else
        {
          Fluttertoast.showToast(
              msg: "${Json['data']['message']}",
              textColor: Colors.white,
              gravity: ToastGravity.CENTER,
              backgroundColor: Colors.blue);
        }
       
        print(userDataModel.result.userInfo.firstName);
        // var route = MaterialPageRoute(
        //     builder: (BuildContext context) => new LoginPage());
        // Navigator.of(context).pushReplacement(route);
        // return Json;
        // setState(() {
        //   featureModel=FeatureModel.fromJson(Json);
        // });
        //   print("${API.API_URL}${featureModel.result[0].imageUrl}");

        //     pr.hide();
        //return
      

        //  AppRoutes.push(context, FirstScreen());

        //AppRoutes.push(context, FirstScreen());
      } else {
        pr.hide();
        Fluttertoast.showToast(
            msg: "status code: ${response.statusCode} 😑",
            textColor: Colors.white,
            gravity: ToastGravity.CENTER,
            backgroundColor: Colors.blue);
      }
    } on SocketException {
      pr.hide();

      Fluttertoast.showToast(
          msg: "No Internet connection 😑",
          textColor: Colors.white,
          gravity: ToastGravity.CENTER,
          backgroundColor: Colors.blue);
      print('No Internet connection 😑');
    } on HttpException catch (error) {
      pr.hide();
      print(error);
      Fluttertoast.showToast(
          msg: "Couldn't find the post 😱",
          textColor: Colors.white,
          gravity: ToastGravity.CENTER,
          backgroundColor: Colors.blue);
      print("Couldn't find the post 😱");
    } on FormatException catch (error) {
      pr.hide();
      print(error);
      Fluttertoast.showToast(
          msg: "$error  Bad response format 👎",
          textColor: Colors.white,
          gravity: ToastGravity.CENTER,
          backgroundColor: Colors.blue);
      print("Bad response format 👎");
    } catch (value) {
      pr.hide();
      print(value);
    }
    ;
  }
 
  bool login=true;
  @override
  Widget build(BuildContext context) {
    pr = new ProgressDialog(context, type: ProgressDialogType.Normal);
    pr.style(
      message: 'Loading...',
      borderRadius: 10.0,
      backgroundColor: Colors.white,
      progressWidget: CircularProgressIndicator(),
      elevation: 10.0,
      insetAnimCurve: Curves.easeInOut,
      progressTextStyle: TextStyle(
          color: Colors.black, fontSize: 13.0, fontWeight: FontWeight.w400),
      messageTextStyle: TextStyle(
          color: Colors.black, fontSize: 19.0, fontWeight: FontWeight.w600),
    );
    // TODO: implement build
    return Scaffold(
      backgroundColor: white,
      body: SingleChildScrollView(
        child: Container(
          width: MediaQuery.of(context).size.width,
          height: MediaQuery.of(context).size.height,
          child: login==true?
          LoginForm()
          :forgetScreen()
        ),
      ),
    );
  }
  Widget forgetScreen()
  {
    return        Column(
            children: [
                            SizedBox(
                height: MediaQuery.of(context).size.height*.05,
              ),
              Row(
                children: [
                  SizedBox(
                    width: 10,
                  ),
                  GestureDetector(
                    onTap: ()
                    {
                      setState(() {
                        login=true;
                      });
                    },
                    child: Icon(Icons.arrow_back_ios,
                    size: 40,
                    color: black,),
                  ),
                  SizedBox(
                    width: 5,
                  ),
                  Text("Reset Password",style: TextStyle(
                      color: black,
                      height: 1.2,
                      fontWeight: FontWeight.bold,
                      fontSize: 22
                    ),),
                ],
              ),
            SizedBox(
                height: 20,
              ),
                 Row(
                children: [
                  SizedBox(
                    width: 20,
                  ),
                  
                  Text("Reset Password",style: TextStyle(
                      color: black,
                      fontSize: 18
                    ),),
                ],
              ),
           SizedBox(
                height: 20,
              ),
              _textfield("Enter new Password",newpass),
            separator(),
            SizedBox(
                height: 10,
              ),
            _textfield("Confirm new Password",confirmpass),
            separator(),
                   Row(
                     mainAxisAlignment: MainAxisAlignment.center,
                     children: [
                       GestureDetector(
                         onTap: ()
                         {

                         },
                         child: Container(
                           margin: EdgeInsets.only(top:20),
                           width: MediaQuery.of(context).size.width*.75,
                           height: MediaQuery.of(context).size.height*.06,
                           decoration: BoxDecoration(
                             borderRadius: BorderRadius.all(Radius.circular(12)),
                             color: pink
                           ),
                           child: Center(
                             child: Text("Submit",style: TextStyle(
                               color: white,
                               fontSize: 18,
                               fontWeight: FontWeight.bold
                             ),),
                           ),
                         ),
                       ),
                     ],
                   ),
                        ],
          );
  }
  Widget LoginForm()
  {
    return      Column(
            children: [
              SizedBox(
                height: MediaQuery.of(context).size.height*.12,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset("images/Gahhak logo png.png",
                   width: MediaQuery.of(context).size.width*.5,
          height: MediaQuery.of(context).size.height*.22,
                  )
                ],
              ),
              SizedBox(
                height: MediaQuery.of(context).size.height*.06,
              ),
              _textfield("username or email",email),
              separator(),
              SizedBox(
                height: 15,
              ),
              _textfield("Password",password),
              separator(),
            SizedBox(
                height: 5
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  GestureDetector(
                    onTap: ()
                    {
                       setState(() {
                        login=false;
                      });
                    },
                    child: Text("Forgot Password",style: TextStyle(
                      color: pink,
                      height: 2,
                      fontWeight: FontWeight.bold,
                      fontSize: 16
                    ),),
                  ),
                  SizedBox(
                    width: MediaQuery.of(context).size.width*.13,
                  ),
                ],
              ),
               SizedBox(
                height: MediaQuery.of(context).size.height*.06
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  GestureDetector(
                    onTap: ()
                    {
                      emptycheck();
                      //AppRoutes.push(context, dashboard());
                    },
                    child: Container(
                      width: MediaQuery.of(context).size.width*.5,
                      height: MediaQuery.of(context).size.height*.06,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(15)),
                        color: pink
                      ),
                      child: Center(
                        child: Text("Login",style: TextStyle(
                      color: white,
                      height: 2,
                      fontWeight: FontWeight.bold,
                      fontSize: 16
                    ),),
                      ),
                    ),
                  ),
                ],
              ),
               SizedBox(
                height: 8
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  GestureDetector(
                    onTap: ()
                    {
                      AppRoutes.push(context, Signup());
                    },
                    child: Text("Join Today",style: TextStyle(
                      color: black,
                      height: 2,
                      fontWeight: FontWeight.bold,
                      fontSize: 18
                    ),),
                  ),
                
                ],
              ),
               SizedBox(
                height: 8
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  GestureDetector(
                    onTap: ()
                    {
                      AppRoutes.push(context, Home());
                    },
                    child: Text("Continue as guest",style: TextStyle(
                      color: Colors.grey,
                      height: 2,
                      fontWeight: FontWeight.bold,
                      fontSize: 18
                    ),),
                  ),
                
                ],
              ),
        
            ],
          );
  }
  Widget separator()
  {
    return Container(
      margin: EdgeInsets.only(top:2),
      width: MediaQuery.of(context).size.width*.7,
      height: 1,
      color: black,
    );
  }
  Widget _textfield(String hinttext,_controller)
{
  return Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      Container(
        padding: EdgeInsets.all(10),
    width: MediaQuery.of(context).size.width*.75,
    height: MediaQuery.of(context).size.height*.06,
    color: white,
    child: TextField(
      controller: _controller,
      
      decoration: InputDecoration(
        hintText: "$hinttext",
        border: InputBorder.none,
      // border: new UnderlineInputBorder(
      //               borderSide: BorderSide(color: )),  
        fillColor: black
        // border: InputBorder.none
      ),
    ),
  )
    ],
  );
}
}
