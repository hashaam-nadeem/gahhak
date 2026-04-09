import 'package:flutter/material.dart';
import 'package:gahak/post.dart';
import 'package:gahak/shop.dart';
import 'package:gahak/utils/Colors.dart';

import 'dukandetail.dart';
import 'explore.dart';
import 'home.dart';
import 'notification.dart';

class dashboard extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    return _dashboard();
  }
}

class _dashboard extends State<dashboard> {
  PageController _controller = new PageController();
  int currentIndex = 0;
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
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
          setState(() {
            currentIndex = index;
            _controller.animateToPage(currentIndex,
                duration: Duration(milliseconds: 10), curve: Curves.ease);
          });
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
      
      body:
       PageView(
        // physics: NeverScrollableScrollPhysics(),
        controller: _controller,
        //allowImplicitScrolling: false,
        onPageChanged: (value) {
          setState(() {
            currentIndex = value;
          });
        },
        children: <Widget>[
          Home(),
          Explore(),
          PostProduct(),
          notification(),
          dukandetail()
          //Shop()
          //   request(),
          // projects(), moderate(),settings()
        ],
      ),
    );
  }
}
