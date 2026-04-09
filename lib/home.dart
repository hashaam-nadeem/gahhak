import 'dart:io';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:gahak/post.dart';
import 'package:gahak/productdetail.dart';
import 'package:gahak/shop.dart';
import 'package:gahak/storyview.dart';
import 'package:gahak/utils/Colors.dart';
import 'package:gahak/utils/drawer.dart';
import 'package:gahak/utils/imagepickerhandler.dart';
import 'package:gahak/utils/models/UserModel.dart';
import 'package:gahak/utils/models/apismodel.dart';
import 'package:gahak/utils/routes.dart';
import 'package:http/http.dart' as http;
import 'package:pinch_zoom/pinch_zoom.dart';
import 'package:progress_dialog/progress_dialog.dart';
import 'dart:convert';
import 'addstory.dart';
import 'cart.dart';
import 'comments.dart';
import 'dukandetail.dart';
import 'explore.dart';
import 'likes.dart';
import 'loginsignup.dart';
import 'notification.dart';
import 'package:pinch_zoom_image_last/pinch_zoom_image_last.dart';

class Home extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    return _Home();
  }
}

class _Home extends State<Home> {
  List<String> imageList = List<String>();
  PageController _controller = new PageController();
  int currentIndex = 0;
  AnimationController controller;

