import 'package:flutter/material.dart';
import 'package:gahak/utils/Colors.dart';
class notification extends StatefulWidget{
  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    return _notification();
  }

}
class _notification extends State<notification>
{
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      backgroundColor: white,
      body: Container(
        padding: EdgeInsets.all(20),
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(itemBuilder: (context,int index)
              {
                return notify(index);
              },
              itemCount: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }
  Widget notify(int index)
  {
    return Row(
      children: [
        Container(
          margin: EdgeInsets.only(right:10,top: 20),
          width: MediaQuery.of(context).size.width*.12,
          height: MediaQuery.of(context).size.height*.06,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            image: DecorationImage(
              image: ExactAssetImage("images/profile.png"),
              fit: BoxFit.cover
            ),
          ),
        ),
        Flexible(
          child: Text(
            index.isEven?
            "alam hamza liked your photo":
            "alam hamza follow you",
            style: TextStyle(
              color: darkgrey,
              fontSize: 16,
              fontWeight: FontWeight.bold
            ),
            ),
        ),
      ],
    );
  }

}