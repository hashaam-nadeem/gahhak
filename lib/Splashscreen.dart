import 'dart:async';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:gahak/home.dart';
import 'package:gahak/utils/Colors.dart';
import 'package:gahak/utils/models/UserModel.dart';
import 'package:gahak/utils/models/apismodel.dart';
import 'package:gahak/utils/models/userdatamodel.dart';
import 'package:gahak/utils/routes.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart'as http;
import 'dart:convert';
import 'loginsignup.dart';



class Splash extends StatefulWidget
{
  @override
  _Splash createState()=>new _Splash();
}
class _Splash extends State<Splash>
{
  String email;
  String pass;
   UserDataModel userDataModel=UserDataModel();
  startTime()async
  {
    var duration=new Duration(seconds: 5);
    return Timer(duration,navigationpage);
  }
  void navigationpage()
  {
 AppRoutes.replace(context, Login());
  }
  @override
  void initState()
  {
    super.initState();
    //startTime();
    getsharedprefdata();
  }
  
   getsharedprefdata() 
  async {
     await SharedPreferences.getInstance().then((onValue) {
       setState(() {
         email=(onValue.getString("email")??'');
         pass=(onValue.getString("password")??''); 
       });
       if(email==null || pass==null)
       {
         startTime();
       }
       else
       {
         loginUser();
       }
     });
  }
  loginUser() async {
    print("feature properties");
    var client = http.Client();
 //   pr.show();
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
        
        "email": "$email",
        "password": "$pass",
       
          };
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
           AppRoutes.replace(context, Login());
          // Fluttertoast.showToast(
          //     msg: "${Json['data']['message']}",
          //     textColor: Colors.white,
          //     gravity: ToastGravity.CENTER,
          //     backgroundColor: Colors.blue);
        }
       
       // print(userDataModel.result.userInfo.firstName);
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
      //  pr.hide();
        Fluttertoast.showToast(
            msg: "status code: ${response.statusCode} 😑",
            textColor: Colors.white,
            gravity: ToastGravity.CENTER,
            backgroundColor: Colors.blue);
      }
    } on SocketException {
     // pr.hide();

      Fluttertoast.showToast(
          msg: "No Internet connection 😑",
          textColor: Colors.white,
          gravity: ToastGravity.CENTER,
          backgroundColor: Colors.blue);
      print('No Internet connection 😑');
    } on HttpException catch (error) {
    //  pr.hide();
      print(error);
      Fluttertoast.showToast(
          msg: "Couldn't find the post 😱",
          textColor: Colors.white,
          gravity: ToastGravity.CENTER,
          backgroundColor: Colors.blue);
      print("Couldn't find the post 😱");
    } on FormatException catch (error) {
     // pr.hide();
      print(error);
      Fluttertoast.showToast(
          msg: "$error  Bad response format 👎",
          textColor: Colors.white,
          gravity: ToastGravity.CENTER,
          backgroundColor: Colors.blue);
      print("Bad response format 👎");
    } catch (value) {
    //  pr.hide();
      print(value);
    }
    ;
  }
 
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      backgroundColor: white,
      body:  Container(
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
        // decoration:BoxDecoration(
        //   image: DecorationImage(
        //     image: AssetImage("images/1 Splash.png"),fit: BoxFit.cover
        //   )
        // ),
        child:Center(
          child: Image.asset("images/Gahhak logo png.png",
          width: MediaQuery.of(context).size.width*.5,
        height: MediaQuery.of(context).size.height*.3,
          )
        )
      ),
    );
  }
}