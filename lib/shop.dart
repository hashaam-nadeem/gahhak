import 'dart:io';

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:gahak/productdetail.dart';
import 'package:gahak/shopproductdetail.dart';
import 'package:gahak/utils/Colors.dart';
import 'package:gahak/utils/drawer.dart';
import 'package:gahak/utils/models/UserModel.dart';
import 'package:gahak/utils/models/apismodel.dart';
import 'package:gahak/utils/routes.dart';
import 'package:http/http.dart'as http;
import 'dart:convert';
class Shop extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    return _Shop();
  }
}

class _Shop extends State<Shop> {
  bool products=true;
  GlobalKey<ScaffoldState> _drawerKey = GlobalKey();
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
       var body = {
        "token": "${User.userData.userResult.token}",
        "userId": "${User.userData.userResult.userInfo.id}",
        "isAvailable":"1"
        };
      //print(header);
      // var url="https://properties.kingbhai.com:9020/api/GetFeaturedProperties";
      // print(url);
      //print("${API.API_URL}${API.home}");
      http.Response response = await client.post(
        "${API.API_URL}${API.userProducts}",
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

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      key: _drawerKey,
      backgroundColor: white,
      drawer: BuyerDrawer(),
      body:SingleChildScrollView(
        child:      Container(
        width: MediaQuery.of(context).size.width,
       // height: MediaQuery.of(context).size.height,
        child: Column(
          children: [
            SizedBox(
              height: MediaQuery.of(context).size.height * .05,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                GestureDetector(
                  onTap: () {
                    _drawerKey.currentState.openDrawer();
                    //Scaffold.of(context).openDrawer();
                  },
                  child: Icon(
                    Icons.menu,
                    color: darkgrey,
                    size: 30,
                  ),
                ),
                SizedBox(
                  width: 10,
                ),
              ],
            ),
            Padding(
              padding: EdgeInsets.only(left: 10, right: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    margin: EdgeInsets.only(right: 10, top: 5),
                    width: MediaQuery.of(context).size.width * .25,
                    height: MediaQuery.of(context).size.height * .12,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      image: DecorationImage(
                        
                          image: 
                          User.userData.userResult.userInfo.profilePic!=null?
NetworkImage("${User.userData.userResult.userInfo.profilePic}")
                        :
                          ExactAssetImage("images/profile.png"),
                          fit: BoxFit.cover),
                    ),
                  ),
                  Container(
                    margin: EdgeInsets.only(top:25),
                    width: MediaQuery.of(context).size.width * .6,
                    height: MediaQuery.of(context).size.height * .15,
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Text(
                              "${User.userData.userResult.userInfo.firstName} ${User.userData.userResult.userInfo.lastName}",
                              style: TextStyle(
                                  color: darkgrey,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold),
                            )
                          ],
                        ),
                        SizedBox(
                          height: 2,
                        ),
                        Row(
                          children: [
                            Text(
                              "${User.userData.userResult.userInfo.dukanName}",
                              style: TextStyle(
                                  color: darkgrey,
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold),
                            )
                          ],
                        ),
                        SizedBox(
                          height: 2,
                        ),
                        Row(
                          children: [
                            Icon(
                              Icons.star,
                              color: darkgrey,
                            ),
                            Icon(
                              Icons.star,
                              color: darkgrey,
                            ),
                            Icon(
                              Icons.star,
                              color: darkgrey,
                            ),
                            Icon(
                              Icons.star,
                              color: darkgrey,
                            ),
                            Icon(
                              Icons.star,
                              color: darkgrey,
                            ),
                          ],
                        ),
                        SizedBox(
                          height: 2,
                        ),
                        // Row(
                        //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        //   children: [
                        //     Text(
                        //       "6 reviews",
                        //       style: TextStyle(
                        //           color: darkgrey,
                        //           fontSize: 14,
                        //           fontWeight: FontWeight.bold),
                        //     ),
                        //     Container(
                        //       width: MediaQuery.of(context).size.width * .2,
                        //       height: MediaQuery.of(context).size.height * .06,
                        //       decoration: BoxDecoration(
                        //           borderRadius:
                        //               BorderRadius.all(Radius.circular(12)),
                        //           color: pink),
                        //       child: Center(
                        //           child: Text(
                        //         "follow",
                        //         style: TextStyle(
                        //             color: darkgrey,
                        //             fontSize: 14,
                        //             fontWeight: FontWeight.bold),
                        //       )),
                        //     ),
                        //   ],
                        // ),
                   
                      ],
                    ),
                  ),
                ],
              ),
            ),
          SizedBox(
            height: 10,
          ),
          Padding(
            padding: EdgeInsets.only(left:20,right:20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  children: [
                                   Text("Products",
                       style: TextStyle(
                         color: darkgrey,
                         fontSize: 18,
                         fontWeight: FontWeight.bold
                       ),
                       ),
      SizedBox(
        height: 5,
      ),
                       Text("${User.userData.userResult.userInfo.userproducts}",
                       style: TextStyle(
                         color: darkgrey,
                         fontSize: 14,
                         fontWeight: FontWeight.bold
                       ),
                       )
      
                  ],
                ),
                Column(
                  children: [
                                   Text("Followers",
                       style: TextStyle(
                         color: darkgrey,
                         fontSize: 18,
                         fontWeight: FontWeight.bold
                       ),
                       ),
      SizedBox(
        height: 5,
      ),
                       Text("${User.userData.userResult.userInfo.followers}",
                       style: TextStyle(
                         color: darkgrey,
                         fontSize: 14,
                         fontWeight: FontWeight.bold
                       ),
                       )
      
                  ],
                ),
              Column(
                  children: [
                                   Text("Following",
                       style: TextStyle(
                         color: darkgrey,
                         fontSize: 18,
                         fontWeight: FontWeight.bold
                       ),
                       ),
      SizedBox(
        height: 5,
      ),
                       Text("${User.userData.userResult.userInfo.following}",
                       style: TextStyle(
                         color: darkgrey,
                         fontSize: 14,
                         fontWeight: FontWeight.bold
                       ),
                       )
      
                  ],
                ),
              
              ],
            ),
          ),
          SizedBox(
            height: 10,
          ),
              Row(
             mainAxisAlignment: MainAxisAlignment.center,
             children: [
               Container(
                 margin: EdgeInsets.only(top:5),
                // padding: EdgeInsets.only(left:12),
                    width: MediaQuery.of(context).size.width,
          height: MediaQuery.of(context).size.height*.8,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.all(Radius.circular(12)),
            boxShadow: [
              BoxShadow(
                color: grey,
                spreadRadius: 0.2
              )
            ],
            color: white
          ),
          child: Column(
            children: [
              SizedBox(
                height: 15,
              ),
              Row(
                children: [
                  SizedBox(
                    width: MediaQuery.of(context).size.width*.15,
                  ),
                  GestureDetector(
                    onTap: ()
                    {
                      setState(() {
                        products=true;
                      });
                    },
                    child: Column(
                      children: [
                        Text("SELLING",style: TextStyle(
                          color: darkgrey,
                          fontSize: 18,
                          fontWeight: FontWeight.bold
                        ),),
                        Container(
                          width: MediaQuery.of(context).size.width*.25,
                          height: 2,
                          color: products==false?white:darkgrey,
                        ),
                      ],
                    ),
                  ),
               SizedBox(
                    width: MediaQuery.of(context).size.width*.03,
                  ),
                         GestureDetector(
                    onTap: ()
                    {
                      setState(() {
                        products=false;
                      });
                    },
                    child: Column(
                      children: [
                        Text("SOLD",style: TextStyle(
                          color: darkgrey,
                          fontSize: 18,
                          fontWeight: FontWeight.bold
                        ),),
                        Container(
                          width: MediaQuery.of(context).size.width*.25,
                          height: 2,
                          color: products==true?white:darkgrey,
                        ),
                      ],
                    ),
                  ),
           
                ],
              ),
            SizedBox(
                height: 5,
              ),
               ProductsItems()
              // products==true?
              // ProductsItems()
              // :ProductsItems()
            ],
          ),
               ),
             ],
           ),
       
          ],
        ),
      ),
  
      )
    );
  }
    Widget SellerItems()
  {
    return Expanded(
      child:  ListView.builder(
                    itemBuilder: (context, int index) {
                      return productsList(index);
                    },
                   // scrollDirection: Axis.horizontal,
                    itemCount: 10,
                  ),
    );
  }
  Widget ProductsItems()
  {
    return  FutureBuilder(
      
      future: getProjects(),
      
      builder: (context,snapshot)
    {
      if(snapshot.hasData)
      {
        return     Container(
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
    });     
  
  }
  Widget productsList(int index) {
    return GestureDetector(
      onTap: () {},
      child: Container(
        margin: EdgeInsets.all(5),
        //padding: EdgeInsets.all(5),
        width: MediaQuery.of(context).size.width*.8,
        height: MediaQuery.of(context).size.height * .45,
        decoration: BoxDecoration(
          color: white,
          borderRadius: BorderRadius.all(Radius.circular(12)),
          boxShadow: [BoxShadow(color: grey, spreadRadius: 0.3)],
        ),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Container(
                      width: 30,
                      height: 30,
                      decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          image: DecorationImage(
                              image: ExactAssetImage("images/profile.png"),
                              fit: BoxFit.cover)),
                    ),
                    Container(
                      margin: EdgeInsets.only(left: 5),
                      width: MediaQuery.of(context).size.width * .45,
                      height: MediaQuery.of(context).size.height * .05,
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Flexible(
                                child: Text(
                                  "Siddiqi salma",
                                  overflow: TextOverflow.ellipsis,
                                  maxLines: 1,
                                  style: TextStyle(color: black, fontSize: 14),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(
                            height: 2,
                          ),
                          Row(
                            children: [
                              Flexible(
                                child: Text(
                                  "Lahore, Pakistan | Featured",
                                  overflow: TextOverflow.ellipsis,
                                  maxLines: 1,
                                  style:
                                      TextStyle(color: darkgrey, fontSize: 12),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                GestureDetector(
                  onTap: () {},
                  child: Icon(
                    Icons.more_vert,
                    color: black,
                  ),
                ),
              ],
            ),
         Row(
           mainAxisAlignment: MainAxisAlignment.center,
           children: [
             Container(
               width: MediaQuery.of(context).size.width*.95,
               height:MediaQuery.of(context).size.height*.33,
               child: Column(
                 children: [
                   Row(
                     mainAxisAlignment: MainAxisAlignment.center,
                     children: [
                       Image.asset("images/mainpic.jpg",
                       width: MediaQuery.of(context).size.width*.95,
               height:MediaQuery.of(context).size.height*.2,
               fit: BoxFit.cover,
                       ),
                     ],
                   ),
                   SizedBox(
                     height: 5,
                   ),
                   Row(
                     mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                     children: [
                       Image.asset("images/1.jpg",
                       width: MediaQuery.of(context).size.width*.3,
               height:MediaQuery.of(context).size.height*.12,
               fit: BoxFit.cover,
                       ),
                       Image.asset("images/2.jpg",
                       width: MediaQuery.of(context).size.width*.3,
               height:MediaQuery.of(context).size.height*.12,
               fit: BoxFit.cover,
                       ),
                       Image.asset("images/3.jpg",
                       width: MediaQuery.of(context).size.width*.3,
               height:MediaQuery.of(context).size.height*.12,
               fit: BoxFit.cover,
                       ),
                     ],
                   ),
                 ],
               ),
             ),
           ],
         ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            GestureDetector(
              onTap: ()
              {

              },
              child: Container(
                margin: EdgeInsets.only(top:5),
                width: MediaQuery.of(context).size.width*.65,
                height: MediaQuery.of(context).size.height*.05,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.all(Radius.circular(12)),
                  color: pink
                ),
                child: Center(
                  child: Text("Follow",style: TextStyle(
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
        });
         AppRoutes.push(context, Shopproductdetail());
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
