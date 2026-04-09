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
class Cart extends StatefulWidget
{
  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    return _Cart();
  }
  
}
class _Cart extends State<Cart>
{
  ProgressDialog pr;
    Future getcart() async {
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
"userId":"${User.userData.userResult.userInfo.id}"

      };
      
            http.Response response = await client.post(
        "${API.API_URL}${API.ListCart}",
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
    checkoutuser() async {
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
      // print(url)
      print("tokenssssss:  ${User.userData.userResult.token}");
      var body = {
        "token": "${User.userData.userResult.token}",
        "Address": "gulbery 3, lahore",
        //"productId": "$productId",
      };
      print(body);
      http.Response response = await client.post(
        "${API.API_URL}${API.checkout}",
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

        if (Json['data']['code'] == 200) {
          //     AppRoutes.replace(context, Home());
          //   getProjects();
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
      appBar: UpperBar(barName:"Cart",),
      body:FutureBuilder(
        future: getcart(),
        builder: (context,snapshot)
        {
          if(snapshot.hasData)
          {
            return   Container(
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
        padding: EdgeInsets.all(10),
        child: Column(
          children: [
        Row(
          children: [
            Text("Your Cart",style: TextStyle(
              color: darkgrey,
              fontSize: 18,fontWeight: FontWeight.bold
            ),),
           
          ],
        ),
          SizedBox(
              height: 10,
            ),
            Expanded(child: ListView.builder(
              itemCount: snapshot.data['data']['result'].length,
              itemBuilder: (context,int index)
            {
              print("cart length: ${snapshot.data['data']['result'].length}");
              return 
              snapshot.data['data']['result'].length=="0"?
            Container()
              :
              cartItems(snapshot,index);
            })),
        //  SizedBox(
        //       height: 10,
        //     ),
        //     Row(
        //       children: [
        //         Text("Order Summary",style: TextStyle(
        //       color: darkgrey,
        //       fontSize: 18,fontWeight: FontWeight.bold
        //     ),),
        //       ],
        //     ),
            SizedBox(
              height: 10,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: EdgeInsets.all(12),
                  width: MediaQuery.of(context).size.width*.83,
                //  height: MediaQuery.of(context).size.height*.14,
                  decoration: BoxDecoration(
                    color: white,
                    boxShadow: [
                      BoxShadow(
                        color: grey,
                        blurRadius: 0.2
                      ),
                    ],
                    borderRadius: BorderRadius.all(Radius.circular(12))
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("SubTotal",style: TextStyle(
              color: darkgrey,
              fontSize: 16,fontWeight: FontWeight.bold
            ),),          
                         Text("Rs: ${snapshot.data['data']['Subtotalresult']}",style: TextStyle(
              color: darkgrey,
              fontSize: 18,fontWeight: FontWeight.bold
            ),),         
                        ],
                      ),
                   SizedBox(
                     height: 5,
                   ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("Delivery Charges",style: TextStyle(
              color: darkgrey,
              fontSize: 16,fontWeight: FontWeight.bold
            ),),          
                         Text("Rs: ${snapshot.data['data']['deliveryChargesresult']}",style: TextStyle(
              color: darkgrey,
              fontSize: 16,fontWeight: FontWeight.bold
            ),),         
                        ],
                      ),
                    SizedBox(
                     height: 5,
                   ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("Tax GST",style: TextStyle(
              color: darkgrey,
              fontSize: 16,fontWeight: FontWeight.bold
            ),),          
                         Text("Rs: ${snapshot.data['data']['GSTresult']}",style: TextStyle(
              color: darkgrey,
              fontSize: 18,fontWeight: FontWeight.bold
            ),),         
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(
              height: 5,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: EdgeInsets.all(12),
                  width: MediaQuery.of(context).size.width*.83,
                  height: MediaQuery.of(context).size.height*.18,
                  decoration: BoxDecoration(
                    color: white,
                    boxShadow: [
                      BoxShadow(
                        color: grey,
                        blurRadius: 0.2
                      ),
                    ],
                    borderRadius: BorderRadius.all(Radius.circular(12))
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                        GestureDetector(
                          onTap: ()
                          {
                            if(snapshot.data['data']['result'].length==0)
                            {
                              Fluttertoast.showToast(
              msg: "no item in cart",
              textColor: Colors.white,
              gravity: ToastGravity.CENTER,
              backgroundColor: Colors.blue);
                            }
                            else
                            {
                              checkoutuser();
                            }
                            
                          },
                          child:  Container(
                           width: MediaQuery.of(context).size.width*.75,
                           height: MediaQuery.of(context).size.height*.06,
                           decoration: BoxDecoration(
                          color: pink,
                             borderRadius: BorderRadius.all(Radius.circular(12))
                           ),
                           child: Center(
                             child: Text("Checkout",style: TextStyle(
              color: white,
              fontSize: 16,fontWeight: FontWeight.bold
            ),),        
                           ),
                         ),
                        ),
                        
                        ],
                      ),
                   SizedBox(
                     height: 8,
                   ),
                          Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                         Container(
                           width: MediaQuery.of(context).size.width*.75,
                           height: MediaQuery.of(context).size.height*.06,
                           decoration: BoxDecoration(
                          color: Colors.grey.withOpacity(0.2),
                             borderRadius: BorderRadius.all(Radius.circular(12))
                           ),
                           child: Center(
                             child: Text("Add more items",style: TextStyle(
              color: darkgrey,
              fontSize: 16,fontWeight: FontWeight.bold
            ),),        
                           ),
                         ),
                        
                        ],
                      ),
                 
                 
                    ],
                  ),
                ),
              ],
            ),
         
          ],
        ),

      );
    
          }
          else
          {
            return Container(
                  width: MediaQuery.of(context).size.width,
                  height: MediaQuery.of(context).size.height,
                  child: Center(
                      child: Image.asset(
                    "images/unnamed.gif",
                    width: MediaQuery.of(context).size.width * .5,
                    height: MediaQuery.of(context).size.height * .1,
                  )),
                );
          }
        },
      ), 
    );
  }
  Widget cartItems(AsyncSnapshot snapshot,int index)
  {
    return Container(
      margin: EdgeInsets.only(top:8,left:10,right:10),
      width: MediaQuery.of(context).size.width,
     // height: MediaQuery.of(context).size.height*.13,
      padding: EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: white,
        borderRadius: BorderRadius.all(Radius.circular(12)),
        boxShadow: [
          BoxShadow(
            color: grey,
            blurRadius: 0.2
          )
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("${snapshot.data['data']['result'][index]['product']['productTitle']}",style: TextStyle(
                color: darkgrey,
                fontSize: 18,
                fontWeight: FontWeight.bold
              ),),
               Text("PKR ${snapshot.data['data']['result'][index]['product']['price']}",style: TextStyle(
                color: Colors.green,
                fontSize: 18,
                fontWeight: FontWeight.bold
              ),),
            ],
          ),
        SizedBox(
          height: 8,
        ),
        Row(
          children: [
            Container(
              width: MediaQuery.of(context).size.width*.84,
              height: 2,
              color: grey,
            ),
          ],
        ),
        SizedBox(
          height: 8,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Flexible(
              flex: 3,
              child:Text("${snapshot.data['data']['result'][index]['product']['description']}\t\t",
              overflow: TextOverflow.clip,
              maxLines: 2,
              style: TextStyle(
                color: darkgrey,
                fontSize: 16,
                //fontWeight: FontWeight.bold
              ),),
            ),
            SizedBox(
              width:7,
            ),
            Flexible(
              flex: 1,
              child:Text("Per unit ${snapshot.data['data']['result'][index]['product']['discountedPrice']}",
              style: TextStyle(
                color: darkgrey,
                fontSize: 12,
                //fontWeight: FontWeight.bold
              ),),
            ),
            Flexible(
              flex: 1,
              child:Text("QTY ${snapshot.data['data']['result'][index]['product']['quantity']}",style: TextStyle(
                color: darkgrey,
                fontSize: 12,
                //fontWeight: FontWeight.bold
              ),),
            ),
          
          ],
        ),
        ],
      ),
    );
  }
}