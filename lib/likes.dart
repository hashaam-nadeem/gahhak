import 'dart:io';

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:gahak/utils/AppBars.dart';
import 'package:gahak/utils/Colors.dart';
import 'package:gahak/utils/models/UserModel.dart';
import 'package:gahak/utils/models/apismodel.dart';
import 'package:http/http.dart'as http;
import 'dart:convert';
class Likes extends StatefulWidget
{
  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    return _Likes();
  }
  
}
class _Likes extends State<Likes>
{
  Future likeproduct() async {
    var client = http.Client();
  //pr.show();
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
      // print(url)
print("tokenssssss:  ${User.userData.userResult.token}");
print("Like Product id:  ${User.userData.productId}");
      var body = {
        "token": "${User.userData.userResult.token}",
        "userId": "${User.userData.userResult.userInfo.id}",
        "productId": "${User.userData.productId}",
        
       };
    //  print(body);
      http.Response response = await client.post(
        "${API.API_URL}${API.likeList}",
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
       // pr.hide();

        if (Json['data']['code'] == 200) {
         return Json;
         // AppRoutes.replace(context, Home());
       //   getProjects();
          //  Fluttertoast.showToast(
          //     msg: "${Json['data']['message']}",
          //     textColor: Colors.white,
          //     gravity: ToastGravity.CENTER,
          //     backgroundColor: Colors.blue);
        } else {
          Fluttertoast.showToast(
              msg: "${Json['data']['message']}",
              textColor: Colors.white,
              gravity: ToastGravity.CENTER,
              backgroundColor: Colors.blue);
        }
      } else {
       // pr.hide();
        Fluttertoast.showToast(
            msg: "status code: ${response.statusCode} 😑",
            textColor: Colors.white,
            gravity: ToastGravity.CENTER,
            backgroundColor: Colors.blue);
      }
    } on SocketException {
    //  pr.hide();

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
    //  pr.hide();
      print(error);
      Fluttertoast.showToast(
          msg: "$error  Bad response format 👎",
          textColor: Colors.white,
          gravity: ToastGravity.CENTER,
          backgroundColor: Colors.blue);
      print("Bad response format 👎");
    } catch (value) {
  //    pr.hide();
      print(value);
    }
    ;
  }

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      appBar: UpperBar(barName:"Likes",),
      backgroundColor: white,
      body: Container(
        padding: EdgeInsets.all(20),
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
        child: Column(
          children: [
            FutureBuilder(
              future: likeproduct(),
              builder: (context,snapshot)
            {
              if(snapshot.hasData)
              {
                return Expanded(
              child: ListView.builder(itemBuilder: (context,int index)
              {
                print("like list length: ${snapshot.data['data']['result'].length}");
                return notify(index,snapshot);
              },
              itemCount: snapshot.data['data']['result'].length,
              ),
            );
              }
              else
              {
                return Container(
              width: MediaQuery.of(context).size.width,
              height: MediaQuery.of(context).size.height*.7,
              child: Center(
                  child: Image.asset(
                "images/unnamed.gif",
                width: MediaQuery.of(context).size.width * .5,
                height: MediaQuery.of(context).size.height * .1,
              )),
            );
              }
            },
            
            )
          
          ],
        ),
      ),
    );
  }
    Widget notify(int index,AsyncSnapshot snapshot)
  {
    return 
    Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
           Container(
          margin: EdgeInsets.only(right:10,top: 20),
          width: MediaQuery.of(context).size.width*.12,
          height: MediaQuery.of(context).size.height*.06,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            image: DecorationImage(

            
              image: 
              snapshot.data['data']['result'][index]['user']['thumbnail']!=null?
NetworkImage("${snapshot.data['data']['result'][index]['user']['thumbnail']}")
              :
              ExactAssetImage("images/profile.png"),
              fit: BoxFit.cover
            ),
          ),
        ),
        Flexible(
          child: Text(
            "${snapshot.data['data']['result'][index]['user']['firstName']} ${snapshot.data['data']['result'][index]['user']['lastName']}",
            style: TextStyle(
              color: darkgrey,
              fontSize: 16,
              fontWeight: FontWeight.bold
            ),
            ),
        ),
    
    Container(
      width: MediaQuery.of(context).size.width*.2,
      height: MediaQuery.of(context).size.height*.05,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.all(Radius.circular(12)),
        color: pink
      ),
      child: Center(
      child: Text(
            "follow",
            style: TextStyle(
              color: white,
              fontSize: 16,
              fontWeight: FontWeight.bold
            ),
            ),
      ),
    ),
      ],
    );
  }

}