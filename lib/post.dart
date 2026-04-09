import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:gahak/utils/Colors.dart';
import 'package:gahak/utils/models/UserModel.dart';
import 'package:gahak/utils/models/apismodel.dart';
import 'package:gahak/utils/routes.dart';
import 'dart:io';
import 'package:flutter_absolute_path/flutter_absolute_path.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

import 'package:gahak/utils/imagepickerhandler.dart';
import 'package:multi_image_picker/multi_image_picker.dart';
import 'package:progress_dialog/progress_dialog.dart';

import 'home.dart';

class PostProduct extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    return _PostProduct();
  }
}

class _PostProduct extends State<PostProduct>
    with TickerProviderStateMixin, ImagePickerListener {
  File selectedImage;
  int l = 0;
  int del = 0;
  List<int> imagesadded = List<int>();
  int i;
  ProgressDialog pr;
  File _image;
  AnimationController controller;

  ImagePickerHandler imagePickerHandler;
  TextEditingController title = TextEditingController();
  TextEditingController category = TextEditingController();
  TextEditingController conditon = TextEditingController();
  TextEditingController price = TextEditingController();
  TextEditingController brand = TextEditingController();
  TextEditingController qty = TextEditingController();
  TextEditingController size = TextEditingController();
  TextEditingController description = TextEditingController();
  int getProductId;
  List<File> _imageList = List<File>();
  List<Asset> images = List<Asset>();
  String _error = 'No Error Dectected';
  List<String> mylist = ["123", "124"];

  getImageFileFromAsset(String path)async
  {
    final file=File(path);
   return file;
  }
  getImage() async {
    await imagePickerHandler.showDialog(context);
  }
Widget buildGridView() {
    return GridView.count(
      crossAxisCount: 3,
      children: List.generate(images.length, (index) {
        Asset asset = images[index];
        return AssetThumb(
          asset: asset,
          width: 300,
          height: 300,
        );
      }),
    );
  }
  Future<void> loadAssets() async {
    List<Asset> resultList = List<Asset>();
    String error = 'No Error Dectected';

    try {
      await MultiImagePicker.pickImages(
        maxImages: 500,
        enableCamera: true,
        selectedAssets: images,
        cupertinoOptions: CupertinoOptions(takePhotoIcon: "chat"),
        materialOptions: MaterialOptions(
          actionBarColor: "#abcdef",
          actionBarTitle: "Gahak App",
          allViewTitle: "All Photos",
          useDetailsView: false,
          selectCircleStrokeColor: "#000000",
        ),
      ).then((value) async {
        setState(() {
          resultList=value;
         _imageList.clear();
        });
        resultList.forEach((imageAsset) async {
    final filePath = await FlutterAbsolutePath.getAbsolutePath(imageAsset.identifier);
    File tempFile = File(filePath);
    print(tempFile);
    if (tempFile.existsSync()) {
        _imageList.add(tempFile);
        print(_imageList[0]);
    }});
// for (int i = 0; i < resultList.length; i++) {
// var path2 =
// await FlutterAbsolutePath.getAbsolutePath(resultList[i].identifier);
// var file = await getImageFileFromAsset(path2);
// var base64Image = base64Encode(file.readAsBytesSync());
// _imageList.add(base64Image);
// print("converted images: ${_imageList[i]}");
// } 
      });
    }
    
     on Exception catch (e) {
      error = e.toString();
    }

    // If the widget was removed from the tree while the asynchronous platform
    // message was in flight, we want to discard the reply rather than calling
    // setState to update our non-existent appearance.
    if (!mounted) return;

    setState(() {
      images = resultList;
      //  _imageList.clear();
      //   _imageList=resultList.cast<File>();  
      _error = error;
    });
  }
  emptyCheck() {
    print("my list item exapme: $_imageList");
    if (_imageList == null) {
      Fluttertoast.showToast(
          msg: "please select Image",
          textColor: white,
          gravity: ToastGravity.CENTER,
          backgroundColor: pink);
    } else if (title.text.isEmpty ||
        //category.text.isEmpty||
        conditon.text.isEmpty ||
        price.text.isEmpty ||
        brand.text.isEmpty ||
        qty.text.isEmpty ||
        size.text.isEmpty ||
        description.text.isEmpty) {
      Fluttertoast.showToast(
          msg: "please enter required field",
          textColor: white,
          gravity: ToastGravity.CENTER,
          backgroundColor: pink);
    } else {
      uploadImage();
    }
  }

  singleImage() async {
    pr.show();
    print("${API.API_URL}${API.addProductImage}");
    String fileName = _image.path.split('/').last;
    print(_image);
    FormData data = FormData.fromMap({
      "imageFile": await MultipartFile.fromFile(
        _image.path,
        filename: fileName,
      ),
    });
    Dio dio = new Dio();
    dio.options.headers["token"] = "${User.userData.userResult.token}";
    //  dio.options.headers["flag"] = "1";
    dio.post("${API.addProductImage}", data: data).then((imagecall) {
      print("this the image url -----======== ${imagecall.data["Result"]}");
      String img;
      pr.hide();
      setState(() {
        //img = "${imagecall.data["Result"].toString()}";
        print("this is my new image ;   $img");
        print("asdasdasd $imagecall");
        // addnewstore(img);
        //  img = imagecall.data['Data']['Result'].toString();
      });

      //  addnewstore(img);
      //  callAPiImage(context, imageurl);
    }).catchError((onError) {
      pr.hide();
      print(onError);
      Fluttertoast.showToast(
          msg: "$onError",
          textColor: Colors.white,
          backgroundColor: Colors.blueGrey);
    });
    print("call api");
  }

imagecheck()async
{
  FormData imageFormData = FormData.fromMap({
       "token": "${User.userData.userResult.token}",
  "thumbnail": images.map((image) async {
     return await MultipartFile.fromFile('assets/${image.name}', filename: image.name).then((value)
     {
       print(value.filename);
        //  setState(() {
        //   img = value.data['data']['result']['id'];
        //   im.add(img);
         
        //   imagelength++;
        // });
     });
     }).toList(),
});
}
  uploadImage() async {
    pr.show();
    setState(() {
      imagesadded = null;
    });
    int imagelength = 0;
    // print(file);
    List<int> im = List<int>();
    int img;
    
    for (int m = 0; m < _imageList.length; m++) {
      String fileName = _imageList[m].path.split('/').last;
      FormData data = FormData.fromMap({
        "token": "${User.userData.userResult.token}",
        "thumbnail": await MultipartFile.fromFile(
          _imageList[m].path,
          filename: fileName,
        ),
      });
      print(fileName.toString());
      print(data);
      Dio dio = new Dio();
      // dio.options.headers["token"] =
      //     "${User.userData.userResult.token}";
      // dio.options.headers["flag"] = "1";
      dio
          .post("${API.API_URL}${API.addProductImage}", data: data)
          .then((imagecall) {
        print("this the image url -----======== $imagecall");
        setState(() {
          img = imagecall.data['data']['result']['id'];
          im.add(img);
          //print(img[m]);
          // if (imageListttt == "") {
          //   setState(() {
          //     imageListttt = "$img";
          //   });
          // } else {
          //   setState(() {
          //     imageListttt = "$imageListttt,$img";
          //   });
          // }
          imagelength++;
        });
        if (im.length == _imageList.length) {
          // pr.hide();
          setState(() {
            imagesadded = im;
          });
          print("call api");
          callapi();
          //addUserProduct(img);
        }
        //  Fluttertoast.showToast(
        //       msg: "Image Updated",
        //       textColor: Colors.white,
        //       backgroundColor: Colors.blueGrey);
        //print("Image url: " + img);

        //   callAPiImage(context, imageurl);
      }).catchError((onError) {
        pr.hide();
        Fluttertoast.showToast(
            msg: "$onError",
            textColor: Colors.white,
            backgroundColor: Colors.blueGrey);
      });
    }
    print("images lenght" + imagelength.toString());
  }

  callapi() async {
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
      // print(url);
      int quantity = int.parse(qty.text);
      print("tokenssssss:  ${User.userData.userResult.token}");
      var body = {
        "token": "${User.userData.userResult.token}",
        "userId": "${User.userData.userResult.userInfo.id}",
        "isAvailable": "1",
        "productTitle": "${title.text}",
        "brand": "${brand.text}",
        "description": "${description.text}",
        "price": "${price.text}",
        "quantity": "${qty.text}",
        "estimatedWeight": "${size.text}",
        "productCondition": "${conditon.text}",
        "status": "0",
        "categoryId": "3",
        "thumbnail": "[]"
      };
      print(body);
      http.Response response = await client.post(
        "${API.API_URL}${API.addProduct}",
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
          //AppRoutes.replace(context, Home());
          setState(() {
            getProductId = Json['data']['result']['id'];
          });
          callapi2();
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
        //  pr.hide();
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

  callapi2() {
    for (int i = 0; i < imagesadded.length; i++) {
      
      // if(imagesadded.length==i)
      // {
       
      //   break;
      // }
      // else{
        updateimages(imagesadded[i].toString());
      //}
    }
     AppRoutes.replace(context, Home());
  }

  updateimages(
    String id,
  ) async {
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
      // print(url);
      int imgId = int.parse(qty.text);
      print("tokenssssss:  ${User.userData.userResult.token}");
      var body = {
        "token": "${User.userData.userResult.token}",
        "productId": "$getProductId",
        "id": "$id",
        //  "thumbnail": "${imagesadded.toList()}"
      };
      print(body);
      http.Response response = await client.post(
        "${API.API_URL}${API.updateimages}",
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
      //    AppRoutes.replace(context, Home());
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
        //  pr.hide();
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
  void initState() {
    // TODO: implement initState
    super.initState();
    controller = new AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    imagePickerHandler = new ImagePickerHandler(this, controller);
    imagePickerHandler.build(true);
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
      body: SingleChildScrollView(
        child: Container(
          width: MediaQuery.of(context).size.width,
          // height: MediaQuery.of(context).size.height,
          child: Column(
            children: [
              SizedBox(
                height: MediaQuery.of(context).size.height * .06,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: EdgeInsets.all(10),
                    width: MediaQuery.of(context).size.width,
                    height: MediaQuery.of(context).size.height*.5,
                    color: white,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                           
                                   GestureDetector(
                              onTap: ()
                              {
                                loadAssets();
                              },
                              child: Icon(Icons.photo_camera,
                              color: grey,
                              size: 40,
                              ),
                            ),
                     
                                 GestureDetector(
                    onTap: () {
                      // imagecheck();
                      if (User.userData.userResult.token == null) {
                        Fluttertoast.showToast(
                            msg: "Please login first",
                            textColor: Colors.white,
                            gravity: ToastGravity.CENTER,
                            backgroundColor: Colors.blue);
                      } else {
                         if(User.userData.userResult==null)
                      {
                        Fluttertoast.showToast(
          msg: "please login first",
          textColor: white,
          gravity: ToastGravity.CENTER,
          backgroundColor: pink);
                      }
                      else if(User.userData.userResult.userInfo.isdukan==0)
                      {
                        Fluttertoast.showToast(
          msg: "please add dukan first",
          textColor: white,
          gravity: ToastGravity.CENTER,
          backgroundColor: pink);
                      }
                      else
                      {
                        
                    emptyCheck();   
                      }
                     //   emptyCheck();
                      }
                    },
                    child: Container(
                      margin: EdgeInsets.only(top: 10, bottom: 10),
                      width: MediaQuery.of(context).size.width * .2,
                      height: MediaQuery.of(context).size.height * .06,
                      decoration: BoxDecoration(
                          color: pink,
                          borderRadius: BorderRadius.all(Radius.circular(12))),
                      child: Center(
                        child: Text(
                          "Post",
                          style: TextStyle(
                              color: white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                  ),
             
                         
                          ],
                        ),
                     
                     Expanded(child:
                     buildGridView()
                     ),
                      ],
                    ),
                  ),
                ],
              ),
              // Row(
              //   children: <Widget>[
              //     Container(
              //         width: MediaQuery.of(context).size.width,
              //         height: MediaQuery.of(context).size.height * .4,
              //         decoration: BoxDecoration(
              //           image: DecorationImage(
              //               image: selectedImage != null
              //                   ? FileImage(_imageList[i])
              //                   : AssetImage('images/Gahhak logo png.png'),
              //               fit: BoxFit.contain),
              //         ),
              //         child: Stack(
              //           children: <Widget>[
              //             Align(
              //                 alignment: Alignment.topRight,
              //                 child: Container(
              //                   margin: EdgeInsets.only(right: 10),
              //                   width: MediaQuery.of(context).size.width * .1,
              //                   height:
              //                       MediaQuery.of(context).size.height * .06,
              //                   decoration: BoxDecoration(
              //                       shape: BoxShape.circle,
              //                       color: Colors.black87,
              //                       border: Border.all(
              //                           color: Colors.white, width: 2)),
              //                   child: Center(
              //                     child: IconButton(
              //                       icon: Icon(
              //                         Icons.delete,
              //                         color: Colors.red,
              //                         size: 15,
              //                       ),
              //                       onPressed: () {
              //                         print("Delete");
              //                         if (_imageList.length != 0) {
              //                           var g = _imageList.last;
              //                           print(g);

              //                           setState(() {
              //                             if (_imageList[i] == selectedImage) {
              //                               selectedImage = null;
              //                               _imageList.removeAt(i);
              //                               i--;
              //                             } else {
              //                               _imageList.removeAt(i);
              //                             }

              //                             //  selectedImage=_imageList[i];
              //                           });
              //                         }
              //                       },
              //                     ),
              //                   ),
              //                 )),
              //             Align(
              //               alignment: Alignment.bottomCenter,
              //               child: Container(
              //                   width: MediaQuery.of(context).size.width,
              //                   height:
              //                       MediaQuery.of(context).size.height * .08,
              //                   color: Colors.black54,
              //                   child: Center(
              //                     child: Row(
              //                       children: <Widget>[
              //                         Container(
              //                           margin: EdgeInsets.only(
              //                               left: 10, right: 10),
              //                           width:
              //                               MediaQuery.of(context).size.width *
              //                                   .94,
              //                           height:
              //                               MediaQuery.of(context).size.height *
              //                                   .06,
              //                           child: ListView.builder(
              //                             itemBuilder: (BuildContext context,
              //                                 int index) {
              //                               return profileselect(index);
              //                             },
              //                             itemCount: _imageList != null
              //                                 ? _imageList.length + 1
              //                                 : 1,
              //                             scrollDirection: Axis.horizontal,
              //                           ),
              //                         ),
              //                       ],
              //                     ),
              //                   )),
              //             ),
              //           ],
              //         ))
              //   ],
              // ),
             
              _textfield("Product Title", title),
              separator(),
              _textfield("Category", category),
              separator(),
              _textfield("Condition", conditon),
              separator(),
              _textfield("Price", price),
              separator(),
              _textfield("Brand", brand),
              separator(),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Column(
                    children: [
                      Container(
                        margin: EdgeInsets.only(top: 8, right: 10),
                        padding: EdgeInsets.only(left: 12),
                        width: MediaQuery.of(context).size.width * .4,
                        height: MediaQuery.of(context).size.height * .06,
                        child: TextField(
                          keyboardType: TextInputType.number,
                          controller: qty,
                          decoration: InputDecoration(
                              border: InputBorder.none, hintText: "Qty"),
                        ),
                      ),
                      Container(
                        width: MediaQuery.of(context).size.width * .4,
                        height: 2,
                        color: darkgrey,
                      ),
                    ],
                  ),
                  Column(
                    children: [
                      Container(
                        margin: EdgeInsets.only(top: 8, left: 10),
                        padding: EdgeInsets.only(left: 12),
                        width: MediaQuery.of(context).size.width * .4,
                        height: MediaQuery.of(context).size.height * .06,
                        child: TextField(
                          controller: size,
                          decoration: InputDecoration(
                              border: InputBorder.none, hintText: "Est.weight(kg)"),
                        ),
                      ),
                      Container(
                        width: MediaQuery.of(context).size.width * .4,
                        height: 2,
                        color: darkgrey,
                      ),
                    ],
                  )
                ],
              ),
              _textfield("Description", description),
              separator(),
             
            ],
          ),
        ),
      ),
    );
  }

  @override
  userImage(File image) {
    // TODO: implement userImage
    if (image == null) {
    } else {
      setState(() {
        _image = image;
        print(_image.toString());
        _imageList.add(_image);
        i = 0;
        selectedImage = _imageList[i];
        l++;
      });
    }
//    setState(() {
//      this._image = _image;
//    });
    return image;
  }

  Widget separator() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: MediaQuery.of(context).size.width * .85,
          height: 2,
          color: darkgrey,
        )
      ],
    );
  }

  Widget _textfield(String hinttext, _controller) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          margin: EdgeInsets.only(top: 8),
          padding: EdgeInsets.only(left: 12),
          width: MediaQuery.of(context).size.width * .85,
          height: MediaQuery.of(context).size.height * .06,
          child: TextField(
            keyboardType: _controller == price || _controller == qty
                ? TextInputType.number
                : TextInputType.text,
            controller: _controller,
            decoration: InputDecoration(
                border: InputBorder.none, hintText: "$hinttext"),
          ),
        )
      ],
    );
  }

  Widget profileselect(int index) {
    print(l);
    return GestureDetector(
      child: Container(
        margin: EdgeInsets.only(left: 10),
        width: MediaQuery.of(context).size.width * .15,
        height: MediaQuery.of(context).size.height * .1,
        decoration: BoxDecoration(
            color: Colors.black26,
            border: Border.all(color: Colors.white, width: 2),
            borderRadius: BorderRadius.all(Radius.circular(10.0))),
        child: index == _imageList.length
            ? Center(
                child: IconButton(
                  icon: Icon(
                    Icons.add,
                    size: 30,
                    color: white,
                  ),
                  onPressed: () {
                    getImage();
                    if (_image == null) {
                      print("image not selected");
                    } else {
                      setState(() {
                        del++;
                        // index++;
                      });
                    }
                    print("Add new photo");
                  },
                ),
              )
            : Center(child: Image.file(_imageList[index])),
      ),
      onTap: () {
        setState(() {
          i = index;
          selectedImage = _imageList[index];
          print(i);
          // _imageList.removeAt(i);
        });
        // print(index);
      },
    );
  }
}
