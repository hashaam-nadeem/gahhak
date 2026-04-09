import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:gahak/shop.dart';
import 'package:gahak/utils/Colors.dart';
import 'package:gahak/utils/imagepickerhandler.dart';
import 'package:gahak/utils/models/UserModel.dart';
import 'package:gahak/utils/models/apismodel.dart';
import 'package:gahak/utils/models/cityModel.dart';
import 'package:gahak/utils/models/userdatamodel.dart';
import 'package:gahak/utils/routes.dart';
import 'package:http/http.dart'as http;
import 'dart:convert';

import 'package:progress_dialog/progress_dialog.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'loginsignup.dart';
class dukandetail extends StatefulWidget

{
  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    return dukan();
  }
  
}
class dukan extends State<dukandetail> with TickerProviderStateMixin, ImagePickerListener
{
  ProgressDialog pr;
  TextEditingController name = TextEditingController();
  TextEditingController dob = TextEditingController();
  CityModel cityModel=CityModel();
    TextEditingController phoneNo = TextEditingController();
    String selectedCity="";
    int selectedCityId;
    UserDataModel userDataModel=UserDataModel();
    File image;
      AnimationController controller;
  ImagePickerHandler imagePickerHandler;
    List<String> cityList=List<String>();
     List<dynamic> id=List<dynamic>();
     String _value = 'Select DOB';
     Future _selectDate() async {
    DateTime picked = await showDatePicker(
        context: context,
        initialDate: new DateTime.now(),
        firstDate: new DateTime(2012),
        lastDate: new DateTime.now());
    if (picked != null)
      setState(() {
        _value = "${picked.year}-${picked.month}-${picked.day}";
      });
      print(_value);
  }
     getProjects() async {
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
      print("${API.API_URL}${API.cities}");
      http.Response response = await client.post(
        "${API.API_URL}${API.cities}",
        // headers: header,
      );
      // print(response);
      // print(response.statusCode);
      //print(json.decode(response.body));
      var Json = json.decode(response.body);

      print(json.decode(response.body));

      if (response.statusCode == 200) {
        // setState(() {
        //   cityModel=CityModel.fromJson(Json['data']);
        // });
        for(int i=0;i<Json['data']['result'].length;i++)
        {
          
          cityList.add(Json['data']['result'][i]['city']);
          id.add(Json['data']['result'][i]['id']);
        setState(() {
          selectedCity=cityList[0];
          selectedCityId=id[0];
        });
        }
        //return Json;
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
   getImage() async
   {
         await imagePickerHandler.showDialog(context);
   }
emptycheck()
{
  if(name.text.isEmpty ||
  _value=='Select DOB' ||
  phoneNo.text.isEmpty 
  )
  {
    Fluttertoast.showToast(
              msg: "please enter the required field",
              textColor: Colors.white,
              gravity: ToastGravity.CENTER,
              backgroundColor: Colors.blue);
  }
  else if(image==null)
  {
    Fluttertoast.showToast(
              msg: "please Select Image",
              textColor: Colors.white,
              gravity: ToastGravity.CENTER,
              backgroundColor: Colors.blue);
  }
  else
  {
    singleImage();
  }
}
  singleImage() async {
    pr.show();
    print("${API.API_URL}${API.addProductImage}");
    String fileName = image.path.split('/').last;
    //print(_image);
    FormData data = FormData.fromMap({
      "token": "${User.userData.userResult.token}",
        "dukanName": "${name.text}",
         "contactNo": "${phoneNo.text}",
        "dateOfBirth": "$_value",
         "cityId": "$selectedCityId",
      //  "thumbnail": "$image",
        "id":"${User.userData.userResult.userInfo.id}",
      "thumbnail": await MultipartFile.fromFile(
        image.path,
        filename: fileName,
      ),
    });
    Dio dio = new Dio();
//    dio.options.headers["token"] = "${User.userData.userResult.token}";
    //  dio.options.headers["flag"] = "1";
    dio.post("${API.API_URL}${API.completeProfile}", data: data).then((imagecall) {
      print("this the image url -----======== ${imagecall.data["Result"]}");
      print(imagecall);
      String img;
      pr.hide();
      setState(() {
        //img = "${imagecall.data["Result"].toString()}";
        User.userData.userResult.userInfo.profilePic=imagecall.data['data']['result']['thumbnail'];
        print("this is my new image ;   $img");
        print("asdasdasd $imagecall");
        // addnewstore(img);
        //  img = imagecall.data['Data']['Result'].toString();
      });
      setState(() {
           setState(() {
          //serDataModel=UserDataModel.fromJson(Json['data']);
          User.userData.userResult.userInfo.isdukan=1;
        });
        AppRoutes.replace(context, Shop());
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

  callapi() async {
    print("feature properties");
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
      // print(url);

      
      var body = 
          {
        
        "token": "${User.userData.userResult.token}",
        "dukanName": "${name.text}",
         "contactNo": "${phoneNo.text}",
        "dateOfBirth": "$_value",
         "cityId": "$selectedCityId",
        "thumbnail": "$image",
        "id":"${User.userData.userResult.userInfo.id}"
          };
          print("${API.API_URL}${API.completeProfile}");
      print(body);
      http.Response response = await client.post(
        "${API.API_URL}${API.completeProfile}",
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
       
       if(Json['data']['code']==200)
       {
         setState(() {
           setState(() {
          //serDataModel=UserDataModel.fromJson(Json['data']);
          User.userData.userResult.userInfo.isdukan=1;
        });
        AppRoutes.replace(context, Shop());
         });
       }
       else
       {
          Fluttertoast.showToast(
            msg: "${Json['data']['message']}",
            textColor: Colors.white,
            gravity: ToastGravity.CENTER,
            backgroundColor: Colors.blue);
       }
     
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
  void initState() {
    // TODO: implement initState
    super.initState();
    getProjects();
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
      body:    SingleChildScrollView(
        child: Container(
          padding: EdgeInsets.all(15),
          width: MediaQuery.of(context).size.width,
        //  height: MediaQuery.of(context).size.height,
          child: 
          Column(
            children: [
              SizedBox(
                height: MediaQuery.of(context).size.height*.03,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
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
                  items: <String>["Logout"]
                      .map((String value) {
                    return new DropdownMenuItem<String>(
                      value: value,
                      child: new Text(value),
                    );
                  }).toList(),
                  onChanged: (value) async {
                 
                    setState(() {
                      User.userData.userResult=null;
                    });
                   SharedPreferences prefs =
                                      await SharedPreferences.getInstance();
                                  await prefs.clear();
                                  //User.userData.City = "";
                                  
                        
                        AppRoutes.makeFirst(context, Login());
                  },
                ),
           
                ],
              ),
              // Row(
              //   children: [
              //     GestureDetector(
              //       onTap: ()
              //       {
              //         AppRoutes.pop(context);
              //       },
              //       child: Icon(Icons.arrow_back_sharp,
              //       size: 40,
              //       color: black,),
              //     ),
              //     SizedBox(
              //       width: 5,
              //     ),
              //     Text("Join Us",style: TextStyle(
              //         color: black,
              //         height: 1.2,
              //         fontWeight: FontWeight.bold,
              //         fontSize: 22
              //       ),),
              //   ],
              // ),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  GestureDetector(
                    onTap: ()
                    {
                      getImage();
                    },
                    child: Container(
                    margin: EdgeInsets.only(top:8),
                    width: MediaQuery.of(context).size.width*.5,
                    height: MediaQuery.of(context).size.height*.1,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: white,
                      border: Border.all(color:black)
                    ),
                    child: Center(
                      child: 
                      image==null?
                      Icon(
                        Icons.add,
                        color: black,
                        size: 25,
                      ):
                      Image.file(image,fit:BoxFit.cover,
                      width:50,
                      height:50
                      )
                      ,

                    ),
                  ),
                  ),
                ],
              ),
            
              SizedBox(
                height:4
              ),
              Row(
                children: [
                  SizedBox(
                width:MediaQuery.of(context).size.width*.09
              ),
                  Text("Dukan Detail",style: TextStyle(
                      color: black,
                      height: 2,
                      fontWeight: FontWeight.bold,
                      fontSize: 22
                    ),),
                ],
              ),
            //  SizedBox(
            //     height:2
            //   ),
              _textfield("Dukan Name",name),
              separator(),
              SizedBox(
                height: 5,
              ),
                 Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      GestureDetector(
        onTap: ()
        {
          _selectDate();
        },
        child: Container(
        padding: EdgeInsets.only(left:12),
    width: MediaQuery.of(context).size.width*.75,
    height: MediaQuery.of(context).size.height*.06,
    color: white,
    child: TextField(
      enabled: false,
      //controller: _controller,
      //keyboardType: _controller==phoneNo?
      // TextInputType.number
      // :TextInputType.text,
      decoration: InputDecoration(
        hintText: "$_value",
        border: InputBorder.none
      ),
    ),
  )
      ),
    ],
  ),

            //  _textfield("Date of Birth",dob),
              separator(),
              // SizedBox(
              //   height: 5,
              // ),
              // _textfield("Username"),
              // separator(),
              SizedBox(
                height:5,
              ),
              _textfield("Phone No",phoneNo),
              separator(),
              // SizedBox(
              //   height: 5,
              // ),
              // _textfield("Select Country"),
              // separator(),
              // SizedBox(
              //   height: 5,
              // ),
              // _textfield("Enter Mobile No"),
              // separator(),
              // SizedBox(
              //   height: 5,
              // ),
              // _textfield("Select Payment Method"),
              // separator(),
              SizedBox(
                height: 5,
              ),
             Container(
               margin: EdgeInsets.only(top:10,bottom: 20),
                          width: MediaQuery.of(context).size.width * .75,
                          height: MediaQuery.of(context).size.height * .06,
                          decoration: BoxDecoration(
                              color: white,
                              borderRadius:
                                  BorderRadius.all(Radius.circular(8)),
                              //border: Border.all(color: pink)
                              ),
                          child: DropdownButtonHideUnderline(
                            child: DropdownButton<String>(
                              items: cityList.map((String value) {
                                return new DropdownMenuItem<String>(
                                  value: value,
                                  child: Text(
                                    '$value',
                                    style: TextStyle(
                                        color: Colors.black, fontSize: 13),
                                  ),
                                );
                              }).toList(),
                              isExpanded: true,
                              onChanged: (a) {
                                setState(() {
                                  setState(() {
                                    selectedCity=a;
                                    for(int i=0;i<cityList.length;i++)
                                    {
                                      if(selectedCity==cityList[i])
                                      {
                                        setState(() {
                                          selectedCityId=id[i];
                                        });
                                        break;
                                      }
                                    }
                                  });
                                  // selectedsubType = a;
                                  print('this is value $a');
//                              areaOfInterest = a;
                                });
                                // int id;
                                // for (int i = 0;
                                //     i < User.userData.propertyTypeModel.result.length;
                                //     i++) {
                                //   if (selectedProperty ==
                                //       User.userData.propertyTypeModel.result[i].name) {
                                //     setState(() {
                                //       id =User.userData.propertyTypeModel.result[i].id;
                                //     });
                                //     getsubPlot(id);
                                //   //  getlocality(id);
                                //     break;
                                //   }
                                // }
                              },
                              hint: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Text(
                                  '$selectedCity',
                                  style: TextStyle(fontSize: 13),
                                ),
                              ),
                            ),
                          )),
            SizedBox(
                height: MediaQuery.of(context).size.height*.02
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  GestureDetector(
                    onTap: ()
                    {
                      if(User.userData.userResult==null)
                      {
                        Fluttertoast.showToast(
          msg: "please login first",
          textColor: white,
          gravity: ToastGravity.CENTER,
          backgroundColor: pink);
                      }
                      else
                      {
                    emptycheck();   
                      }
                      
                    },
                    child: Container(
                      width: MediaQuery.of(context).size.width*.75,
                      height: MediaQuery.of(context).size.height*.06,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(15)),
                        color: pink
                      ),
                      child: Center(
                        child: Text("Save Changes",style: TextStyle(
                      color: white,
                      height: 2,
                      fontWeight: FontWeight.bold,
                      fontSize: 16
                    ),),
                      ),
                    ),
                  ),
                ],
              ),
        SizedBox(
          height: 10,
        ),
            ],
          ),
        ),
      ),
    );
  }
    Widget separator()
  {
    return Container(
      margin: EdgeInsets.only(top:2),
      width: MediaQuery.of(context).size.width*.7,
      height: 2,
      color: black,
    );
  }
  Widget _textfield(String hinttext,_controller)
{
  return
   Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      Container(
        padding: EdgeInsets.only(left:12),
    width: MediaQuery.of(context).size.width*.75,
    height: MediaQuery.of(context).size.height*.06,
    color: white,
    child: TextField(
      controller: _controller,
      keyboardType: _controller==phoneNo?
      TextInputType.number
      :TextInputType.text,
      decoration: InputDecoration(
        hintText: "$hinttext",
        border: InputBorder.none
      ),
    ),
  )
    ],
  );

}

  @override
  userImage(File _image) {
    // TODO: implement userImage
    if (_image == null) {

    }
    else {
      setState(() {
        image = _image;
        print(_image.toString());
        
      });
    }
    return image;
  }

}