class UserDataModel {
  final int code;
  final String shortMessage;
  final UserResult result;

  UserDataModel({
    this.code,
    this.result,
    this.shortMessage,
  });

  factory UserDataModel.fromJson(Map<String, dynamic> json) {
    return UserDataModel(
      code: json['code'],
      result: UserResult.fromJson(json['result']),
      shortMessage: json['message'],
    );
  }
}

class UserResult {
  final UserInfo userInfo;
  String token;
  UserResult({this.token, this.userInfo});

  factory UserResult.fromJson(Map<String, dynamic> json) {
    return UserResult(
      token: json['token'],
      userInfo: UserInfo.fromJson(json['info']),
    );
  }
}

class UserInfo {
  var verified;
  var id;
  var dukanName;
  var firstName;
  var email;
  var lastName;
  var followers;
  var following;
  var creditId;
  var dob;
  var userName;
  var userproducts;
  var contactNo;
  var country;
  var city;
  var address;
  var roleId;
  var profilePic;
  var resetPastoken;
  var createdResetPToken;
  var avatarFilePath;
  String isverified;
  var deleted;
  var cityId;
  var isdukan;

  UserInfo(
      {this.address,
      this.dukanName,
      this.avatarFilePath,
      this.city,
      this.contactNo,
      this.country,
      this.createdResetPToken,
      this.creditId,
      this.deleted,
      this.dob,
      this.firstName,
      this.followers,
      this.following,
      this.id,
      this.isdukan,
      this.isverified,
      this.lastName,
      this.profilePic,
      this.resetPastoken,
      this.roleId,
      this.userName,
      this.userproducts,
      this.verified,
      this.cityId,
      this.email});

  factory UserInfo.fromJson(Map<String, dynamic> json) {
    return UserInfo(
      id: json['id']??"",
      firstName: json['firstName'] ?? "",
      lastName: json['lastName'] ?? "",
      followers: json['NoOfFollowers'] ?? "",
      following: json['NoOfFollowings'] ?? "",
      userproducts: json['NoOfProducts'] ?? "",
      creditId: json['creditcardId'],
      dob: json['dateOfBirth'],
      userName: json['userName'],
      email: json['userName'],
      contactNo: json['contactNo'],
      country: json['country'],
      city: json['city'],
      address: json['address'],
      roleId: json['roleId'],
      profilePic: json['thumbnail'],
      cityId: json['cityId'] ?? 0,
      resetPastoken: json['resetPasswordToken'] ?? "",
      isverified: json['isVerified'],
      isdukan: json['isDukan'] ?? 0,
      dukanName: json['dukanName'] ?? "",
   //   resetPastoken: json['resetPasswordToken'] ?? "",
    );
  }
}
