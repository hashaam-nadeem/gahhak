import 'dart:io';
import 'package:gahak/home.dart';
import 'package:gahak/loginsignup.dart';
import 'package:gahak/utils/models/UserModel.dart';
import 'package:gahak/utils/models/apismodel.dart';
import 'package:gahak/utils/models/userdatamodel.dart';
import 'package:http/http.dart'as http;
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:gahak/utils/Colors.dart';
import 'package:gahak/utils/routes.dart';
import 'package:progress_dialog/progress_dialog.dart';
import 'package:shared_preferences/shared_preferences.dart';
class Signup extends StatefulWidget
{
  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    return _LoginSignUp();
  }
}
class _LoginSignUp extends State<Signup>
{
  TextEditingController firstName = TextEditingController();
  TextEditingController LastName = TextEditingController();
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
  UserDataModel userDataModel=UserDataModel();
  ProgressDialog pr;
    emptycheck() {
    if (email.text.isEmpty ||
        password.text.isEmpty ||
        firstName.text.isEmpty ||
        LastName.text.isEmpty) {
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
  //   emailTesting();
     signupUser();
    }
  }
   setsharedpreferencedata()
  async
  {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString("email",email.text);
    await prefs.setString("password", password.text);
  }
  
  signupUser() async {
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
        
        "firstName": "${firstName.text}",
        "lastName": "${LastName.text}",
        "password": "${password.text}",
        "email": "${email.text}",
          };
          print("${API.API_URL}${API.Signup}");
      print(body);
      http.Response response = await client.post(
        "${API.API_URL}${API.Signup}",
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
print(Json['data']['code']);
          if(Json['data']['code']==200)
        {
         
                  setState(() {
          userDataModel=UserDataModel.fromJson(Json['data']);
          User.userData.userResult=userDataModel.result;
        });      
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
 
  emailTesting() async {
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
        // "lastName": "${LastName.text}",
        // "password": "${password.text}",
        // "email": "${email.text}",
          };
          var header={
            "email":"${email.text}"
          };
          print("${API.API_URL}${API.Signup}");
      print(body);
      http.Response response = await client.get(
        "https://rapidapi.p.rapidapi.com/verify/v1",
        // body: body,
         headers: header,
        //   body:body
      );
      // print(response);
      // print(response.statusCode);
      print(json.decode(response.body));
      var Json = json.decode(response.body);

      print(json.decode(response.body));

      if (response.statusCode == 200) {
        pr.hide();
print(Json['data']['code']);
          if(Json['data']['code']==200)
        {
         
              Fluttertoast.showToast(
              msg: "${Json['data']['message']}",
              textColor: Colors.white,
              gravity: ToastGravity.CENTER,
              backgroundColor: Colors.blue);
        //           setState(() {
        //   userDataModel=UserDataModel.fromJson(Json['data']);
        //   User.userData.userResult=userDataModel.result;
        // });      
        //  AppRoutes.replace(context, Home());
        }
        else
        {
              Fluttertoast.showToast(
              msg: "${Json['data']['message']}",
              textColor: Colors.white,
              gravity: ToastGravity.CENTER,
              backgroundColor: Colors.blue);
        }
        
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
      body:
       SingleChildScrollView(
        child: Container(
          padding: EdgeInsets.all(15),
          width: MediaQuery.of(context).size.width,
        //  height: MediaQuery.of(context).size.height,
          child: 
          Column(
            children: [
              SizedBox(
                height: MediaQuery.of(context).size.height*.03,
              ),
              Row(
                children: [
                  GestureDetector(
                    onTap: ()
                    {
                      AppRoutes.pop(context);
                    },
                    child: Icon(Icons.arrow_back_ios,
                    size: 40,
                    color: black,),
                  ),
                  SizedBox(
                    width: 5,
                  ),
                  Text("Join Us",style: TextStyle(
                      color: black,
                      height: 1.2,
                      fontWeight: FontWeight.bold,
                      fontSize: 22
                    ),),
                ],
              ),

              // Row(
              //   mainAxisAlignment: MainAxisAlignment.center,
              //   children: [
              //     Container(
              //       margin: EdgeInsets.only(top:8),
              //       width: MediaQuery.of(context).size.width*.5,
              //       height: MediaQuery.of(context).size.height*.1,
              //       decoration: BoxDecoration(
              //         shape: BoxShape.circle,
              //         color: white,
              //         border: Border.all(color:black)
              //       ),
              //       child: Center(
              //         child: Icon(
              //           Icons.add,
              //           color: black,
              //           size: 25,
              //         ),
              //       ),
              //     ),
              //   ],
              // ),
            
              SizedBox(
                height:4
              ),
              Row(
                children: [
                  SizedBox(
                width:MediaQuery.of(context).size.width*.09
              ),
                  Text("YOUR INFO",style: TextStyle(
                      color: black,
                      height: 2,
                      fontWeight: FontWeight.bold,
                      fontSize: 22
                    ),),
                ],
              ),
            //  SizedBox(
            //     height:2
            //   ),
              _textfield("First Name",firstName),
              separator(),
              SizedBox(
                height: 5,
              ),
              _textfield("Last Name",LastName),
              separator(),
              // SizedBox(
              //   height: 5,
              // ),
              // _textfield("Username"),
              // separator(),
              SizedBox(
                height:5,
              ),
              _textfield("Email",email),
              separator(),
              // SizedBox(
              //   height: 5,
              // ),
              // _textfield("Select Country"),
              // separator(),
              // SizedBox(
              //   height: 5,
              // ),
              // _textfield("Enter Mobile No"),
              // separator(),
              // SizedBox(
              //   height: 5,
              // ),
              // _textfield("Select Payment Method"),
              // separator(),
              SizedBox(
                height: 5,
              ),
              _textfield("Password",password),
              separator(),
            SizedBox(
                height: 8
              ),
              Row(
                //mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  SizedBox(
                    width: MediaQuery.of(context).size.width*.1,
                  ),
                  Flexible(
                      child: Text("Get Emails and special promotions and\nselling tips",style: TextStyle(
                      color: black,
                      height: 1,
                      fontWeight: FontWeight.bold,
                      fontSize: 14
                    ),),
                    ),
                  
                ],
              ),
               SizedBox(
                height: MediaQuery.of(context).size.height*.02
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  GestureDetector(
                    onTap: ()
                    {
                      emptycheck();
                    },
                    child: Container(
                      width: MediaQuery.of(context).size.width*.75,
                      height: MediaQuery.of(context).size.height*.06,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(15)),
                        color: pink
                      ),
                      child: Center(
                        child: Text("Sign Up",style: TextStyle(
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
          height: 10,
        ),
            ],
          ),
        ),
      ),
    );
  }
  Widget separator()
  {
    return Container(
      margin: EdgeInsets.only(top:2),
      width: MediaQuery.of(context).size.width*.7,
      height: 2,
      color: black,
    );
  }
  Widget _textfield(String hinttext,_controller)
{
  return Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      Container(
        padding: EdgeInsets.only(left:12),
    width: MediaQuery.of(context).size.width*.75,
    height: MediaQuery.of(context).size.height*.06,
    color: white,
    child: TextField(
      controller: _controller,
      keyboardType: hinttext=="Enter Mobile No"?
      TextInputType.number
      :TextInputType.text,
      decoration: InputDecoration(
        hintText: "$hinttext",
        border: InputBorder.none
      ),
    ),
  )
    ],
  );
}

}
