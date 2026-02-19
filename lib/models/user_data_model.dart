import 'dart:convert';

class UserDataModel {
    final Data data;
    final String token;

    UserDataModel({
        required this.data,
        required this.token,
    });

    factory UserDataModel.fromRawJson(String str) => UserDataModel.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory UserDataModel.fromJson(Map<String, dynamic> json) => UserDataModel(
        data: Data.fromJson(json["data"]),
        token: json["token"],
    );

    Map<String, dynamic> toJson() => {
        "data": data.toJson(),
        "token": token,
    };
}

class Data {
    final String userId;
    final String userEmail;
    final String userPassword;
    final String userFullname;
    final DateTime userCreatedAt;
    final DateTime userUpdatedAt;
    final String userAccountStatus;
    final String userContact;

    Data({
        required this.userId,
        required this.userEmail,
        required this.userPassword,
        required this.userFullname,
        required this.userCreatedAt,
        required this.userUpdatedAt,
        required this.userAccountStatus,
        required this.userContact,
    });

    factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Data.fromJson(Map<String, dynamic> json) => Data(
        userId: json["UserId"],
        userEmail: json["UserEmail"],
        userPassword: json["UserPassword"],
        userFullname: json["UserFullname"],
        userCreatedAt: DateTime.parse(json["UserCreatedAt"]),
        userUpdatedAt: DateTime.parse(json["UserUpdatedAt"]),
        userAccountStatus: json["UserAccountStatus"],
        userContact: json["UserContact"],
    );

    Map<String, dynamic> toJson() => {
        "UserId": userId,
        "UserEmail": userEmail,
        "UserPassword": userPassword,
        "UserFullname": userFullname,
        "UserCreatedAt": userCreatedAt.toIso8601String(),
        "UserUpdatedAt": userUpdatedAt.toIso8601String(),
        "UserAccountStatus": userAccountStatus,
        "UserContact": userContact,
    };
}
