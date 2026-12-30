// To parse this JSON data, do
//
//     final authModel = authModelFromJson(jsonString);

AuthModel authModelFromJson(str) => AuthModel.fromJson(str);

class AuthModel {
  String? status;
  String? message;
  User? user;
  Authorisation? authorisation;

  AuthModel({
    this.status,
    this.user,
    this.message,
    this.authorisation,
  });

  factory AuthModel.fromJson(Map<String, dynamic> json) => AuthModel(
        status: json["status"],
        message: json["message"],
        user: json["user"] == null ? null : User.fromJson(json["user"]),
        authorisation: json["authorisation"] == null ? null : Authorisation.fromJson(json["authorisation"]),
      );
}

class Authorisation {
  String? token;
  String? type;

  Authorisation({
    this.token,
    this.type,
  });

  factory Authorisation.fromJson(Map<String, dynamic> json) => Authorisation(
        token: json["token"],
        type: json["type"],
      );
}

class User {
  String? phone;
  String? userName;

  User({
    this.phone,
    this.userName,
  });

  factory User.fromJson(Map<String, dynamic> json) => User(
        phone: json["phone"],
        userName: json["userName"],
      );
}
