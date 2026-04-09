import 'dart:io';

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:gahak/utils/AppBars.dart';
import 'package:gahak/utils/Colors.dart';
import 'package:gahak/utils/models/UserModel.dart';
import 'package:gahak/utils/models/apismodel.dart';
import 'package:http/http.dart'as http;
import 'dart:convert';

import 'package:progress_dialog/progress_dialog.dart';
class Comments extends StatefulWidget
{
  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    return _Likes();
  }
  
}
class _Likes extends State<Comments>
{
  ProgressDialog pr;
TextEditingController comment=TextEditingController();
    Future getComments() async {
    print("feature properties");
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
      String basicAuth =
          'Basic UVdSdGFXNUFNekl4TWtCd2NtOXdaWEowYVdWeklRPT06VVZkU2RHRlhOVUZOZWtsNFRXdENkMk50T1hkYVdFb3dZVmRXZWtsUlBUMD0=';
      // print(basicAuth);
      // final Map<String, String> tokenData = {
      //  "Authorization": 'Basic UVdSdGFXNUFNekl4TWtCd2NtOXdaWEowYVdWeklRPT06VVZkU2RHRlhOVUZOZWtsNFRXdENkMk50T1hkYVdFb3dZVmRXZWtsUlBUMD0=',
      // };

      // print(tokenData);
      //  var header = {
      //   "Authorization": AuthenticationUser.getbasicauth(),
      // };
      //print(header);
      // var url="https://properties.kingbhai.com:9020/api/GetFeaturedProperties";
      // print(url);
        print("${API.API_URL}${API.home}");
      var body={
  "token":"${User.userData.userResult.token}",
"userId":"${User.userData.userResult.userInfo.id}",
"productId":"${User.userData.productId}"
      };
      
            http.Response response = await client.post(
        "${API.API_URL}${API.commentList}",
        body: body
        // headers: header,
      );
      // print(response);
      // print(response.statusCode);
      //print(json.decode(response.body));
      var Json = json.decode(response.body);

      print(json.decode(response.body));

      if (response.statusCode == 200) {
        return Json;
        // setState(() {
        //   featureModel=FeatureModel.fromJson(Json);
        // });
        //   print("${API.API_URL}${featureModel.result[0].imageUrl}");

        //     pr.hide();
        //return
        // Fluttertoast.showToast(
        //       msg: "${Json['ShortMessage']}",
        //       textColor: Colors.white,
        //       gravity: ToastGravity.CENTER,
        //       backgroundColor: Colors.blue);
        //   AppRoutes.push(context, FirstScreen());

        //AppRoutes.push(context, FirstScreen());
      } else {
        //    pr.hide();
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
      //     pr.hide();
      print(error);
      Fluttertoast.showToast(
          msg: "Couldn't find the post 😱",
          textColor: Colors.white,
          gravity: ToastGravity.CENTER,
          backgroundColor: Colors.blue);
      print("Couldn't find the post 😱");
    } on FormatException catch (error) {
      //      pr.hide();
      print(error);
      Fluttertoast.showToast(
          msg: "$error  Bad response format 👎",
          textColor: Colors.white,
          gravity: ToastGravity.CENTER,
          backgroundColor: Colors.blue);
      print("Bad response format 👎");
    } catch (value) {
      //   pr.hide();
      print(value);
    }
    ;
  }
  
  commentproduct() async {
    var client = http.Client();
  //  pr.show();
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
      var body = {
        "token": "${User.userData.userResult.token}",
        "userId": "${User.userData.userResult.userInfo.id}",
        "productId": "${User.userData.productId}",
        "comment":"${comment.text}"
      };
      print(body);
      http.Response response = await client.post(
        "${API.API_URL}${API.addComment}",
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
        //pr.hide();

        if (Json['data']['code'] == 200) {
          //     AppRoutes.replace(context, Home());
          //   getProjects();
          //getComments();
          setState(() {
            comment.clear();
          });
          Fluttertoast.showToast(
              msg: "${Json['data']['message']}",
              textColor: Colors.white,
              gravity: ToastGravity.CENTER,
              backgroundColor: Colors.blue);
        } else {
          Fluttertoast.showToast(
              msg: "${Json['data']['message']}",
              textColor: Colors.white,
              gravity: ToastGravity.CENTER,
              backgroundColor: Colors.blue);
        }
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
      appBar: UpperBar(barName:"Comments",),
      backgroundColor: white,
      //bottomNavigationBar: bottombar(),
      body: SingleChildScrollView(
        child:      Container(
        padding: EdgeInsets.all(20),
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
        child: Column(
          children: [
            SizedBox(
              height: MediaQuery.of(context).size.height*.04,
            ),
        Expanded(
          flex: 7,
          child:     FutureBuilder(
              future: getComments(),
              builder: (context,snapshot)
            {
              if(snapshot.hasData)
              {
                return ListView.builder(itemBuilder: (context,int index)
              {
                return notify(index,snapshot);
              },
              itemCount: snapshot.data['data']['result'].length,
              );
              }
              else
              {
                return Container(
                  width: MediaQuery.of(context).size.width,
                  height: MediaQuery.of(context).size.height*.5,
                  child: Center(
                      child: Image.asset(
                    "images/unnamed.gif",
                    width: MediaQuery.of(context).size.width * .5,
                    height: MediaQuery.of(context).size.height * .1,
                  )),
                );
              }
            }),
         
        ),
           SizedBox(
              height: 10,
            ),
           
            Expanded(
              flex: 2,
              child: bottombar(), )
          ],
        ),
      ),
 
      ),
    );
  }
  Widget bottombar()
  {
    return Container(
      padding: EdgeInsets.only(left:10),
      margin: EdgeInsets.only(left:5,right:5,bottom: 10),
      width: MediaQuery.of(context).size.width,
      height: MediaQuery.of(context).size.height*.08,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.all(Radius.circular(12)),
        border: Border.all(color:darkgrey)
      ),
      child: TextField(
        controller: comment,
        decoration: InputDecoration(
          border: InputBorder.none,
          hintText: "Comment here",
          suffixIcon: GestureDetector(
            onTap: ()
            {
              commentproduct();
               
            },
            child: Icon(Icons.send)
          ),
        ),
      ),
    );
  }
    Widget notify(int index,AsyncSnapshot snapshot)
  {
    return Padding(
      padding: EdgeInsets.only(top:10),
      child:  
     Column(
       children: [
        Row(
          children: [
               Container(
          margin: EdgeInsets.only(right:10),
          width: MediaQuery.of(context).size.width*.12,
          height: MediaQuery.of(context).size.height*.06,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            image: DecorationImage(
              image: 
              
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
              fontSize: 14,
              fontWeight: FontWeight.bold
            ),
            ),
        ),
          ],
        ),
           Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        
        Flexible(
          child: Text(
            "${snapshot.data['data']['result'][index]['comment']}",
            textAlign: TextAlign.center,
            style: TextStyle(
              color: darkgrey,
              fontSize: 14,
              fontWeight: FontWeight.bold
            ),
            ),
        ),
    
      ],
    )
  
       ],
     )
    );
  }

}