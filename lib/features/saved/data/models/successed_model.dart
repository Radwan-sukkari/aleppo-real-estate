// To parse this JSON data, do
//
//     final successModel = successModelFromJson(jsonString);

import 'dart:convert';

SuccessModel successModelFromJson(str) => SuccessModel.fromJson(str);

String successModelToJson(SuccessModel data) => json.encode(data.toJson());

class SuccessModel {
  final String message;

  SuccessModel({
    required this.message,
  });

  factory SuccessModel.fromJson(Map<String, dynamic> json) => SuccessModel(
        message: json["message"],
      );

  Map<String, dynamic> toJson() => {
        "message": message,
      };
}
