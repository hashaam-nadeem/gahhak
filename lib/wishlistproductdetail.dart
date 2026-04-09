import 'dart:io';


import 'package:carousel_slider/carousel_slider.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:gahak/picturedialog.dart';
import 'package:gahak/utils/AppBars.dart';
import 'package:gahak/utils/Colors.dart';
import 'package:gahak/utils/models/UserModel.dart';
import 'package:gahak/utils/models/apismodel.dart';
import 'package:gahak/utils/routes.dart';
import 'package:http/http.dart' as http;
import 'package:progress_dialog/progress_dialog.dart';
import 'dart:convert';
import 'comments.dart';
import 'likes.dart';
class WishListproductdetail extends StatefulWidget
{
  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    return _productdetail();
  }
  
}
class _productdetail extends State<WishListproductdetail>
{
  ProgressDialog pr;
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
        // "isAvailable":"1"
        };
      //print(header);
      // var url="https://properties.kingbhai.com:9020/api/GetFeaturedProperties";
      // print(url);
      //print("${API.API_URL}${API.home}");
      http.Response response = await client.post(
        "${API.API_URL}${API.WishlistProducts}",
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
  addtoCart() async {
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
        "userId": "${User.userData.userResult.userInfo.id}",
        "productId": "${User.userData.productId}",
        "quantity":"1"
      };
      print(body);
      http.Response response = await client.post(
        "${API.API_URL}${API.addCart}",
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
      appBar: UpperBar(barName:"Product Detail",),
      body: SingleChildScrollView(
        child:     Container(
        width: MediaQuery.of(context).size.width,
      //  height: MediaQuery.of(context).size.height,
        child: Column(children: [
        
          FutureBuilder(
            future: getProjects(),
            builder: (context,snapshot)
          {
            if(snapshot.hasData)
            {
              return productsList(snapshot);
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
          })
        ],),
      ),
  
      ),
    );
  }
    Widget productsList(AsyncSnapshot snapshot) {
    return GestureDetector(
      onTap: () {},
      child: Container(
        margin: EdgeInsets.all(5),
        //padding: EdgeInsets.all(5),
        width: MediaQuery.of(context).size.width,
       // height: MediaQuery.of(context).size.height * .45,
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
                      margin: EdgeInsets.only(left:5),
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
                            "${snapshot.data['data']['result'][User.userData.index]['user']['firstName']} ${snapshot.data['data']['result'][User.userData.index]['user']['lastName']}",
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
                                    "${snapshot.data['data']['result'][User.userData.index]['user']['city']} ${snapshot.data['data']['result'][User.userData.index]['user']['country']}",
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
        snapshot.data['data']['result'][User.userData.index]['image_product'].length!=0
                ? Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(
                          height: MediaQuery.of(context).size.height*.4,
                          width:MediaQuery.of(context).size.width*.95,
                          child: CarouselSlider.builder(
                          //   aspectRatio: 16 / 9,
                          //  viewportFraction: 1.0,
                            
                          //  enableInfiniteScroll: false,
                            itemCount:  snapshot
                                .data['data']['result'][User.userData.index]
                                    ['image_product']
                                .length,
                                
                          //  enlargeCenterPage: true,
                          //  height: MediaQuery.of(context).size.height * .4,
                            itemBuilder:
                                (BuildContext context, int itemIndex) =>
                                    Container(
                              child: GestureDetector(
                                onTap: ()
                                {
                                      showDialog(
                              context: context,
                              builder: (BuildContext context) => Dialog(
                                  backgroundColor: Colors.transparent,
                                  child: PictureDialog( "${snapshot.data['data']['result'][User.userData.index]['image_product'][itemIndex]['image']}",)));
                              
                                },
                                child: Image.network(
                                "${snapshot.data['data']['result'][User.userData.index]['image_product'][itemIndex]['image']}",
                                width: MediaQuery.of(context).size.width,
                                height: MediaQuery.of(context).size.height * .3,
                                fit: BoxFit.fitHeight,
                              ),
                              )
                            ), 
                            options: CarouselOptions(
                              enableInfiniteScroll: true,
                              height: MediaQuery.of(context).size.height * .4,
                              enlargeCenterPage: true,
                              viewportFraction: 1.0
                            ),
                          )),
                      // SizedBox(
                      //     height: 200.0,
                      //     width: 350.0,
                      //     child:
                          
                      //     //  CarouselSlider.builder(
                      //     //   //aspectRatio: 16 / 9,
                      //     //   viewportFraction: 1.0,
                            
                      //     //   enableInfiniteScroll: false,
                      //     //   itemCount: snapshot
                      //     //       .data['data']['result'][User.userData.index]
                      //     //           ['image_product']
                      //     //       .length,
                      //     //   enlargeCenterPage: true,
                      //     //   height: MediaQuery.of(context).size.height * .4,
                      //     //   itemBuilder:
                      //     //       (BuildContext context, int itemIndex) =>
                      //     //           Container(
                      //     //     child: Image.network(
                      //     //       "${snapshot.data['data']['result'][User.userData.index]['image_product'][itemIndex]['image']}",
                      //     //       width: MediaQuery.of(context).size.width,
                      //     //       height: MediaQuery.of(context).size.height * .3,
                      //     //       fit: BoxFit.contain,
                      //     //     ),
                      //     //   ),
                      //     // )),
                      
                      // // Container(
                      // //   width: MediaQuery.of(context).size.width * .95,
                      // //   height: MediaQuery.of(context).size.height * .33,
                      // //   child: Column(
                      // //     children: [
                      // //       Row(
                      // //         mainAxisAlignment: MainAxisAlignment.center,
                      // //         children: [
                      // //        //   snapshot.data['data']['userResult'][index]['image_product'].toString().length?
                      // //          Image.asset(
                      // //             "images/mainpic.jpg",
                      // //             width: MediaQuery.of(context).size.width * .95,
                      // //             height: MediaQuery.of(context).size.height * .2,
                      // //             fit: BoxFit.cover,
                      // //           )
                      // //          // :Image.network("${snapshot.data['data']['userResult'][index]['image_product'][0]}")
                      // //           ,
                      // //         ],
                      // //       ),
                      // //       SizedBox(
                      // //         height: 5,
                      // //       ),
                      // //       Row(
                      // //         mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      // //         children: [
                      // //           Image.asset(
                      // //             "images/1.jpg",
                      // //             width: MediaQuery.of(context).size.width * .3,
                      // //             height: MediaQuery.of(context).size.height * .12,
                      // //             fit: BoxFit.cover,
                      // //           ),
                      // //           Image.asset(
                      // //             "images/2.jpg",
                      // //             width: MediaQuery.of(context).size.width * .3,
                      // //             height: MediaQuery.of(context).size.height * .12,
                      // //             fit: BoxFit.cover,
                      // //           ),
                      // //           Image.asset(
                      // //             "images/3.jpg",
                      // //             width: MediaQuery.of(context).size.width * .3,
                      // //             height: MediaQuery.of(context).size.height * .12,
                      // //             fit: BoxFit.cover,
                      // //           ),
                      // //         ],
                      // //       ),
                      
                      //  ),

               
                    ],
                  )
                : 
                Image.asset(
                    "images/mainpic.jpg",
                    width: MediaQuery.of(context).size.width * .95,
                    height: MediaQuery.of(context).size.height * .3,
                    fit: BoxFit.cover,
                  ),
      //    SizedBox(
      //      height: 8,
      //    ),
      //   Row(
      //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
      //     children: [
      //  Row(
      //    children: [
      //           GestureDetector(
      //         onTap: ()
      //         {
      //           //AppRoutes.push(context, Likes());
      //         },
      //         child: Image.asset("images/Like.png",
      //         width:MediaQuery.of(context).size.width*.12,
      //         height:MediaQuery.of(context).size.height*.04
      //         )
      //       ),
      //       GestureDetector(
      //         onTap: ()
      //         {
      //           AppRoutes.push(context, Comments());
      //         },
      //         child: Image.asset("images/comment.png",
      //         width:MediaQuery.of(context).size.width*.12,
      //         height:MediaQuery.of(context).size.height*.04
      //         )
      //       ),
      //       GestureDetector(
      //         onTap: ()
      //         {

      //         },
      //         child: Image.asset("images/forward.png",
      //         width:MediaQuery.of(context).size.width*.12,
      //         height:MediaQuery.of(context).size.height*.04
      //         )
      //       ),
       
      //    ],
      //  ),  
      //  SizedBox(
      //    height: 5,
      //  ),
      //  Row(
      //    children: [
      //       GestureDetector(
      //         onTap: ()
      //         {

      //         },
      //         child: Image.asset("images/message.png",
      //         width:MediaQuery.of(context).size.width*.12,
      //         height:MediaQuery.of(context).size.height*.04
      //         )
      //       ),
      //        GestureDetector(
      //         onTap: ()
      //         {

      //         },
      //         child: Image.asset("images/save.png",
      //         width:MediaQuery.of(context).size.width*.12,
      //         height:MediaQuery.of(context).size.height*.04
      //         )
      //       ),
      //    ],
      //  ),
      //     ],
      //   ),
     
        SizedBox(
          height: 8,
        ),
        Row(
          children: [
            SizedBox(
              width: 8,
            ),
             Flexible(child: Text("${snapshot.data['data']['result'][User.userData.index]['product']['productTitle']}",style:TextStyle(
              color:darkgrey,
              fontSize:16,
              fontWeight:FontWeight.bold
            ))),
          ],
        ),
        Row(
          children: [
           
            SizedBox(
              width: 8,
            ),
             Flexible(child:
              Text("${snapshot.data['data']['result'][User.userData.index]['product']['description']}",
              style:TextStyle(
              color:darkgrey,
              fontSize:16,
             
            ))),
          ],
        ),
        SizedBox(
          height: 8,
        ),
      Padding(
        padding: EdgeInsets.only(left:5,right:5),
        child:   Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text("Price",style:TextStyle(
              color:darkgrey,
              fontSize:17,
              fontWeight:FontWeight.bold
            )),
            Row(
              children: [
                Image.asset("images/price tag.png",width:20,height:20),
            SizedBox(
              width: 5,
            ),
 Text("PKR ${snapshot.data['data']['result'][User.userData.index]['product']['price']}",style:TextStyle(
              color:pink,
              fontSize:17,
              fontWeight:FontWeight.bold
            )),
            SizedBox(
              width: 5,
            ),
              ],
            ),
          ],

        ),
      
      ),
        SizedBox(
          height: 8,
        ),
      Padding(
        padding: EdgeInsets.only(left:5,right:5),
        child:   Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text("Brand",style:TextStyle(
              color:darkgrey,
              fontSize:17,
              fontWeight:FontWeight.bold
            )),
            Row(
              children: [
              //  Image.asset("images/price tag.png",width:20,height:20),
            SizedBox(
              width: 5,
            ),
 Text("${snapshot.data['data']['result'][User.userData.index]['product']['brand']}",style:TextStyle(
              color:pink,
              fontSize:17,
              fontWeight:FontWeight.bold
            )),
            SizedBox(
              width: 5,
            ),
              ],
            ),
          ],

        ),
      
      ),
      
        SizedBox(
          height: 8,
        ),
      Padding(
        padding: EdgeInsets.only(left:5,right:5),
        child:   Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text("Condition",style:TextStyle(
              color:darkgrey,
              fontSize:17,
              fontWeight:FontWeight.bold
            )),
            Row(
              children: [
            //    Image.asset("images/price tag.png",width:20,height:20),
            SizedBox(
              width: 5,
            ),
 Text("${snapshot.data['data']['result'][User.userData.index]['product']['productCondition']}",style:TextStyle(
              color:pink,
              fontSize:17,
              fontWeight:FontWeight.bold
            )),
            SizedBox(
              width: 5,
            ),
              ],
            ),
          ],

        ),
      
      ),
      
      SizedBox(
        height: 8,
      ),
      Column(
        children: [
          Padding(
              padding: EdgeInsets.only(left: 10, right: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    margin: EdgeInsets.only(right: 5, top: 5),
                    width: MediaQuery.of(context).size.width * .17,
                    height: MediaQuery.of(context).size.height * .1,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      image: DecorationImage(
                          image: 
                          snapshot.data['data']['result'][User.userData.index]['user']['thumbnail']!=null?
NetworkImage("${snapshot.data['data']['result'][User.userData.index]['user']['thumbnail']}")
                        :
                          ExactAssetImage("images/profile.png"),
                          fit: BoxFit.cover),
                    ),
                  ),
                  Container(
                    margin: EdgeInsets.only(top:25),
                    width: MediaQuery.of(context).size.width * .6,
                    //height: MediaQuery.of(context).size.height * .1,
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Text(
                              "${snapshot.data['data']['result'][User.userData.index]['user']['firstName']} ${snapshot.data['data']['result'][User.userData.index]['user']['lastName']}",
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
                              "${snapshot.data['data']['result'][User.userData.index]['user']['dukanName']}",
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
                    
                      ],
                    ),
                  ),
          
                ],
              ),
            ),
                      SizedBox(
                          height: 2,
                        ),
                       Padding(
                         padding: EdgeInsets.only(left:8,right:8),
                         child:  Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "reviews",
                              style: TextStyle(
                                  color: darkgrey,
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold),
                            ),
                             Text(
                              "25",
                              style: TextStyle(
                                  color: darkgrey,
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold),
                            ),
                            
                          ],
                        ),
                       ),
                  
                SizedBox(
                          height: 2,
                        ),
                 Padding(
                   padding: EdgeInsets.only(left:8,right:8),
                   child:        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "Selling",
                              style: TextStyle(
                                  color: darkgrey,
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold),
                            ),
                             Text(
                              "09",
                              style: TextStyle(
                                  color: darkgrey,
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold),
                            ),
                            
                          ],
                        ),
                 
                 ), 
           Row(
       mainAxisAlignment: MainAxisAlignment.center,
       children: [
        GestureDetector(
          onTap: ()
          {
            addtoCart();
          },
          child:  Container(
           margin: EdgeInsets.only(top:10,bottom:10),
                              width: MediaQuery.of(context).size.width * .8,
                              height: MediaQuery.of(context).size.height * .06,
                              decoration: BoxDecoration(
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(12)),
                                  color: pink),
                              child: Center(
                                  child: Text(
                                "Add to Cart",
                                style: TextStyle(
                                    color: white,
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold),
                              )),
                            ),
        ),
       ],
     ),
  
        ],
      ),

         ],
        ),
      ),
    );
  }

}