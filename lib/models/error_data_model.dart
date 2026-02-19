import 'dart:convert';

class ErrorDataModel {
  final String userMsg;
  final String devMsg;

  ErrorDataModel({required this.userMsg, required this.devMsg});

  factory ErrorDataModel.fromRawJson(String str) =>
      ErrorDataModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ErrorDataModel.fromJson(Map<String, dynamic> json) =>
      ErrorDataModel(userMsg: json["UserMsg"], devMsg: json["DevMsg"]);

  Map<String, dynamic> toJson() => {"UserMsg": userMsg, "DevMsg": devMsg};
}