  ImagePickerHandler imagePickerHandler;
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
      //  var header = {
      //   "Authorization": AuthenticationUser.getbasicauth(),
      // };
      //print(header);
      // var url="https://properties.kingbhai.com:9020/api/GetFeaturedProperties";
      // print(url);
      //  print("${API.API_URL}${API.home}");
      http.Response response = await client.post(
        "${API.API_URL}${API.home}",
        // headers: header,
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

  Future getStories() async {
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
      http.Response response = await client.post(
        "${API.API_URL}${API.storiesList}",
        // headers: header,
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
  void initState() {
    // TODO: implement initState
    super.initState();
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
    return Scaffold(
    //  drawer: BuyerDrawer(),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        type: BottomNavigationBarType.fixed,
        backgroundColor: white,
        //  selectedIconTheme: IconThemeData(color: pink, size: 60),
        showUnselectedLabels: true,
        selectedItemColor: skyblue,
        unselectedItemColor: black,
        iconSize: 6,
        selectedFontSize: 0,
        //selectedIconTheme: ,
        onTap: (index) {
          if (index == 2) {
            if (User.userData.userResult == null) {
              AppRoutes.push(context, Login());
              // Fluttertoast.showToast(
              //     msg: "please login first",
              //     textColor: Colors.white,
              //     gravity: ToastGravity.CENTER,
              //     backgroundColor: Colors.blue);
            } else if (User.userData.userResult.userInfo.isdukan == "0") {
              Fluttertoast.showToast(
                  msg: "please create dukan first",
                  textColor: Colors.white,
                  gravity: ToastGravity.CENTER,
                  backgroundColor: Colors.blue);
            } else if (User.userData.userResult.userInfo.isdukan == "1") {
              setState(() {
                currentIndex = index;
                _controller.animateToPage(currentIndex,
                    duration: Duration(milliseconds: 10), curve: Curves.ease);
              });
            }
          } else if (index == 4) {
            if (User.userData.userResult == null) {
              AppRoutes.push(context, Login());
              // Fluttertoast.showToast(
              //     msg: "please login first",
              //     textColor: Colors.white,
              //     gravity: ToastGravity.CENTER,
              //     backgroundColor: Colors.blue);
            } else {
              setState(() {
                currentIndex = index;
                _controller.animateToPage(currentIndex,
                    duration: Duration(milliseconds: 10), curve: Curves.ease);
              });
            }
          } else {
            setState(() {
              currentIndex = index;
              _controller.animateToPage(currentIndex,
                  duration: Duration(milliseconds: 10), curve: Curves.ease);
            });
          }
        }, // this will be set when a new tab is tapped
        items: [
          BottomNavigationBarItem(
            backgroundColor: grey,
            icon: Image.asset(
              "images/Gahhak logo.png",
              width: MediaQuery.of(context).size.width * .08,
              height: MediaQuery.of(context).size.height * .04,
              color: currentIndex == 0 ? pink : black,
            ),
            title: new Text(''),
          ),
          BottomNavigationBarItem(
            backgroundColor: grey,
            icon: Image.asset(
              "images/bookstore.png",
              width: MediaQuery.of(context).size.width * .08,
              height: MediaQuery.of(context).size.height * .04,
              color: currentIndex == 1 ? pink : black,
            ),
            title: new Text(''),
          ),
          BottomNavigationBarItem(
            backgroundColor: grey,
            icon: Image.asset(
              "images/Cam.png",
              width: MediaQuery.of(context).size.width * .08,
              height: MediaQuery.of(context).size.height * .04,
              color: currentIndex == 2 ? pink : black,
            ),
            title: new Text(''),
          ),
          BottomNavigationBarItem(
            backgroundColor: grey,
            icon: Image.asset(
              "images/bell.png",
              width: MediaQuery.of(context).size.width * .08,
              height: MediaQuery.of(context).size.height * .04,
              color: currentIndex == 3 ? pink : black,
            ),
            title: new Text(''),
          ),
          BottomNavigationBarItem(
            backgroundColor: grey,
            icon: Image.asset(
              "images/store.png",
              width: MediaQuery.of(context).size.width * .08,
              height: MediaQuery.of(context).size.height * .04,
              color: currentIndex == 4 ? pink : black,
            ),
            title: new Text(''),
          ),
        ],
      ),
      body: PageView(
        // physics: NeverScrollableScrollPhysics(),
        controller: _controller,
        //allowImplicitScrolling: false,
        onPageChanged: (value) {
          setState(() {
            currentIndex = value;
          });
        },
        children: <Widget>[
          homepages(),
          Explore(),
          PostProduct(),
          notification(),
          User.userData.userResult == null
              ? dukandetail()
              : User.userData.userResult.userInfo.isdukan == "0"
                  ? dukandetail()
                  : User.userData.userResult.userInfo.isdukan == "1"
                      ? Shop()
                      : dukandetail()
          //   request(),
          // projects(), moderate(),settings()
        ],
      ),
    );
  }

  Widget homepages() {
    return Container(
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
        child: FutureBuilder(
            future: getProjects(),
            builder: (context, snapshot) {
              if (snapshot.hasData) {
                imageList.clear();

                return CustomScrollView(
                  slivers: <Widget>[
                    SliverAppBar(
                      backgroundColor: white,
                      floating: false,
                      pinned: true,
                      expandedHeight: MediaQuery.of(context).size.height * .4,
                      flexibleSpace: FlexibleSpaceBar(
                        background: upperpart(snapshot),
                      ),
                    ),
                    SliverList(
                        delegate:
                            SliverChildBuilderDelegate((context, int index) {
                      //  imageList.clear();

                      //  for(int i=0;i<snapshot.data['data']['userResult'][index]['image_product'].length;i++)
                      //  {
                      //                     imageList.add("${snapshot.data['data']['userResult'][index]['image_product'][i]['images']}");

                      //  }
                      snapshot.data['data']['userResult'][index]
                                  ['image_product'] !=
                              null
                          ? print("hello")
                          : print(snapshot.data['data']['userResult'][index]
                              ['image_product'][1]['image']);
                      return productsList(snapshot, index);
                    }, childCount: snapshot.data['data']['userResult'].length)),
                  ],
                );
              } else {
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
            }));
  }

  Widget upperpart(AsyncSnapshot snapshot) {
    return Column(
      children: [
        Container(
          padding: EdgeInsets.only(left: 8, right: 8),
          margin: EdgeInsets.only(top: 25),
          width: MediaQuery.of(context).size.width,
          height: MediaQuery.of(context).size.height * .1,
          color: white,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      GestureDetector(
                          onTap: () {
                        //    Scaffold.of(context).openDrawer();
                          },
                          child: Icon(
                            Icons.menu,
                            color: Colors.transparent,
                            size: 10,
                          )),
                          Image.asset("images/Gahhak logo png.png",
                      width: MediaQuery.of(context).size.width * .32,
                      height: MediaQuery.of(context).size.height * .07),
                    ],
                  ),
                  
                  Row(
                    children: [
                      Image.asset("images/search.png",
                          width: MediaQuery.of(context).size.width * .08,
                          height: MediaQuery.of(context).size.height * .04),
                      SizedBox(
                        width: 5,
                      ),
                      GestureDetector(
                        onTap: () {
                          AppRoutes.push(context, Cart());
                        },
                        child: Image.asset("images/118096.png",
                            width: MediaQuery.of(context).size.width * .08,
                            height: MediaQuery.of(context).size.height * .04),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
        SizedBox(
          height: 10,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            GestureDetector(
                onTap: () {
                  AppRoutes.push(context, AddStory());
                },
                child: Icon(
                  Icons.add,
                  color: pink,
                  size: 35,
                )),
            SizedBox(
              width: 20,
            ),
          ],
        ),
        SizedBox(
          height: 10,
        ),
        Row(
          children: [
            FutureBuilder(
                future: getStories(),
                builder: (context, snapshot) {
                  if (snapshot.hasData) {
                    return snapshot.data['data']['result'].length != 0
                        ? Container(
                            padding: EdgeInsets.only(left: 8, right: 8),
                            width: MediaQuery.of(context).size.width,
                            height: MediaQuery.of(context).size.height * .2,
                            child: ListView.builder(
                                itemBuilder: (context, int index) {
                                  return storiesList(snapshot, index);
                                },
                                scrollDirection: Axis.horizontal,
                                itemCount:
                                    snapshot.data['data']['result'].length),
                          )
                        : Container(
                            height: 5,
                          );
                  } else {
                    return Container(
                      width: MediaQuery.of(context).size.width,
                      height: MediaQuery.of(context).size.height * .2,
                      child: Center(
                          child: Image.asset(
                        "images/unnamed.gif",
                        width: MediaQuery.of(context).size.width * .5,
                        height: MediaQuery.of(context).size.height * .1,
                      )),
                    );
                  }
                })
          ],
        ),
      ],
    );
  }

  Widget homes() {
    return Container(
      width: MediaQuery.of(context).size.width,
      height: MediaQuery.of(context).size.height,
      child: Column(
        children: [
          SizedBox(
            height: MediaQuery.of(context).size.height * .05,
          ),

          // Row(
          //   mainAxisAlignment: MainAxisAlignment.center,
          //   children: [
          //     Container(
          //       padding: EdgeInsets.only(left: 5, right: 5),
          //       width: MediaQuery.of(context).size.width,
          //       height: MediaQuery.of(context).size.height * .1,
          //       color: white,
          //       child: Column(
          //         mainAxisAlignment: MainAxisAlignment.center,
          //         children: [
          //           Row(
          //             mainAxisAlignment: MainAxisAlignment.spaceBetween,
          //             children: [
          //               Row(
          //                 children: [
          //                   Icon(Icons.menu,color: pink,size:30,)
          //                 ],
          //               ),
          //               Image.asset("images/Gahhak logo png.png",
          //                   width: MediaQuery.of(context).size.width * .32,
          //                   height: MediaQuery.of(context).size.height * .07),
          //               Row(
          //                 children: [
          //                   Image.asset("images/search.png",
          //                       width:
          //                           MediaQuery.of(context).size.width * .08,
          //                       height:
          //                           MediaQuery.of(context).size.height * .04),
          //                   SizedBox(
          //                     width: 5,
          //                   ),
          //                   Image.asset("images/118096.png",
          //                       width:
          //                           MediaQuery.of(context).size.width * .08,
          //                       height:
          //                           MediaQuery.of(context).size.height * .04),
          //                 ],
          //               ),
          //             ],
          //           ),
          //         ],
          //       ),
          //     )
          //   ],
          // ),

          SizedBox(
            height: 10,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              GestureDetector(
                  onTap: () {},
                  child: Icon(
                    Icons.add,
                    color: pink,
                  )),
              SizedBox(
                width: 20,
              ),
            ],
          ),
          SizedBox(
            height: 10,
          ),
          Row(
            children: [
              Container(
                padding: EdgeInsets.only(left: 8, right: 8),
                width: MediaQuery.of(context).size.width,
                height: MediaQuery.of(context).size.height * .2,
                child: ListView.builder(
                  itemBuilder: (context, int index) {
                    //   return storiesList(index);
                  },
                  scrollDirection: Axis.horizontal,
                  itemCount: 10,
                ),
              ),
            ],
          ),
          Expanded(
            child: Container(
              //padding: EdgeInsets.all(8),
              child: ListView.builder(
                  itemBuilder: (context, int index) {
                    //    return productsList();
                  },
                  itemCount: 10),
            ),
          )
        ],
      ),
    );
  }

  Widget storiesList(AsyncSnapshot snapshot, int index) {
    return GestureDetector(
      onTap: () {
        if (snapshot.data['data']['result'][index]['story'] != null) {
          setState(() {
            User.userData.storyImage =
                snapshot.data['data']['result'][index]['story'];
          });
        } else {
          User.userData.storyImage =
              "https://media.giphy.com/media/5GoVLqeAOo6PK/giphy.gif";
        }
        AppRoutes.push(context, storyview());
      },
      child: Container(
        margin: EdgeInsets.only(left: 10, right: 10),
        padding: EdgeInsets.only(bottom: 10, left: 10, right: 10),
        width: MediaQuery.of(context).size.width * .27,
        height: MediaQuery.of(context).size.height * .18,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.all(Radius.circular(12)),
          image: DecorationImage(
              image: snapshot.data['data']['result'][index]['story'] != null
                  ? NetworkImage(
                      snapshot.data['data']['result'][index]['story'])
                  : ExactAssetImage("images/A1390718.jpg"),
              colorFilter: new ColorFilter.mode(
                  black.withOpacity(0.2), BlendMode.darken),
              fit: BoxFit.cover),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Row(
              children: [
                Container(
                  margin: EdgeInsets.only(right: 5),
                  width: 25,
                  height: 25,
                  decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      image: DecorationImage(
                        image: ExactAssetImage("images/profile.png"),
                        fit: BoxFit.cover,
                      )),
                ),
                Flexible(
                  child: Text(
                    "",
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                    style: TextStyle(color: white, fontSize: 15),
                  ),
                )
              ],
            ),
            Row(
              children: [
                Flexible(
                  child: Text(
                    "${snapshot.data['data']['result'][index]['description']}",
                    overflow: TextOverflow.ellipsis,
                    maxLines: 3,
                    style: TextStyle(color: white, fontSize: 14),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  wishlistProduct(var productId) async {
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
        "productId": "$productId",
      };
      print(body);
      http.Response response = await client.post(
        "${API.API_URL}${API.addtowishlist}",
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

  likeproduct(var productId) async {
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
        "productId": "$productId",
      };
      print(body);
      http.Response response = await client.post(
        "${API.API_URL}${API.likeProduct}",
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

  Widget productsList(AsyncSnapshot snapshot, int index) {
    return GestureDetector(
      onDoubleTap: () {
        // if (User.userData.userResult != null) {
        //   print(snapshot.data['data']['userResult'][index]['product']['id']);
        //   likeproduct(
        //       snapshot.data['data']['userResult'][index]['product']['id']);
        // } else {
        //   Fluttertoast.showToast(
        //       msg: "please login first",
        //       textColor: Colors.white,
        //       gravity: ToastGravity.CENTER,
        //       backgroundColor: Colors.blue);
        // }
      },
      onTap: () {
        setState(() {
          User.userData.index = index;
          User.userData.productId =
              snapshot.data['data']['userResult'][index]['product']['id'];
        });
        print("selected index: $index");
        AppRoutes.push(context, productdetail());
      },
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
                      margin: EdgeInsets.only(left:10,bottom:10),
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          image: DecorationImage(
                              image: snapshot.data['data']['userResult'][index]
                                          ['user']['thumbnail'] !=
                                      null
                                  ? NetworkImage(
                                      snapshot.data['data']['userResult'][index]
                                          ['user']['thumbnail'],
                                    )
                                  : ExactAssetImage("images/profile.png"),
                              fit: BoxFit.cover)),
                    ),
                    Container(
                      margin: EdgeInsets.only(left: 5, top: 5),
                      width: MediaQuery.of(context).size.width * .45,
                      height: MediaQuery.of(context).size.height * .07,
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Flexible(
                                child: Text(
                                  "${snapshot.data['data']['userResult'][index]['user']['firstName']} ${snapshot.data['data']['userResult'][index]['user']['lastName']}",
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
                                  "${snapshot.data['data']['userResult'][index]['user']['city']} ${snapshot.data['data']['userResult'][index]['user']['country']}",
                                  overflow: TextOverflow.clip,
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
                new DropdownButton<String>(
                  elevation: 0,
                  underline: Container(
                    height: 1.0,
                    decoration: const BoxDecoration(
                        border: Border(
                            bottom: BorderSide(
                                color: Colors.transparent, width: 0.0))),
                  ),
                  icon: Icon(Icons.more_vert),
                  items: <String>["Add to wishlist", "Add to cart"]
                      .map((String value) {
                    return new DropdownMenuItem<String>(
                      value: value,
                      child: new Text(value),
                    );
                  }).toList(),
                  onChanged: (value) async {
                    print("hello");
                    if (value == "Add to wishlist") {
                      wishlistProduct(snapshot.data['data']['userResult'][index]
                          ['product']['id']);
                    }
                  },
                ),
                // GestureDetector(
                //   onTap: () {},
                //   child: Icon(
                //     Icons.more_vert,
                //     color: black,
                //   ),
                // ),
              ],
            ),
            snapshot.data['data']['userResult'][index]['image_product']
                        .length !=
                    0
                ? Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(
                          height: MediaQuery.of(context).size.height * .4,
                          width: MediaQuery.of(context).size.width * .95,
                          child: CarouselSlider.builder(
                            // aspectRatio: 16 / 9,
                            //  viewportFraction: 1.0,

                            //   enableInfiniteScroll: false,
                            itemCount: snapshot
                                .data['data']['userResult'][index]
                                    ['image_product']
                                .length,

                            // enlargeCenterPage: true,
                            //  height: MediaQuery.of(context).size.height * .4,
                            itemBuilder:
                                (BuildContext context, int itemIndex) =>
                                    Container(
                              child: PinchZoomImage(
                                image: CachedNetworkImage(
                                  imageUrl:
                                      "${snapshot.data['data']['userResult'][index]['image_product'][itemIndex]['image']}",
                                  placeholder: (context, url) =>
                                      CircularProgressIndicator(),
                                  width: MediaQuery.of(context).size.width,
                                  height:
                                      MediaQuery.of(context).size.height * .38,
                                  fit: BoxFit.fitHeight,
                                  errorWidget: (context, url, error) =>
                                      Icon(Icons.error),
                                ),
                                // Image.network(
                                //                             "${snapshot.data['data']['userResult'][index]['image_product'][itemIndex]['image']}",
                                //                               width: MediaQuery.of(context).size.width,
                                //                               height: MediaQuery.of(context).size.height * .38,
                                //                               fit: BoxFit.fitHeight,
                                //                             ),
                                zoomedBackgroundColor:
                                    Color.fromRGBO(240, 240, 240, 1.0),
                                hideStatusBarWhileZooming: true,
                              ),
//                               child:PinchZoom(
//                                 zoomEnabled: true,

//   image: Image.network(
//                               "${snapshot.data['data']['userResult'][index]['image_product'][itemIndex]['image']}",
//                                 width: MediaQuery.of(context).size.width,
//                                 height: MediaQuery.of(context).size.height * .38,
//                                 fit: BoxFit.fitHeight,
//                               ),
//   zoomedBackgroundColor: Colors.black.withOpacity(0.5),
//   resetDuration: const Duration(milliseconds: 100),
//   maxScale: 1.5,
// ),
                            ),
                            options: CarouselOptions(
                              // enableInfiniteScroll: true,

                              // autoPlay: true,
                              // pageSnapping: true,
                              height: MediaQuery.of(context).size.height * .47,
                              enlargeCenterPage: true,
                              viewportFraction: 2.0,
                            ),
                          )),
                    ],
                  )
                : Image.asset(
                    "images/mainpic.jpg",
                    width: MediaQuery.of(context).size.width * .95,
                    height: MediaQuery.of(context).size.height * .2,
                    fit: BoxFit.cover,
                  ),
            SizedBox(
              height: 25,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    GestureDetector(
                        onTap: () {
                          if (User.userData.userResult != null) {
                            print(snapshot.data['data']['userResult'][index]
                                ['product']['id']);
                            likeproduct(snapshot.data['data']['userResult']
                                [index]['product']['id']);
                          } else {
                            AppRoutes.push(context, Login());
                            // Fluttertoast.showToast(
                            //     msg: "please login first",
                            //     textColor: Colors.white,
                            //     gravity: ToastGravity.CENTER,
                            //     backgroundColor: Colors.blue);
                          }
                          // AppRoutes.push(context, Likes());
                        },
                        child: Image.asset("images/Like.png",
                            width: MediaQuery.of(context).size.width * .12,
                            height: MediaQuery.of(context).size.height * .04)),
                    GestureDetector(
                        onTap: () {
                          setState(() {
                            User.userData.productId = snapshot.data['data']
                                ['userResult'][index]['product']['id'];
                          });
                          AppRoutes.push(context, Comments());
                        },
                        child: Image.asset("images/comment.png",
                            width: MediaQuery.of(context).size.width * .12,
                            height: MediaQuery.of(context).size.height * .04)),
                    GestureDetector(
                        onTap: () {},
                        child: Image.asset("images/forward.png",
                            width: MediaQuery.of(context).size.width * .12,
                            height: MediaQuery.of(context).size.height * .04)),
                  ],
                ),
                SizedBox(
                  height: 5,
                ),
                Row(
                  children: [
                    GestureDetector(
                        onTap: () {},
                        child: Image.asset("images/message.png",
                            width: MediaQuery.of(context).size.width * .12,
                            height: MediaQuery.of(context).size.height * .04)),
                    GestureDetector(
                        onTap: () {
                          wishlistProduct(snapshot.data['data']['userResult']
                              [index]['product']['id']);
                        },
                        child: Image.asset("images/save.png",
                            width: MediaQuery.of(context).size.width * .12,
                            height: MediaQuery.of(context).size.height * .04)),
                  ],
                ),
              ],
            ),
            SizedBox(
              height: 8,
            ),
            Row(
              children: [
                SizedBox(
                  width: 15,
                ),
                GestureDetector(
                  onTap: () {
                    setState(() {
                      User.userData.productId = snapshot.data['data']
                          ['userResult'][index]['product']['id'];
                    });
                    AppRoutes.push(context, Likes());
                  },
                  child: Text(
                    "${snapshot.data['data']['userResult'][index]['product']['numberOfLikes']} Likes",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
            SizedBox(
              height: 8,
            ),
            Row(
              children: [
                SizedBox(
                  width: 8,
                ),
                Flexible(
                    child: Text(
                        "${snapshot.data['data']['userResult'][index]['product']['productTitle']}",
                        style: TextStyle(
                            color: darkgrey,
                            fontSize: 16,
                            fontWeight: FontWeight.bold))),
              ],
            ),
            Row(
              children: [
                SizedBox(
                  width: 8,
                ),
                Flexible(
                    child: Text(
                        "${snapshot.data['data']['userResult'][index]['product']['description']}",
                        style: TextStyle(
                          color: darkgrey,
                          fontSize: 16,
                        ))),
              ],
            ),
            SizedBox(
              height: 8,
            ),
          ],
        ),
      ),
    );
  }
}
