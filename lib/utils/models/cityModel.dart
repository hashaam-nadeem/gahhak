class CityModel {
  final int code;
  final String shortMessage;
  final List<CityResult> result;

  CityModel({
    this.code,
    this.result,
    this.shortMessage,
  });
  factory CityModel.fromJson(json) {
    return CityModel(
       code: json['code'],
      result: (json as List).map((e) => CityResult.fromJson(e)).toList(),
      shortMessage: json['error'],
    );
  }
}

class CityResult {
  int id;
  String name;
  CityResult({this.id, this.name});

  factory CityResult.fromJson(Map<String, dynamic> json) {
    return CityResult(
      id: json['id'] ?? 0,
      name: json['city'] ?? "",
    );
  }
}
