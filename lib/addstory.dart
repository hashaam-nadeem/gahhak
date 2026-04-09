import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:gahak/utils/AppBars.dart';
import 'package:gahak/utils/Colors.dart';
import 'package:gahak/utils/imagepickerhandler.dart';
import 'package:gahak/utils/models/UserModel.dart';
import 'package:gahak/utils/models/apismodel.dart';
import 'package:gahak/utils/routes.dart';
import 'package:http/http.dart'as http;
import 'dart:convert';

import 'package:progress_dialog/progress_dialog.dart';
class AddStory extends StatefulWidget
{
  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    return _AddStory();
  }
  
}
class _AddStory extends State<AddStory>
 with TickerProviderStateMixin, ImagePickerListener
{
  AnimationController controller;
  TextEditingController title=TextEditingController();
File image;
ProgressDialog pr;
  singleImage() async {
    pr.show();
    print("${API.API_URL}${API.addstory}");
    String fileName = image.path.split('/').last;
    //print(_image);
    FormData data = FormData.fromMap({
      "token": "${User.userData.userResult.token}",
      "description":"${title.text}",
      "Story": await MultipartFile.fromFile(
        image.path,
        filename: fileName,
      ),
    });
    Dio dio = new Dio();
//    dio.options.headers["token"] = "${User.userData.userResult.token}";
    //  dio.options.headers["flag"] = "1";
    dio.post("${API.API_URL}${API.addstory}", data: data).then((imagecall) {
      print("this the image url -----======== ${imagecall.data["Result"]}");
      print(imagecall);
      String img;
      pr.hide();
       AppRoutes.pop(context);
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

  ImagePickerHandler imagePickerHandler;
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
   getImage() async {
    await imagePickerHandler.showDialog(context);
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
      appBar: UpperBar(barName:"Add Story",),
      bottomNavigationBar: bottombutton(),
    body: SingleChildScrollView(
      child: Container(
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
             GestureDetector(
               onTap: ()
               {
                 getImage();
               },
               child:    Container(
                  margin: EdgeInsets.only(top:10),
              width: MediaQuery.of(context).size.width*.8,
              height: MediaQuery.of(context).size.height*.7,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.all(Radius.circular(12)),
                color: white,
                border: Border.all(color:darkgrey)
              ),
              child: Center(
                child: 
                image!=null?
                Image.file(image,
                 width: MediaQuery.of(context).size.width*.8,
                height: MediaQuery.of(context).size.height*.7,
                fit: BoxFit.cover,
                filterQuality: FilterQuality.high,
                )
                :
               Icon(Icons.add,size: 40,)
              ),
            ),
             
             ),
              ],
            ),
        SizedBox(
          height: 10,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: EdgeInsets.only(left:10),
              width: MediaQuery.of(context).size.width*.75,
              height: MediaQuery.of(context).size.height*.06,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.all(Radius.circular(12)),
                border: Border.all(color:darkgrey),
                color: white,
              ),
              child: TextField(
                controller: title,
                decoration: InputDecoration(
                  border: InputBorder.none,
                  hintText: "text here"
                ),
              ),
            ),
          ],
        ),
          ],
        ),
      ),
    ),
    );
  }
Widget bottombutton()
{
  return GestureDetector(
    onTap: ()
    {
      if(image==null)
      {
Fluttertoast.showToast(
                  msg: "please select image",
                  textColor: Colors.white,
                  gravity: ToastGravity.CENTER,
                  backgroundColor: Colors.blue);
      }
      else if(title.text.isEmpty)
      {
     Fluttertoast.showToast(
                  msg: "please add description",
                  textColor: Colors.white,
                  gravity: ToastGravity.CENTER,
                  backgroundColor: Colors.blue);
        
      }
      else
      {
        singleImage();
      }
    },
    child:  Container(
              width: MediaQuery.of(context).size.width*.75,
              height: MediaQuery.of(context).size.height*.06,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.all(Radius.circular(12)),
                border: Border.all(color:darkgrey),
                color: pink
              ),
              child: Center(
                child: Text("Upload",style: TextStyle(
                  color: white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold
                ),),
              ),
            ),
  );
}
  @override
  userImage(File _image) {
    // TODO: implement userImage
    if(_image==null)
    {

    }
    else
    {
      setState(() {
      image=_image;
    });
    }
  return _image;
  }

  
}