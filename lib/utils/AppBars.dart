import 'package:flutter/material.dart';
import 'package:gahak/utils/Colors.dart';
import 'package:gahak/utils/routes.dart';

class UpperBar extends StatelessWidget implements PreferredSizeWidget {
  UpperBar({@required this.barName});
  final String barName;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: pink,
      leading: InkWell(
        onTap: () {
          AppRoutes.pop(context);
        },
        child: Icon(Icons.arrow_back_ios,color: white,)
      ),
      centerTitle: true,
      title: Text(
        barName,
        style: TextStyle(color: Colors.white, fontSize: 16),
      ),
    
    );
  }

  @override
  // TODO: implement preferredSize
  Size get preferredSize => Size.fromHeight(60);
}

