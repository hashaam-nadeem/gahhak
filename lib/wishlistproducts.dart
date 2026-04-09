
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:gahak/comments.dart';
import 'package:gahak/productdetail.dart';
import 'package:gahak/shopproductdetail.dart';
import 'package:gahak/utils/AppBars.dart';
import 'package:gahak/utils/Colors.dart';
import 'package:gahak/utils/models/UserModel.dart';
import 'package:gahak/utils/routes.dart';
import 'package:gahak/wishlistproductdetail.dart';
import 'package:http/http.dart'as http;
import 'dart:io';
import 'package:gahak/utils/models/apismodel.dart';
import 'likes.dart';
import 'dart:convert';
class WishProducts extends StatefulWidget
{
  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    return _WishProducts();
  }
  
}
class _WishProducts extends State<WishProducts>
{

    Future getProjects() async {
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
      //  print("${API.API_URL}${API.home}");
      var body={
        "token":"${User.userData.userResult.token}",
        "userId":"${User.userData.userResult.userInfo.id}"
      };
      http.Response response = await client.post(
        "${API.API_URL}${API.WishlistProducts}",
        body: body,
      );
      // print(response);
      // print(response.statusCode);
      print(json.decode(response.body));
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

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      appBar: UpperBar(barName:"WishList",),
      body: Container(
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
        child:    FutureBuilder(
              future: getProjects(),
              builder: (context,snapshot)
              {
                if(snapshot.hasData)
                {
              return Container(
                margin: EdgeInsets.only(left: 10,right: 10,top: 10,bottom: 10),
                width: MediaQuery.of(context).size.width,
                height: MediaQuery.of(context).size.height*.5,
                child: GridView.builder(
                  physics: BouncingScrollPhysics(),
                  itemCount: snapshot.data['data']['result'].length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      mainAxisSpacing: 10,
                      crossAxisSpacing: 10,
                      childAspectRatio: 0.9),
                  // Generate 100 widgets that display their index in the List.
                  itemBuilder: (BuildContext context, int index) {
                    return Items(index,snapshot);
                  },
                )
            ); 
                }
                else {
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
         
      ),
    );
  }
  Widget Items(int index,AsyncSnapshot snapshot )
  {
    return GestureDetector(
      onTap: ()
      {
        setState(() {
          User.userData.index=index;
          User.userData.productId =
              snapshot.data['data']['result'][index]['product']['id'];
        });
         AppRoutes.push(context, WishListproductdetail());
      },
      child:
       Container(
        margin: EdgeInsets.only(top:8),
        width: MediaQuery.of(context).size.width*.3,
        height: MediaQuery.of(context).size.height*.12,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: 
      //      snapshot.data['data']['userResult'][index]['image']!=null?
        //    NetworkImage("${snapshot.data['data']['userResult'][index]['image']}")
          //  :
          snapshot.data['data']['result'][index]['image_product'][0]['image'].toString().isNotEmpty?
              NetworkImage("${snapshot.data['data']['result'][index]['image_product'][0]['image']}")
              :
            ExactAssetImage(
              
              "images/1.jpg"
              //:"images/TRUE-STORY-Elite-orienteering-shirt-Men-Deep-BLUE-800x800.jpg"
              ),
            fit: BoxFit.cover
          )
        ),
      ),
    );
  }

}