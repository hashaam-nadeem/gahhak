
import 'package:gahak/utils/models/userdatamodel.dart';

class User {
  // singleton
  static final User _singleton = User._internal();
  factory User() => _singleton;
  User._internal();
  static User get userData => _singleton;

  UserResult userResult;
  var productId;
  int index;
  String storyImage;
  String storytitle;
  String uploadImage;
  
}