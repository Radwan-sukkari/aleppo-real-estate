// To parse this JSON data, do
//
//     final attributesModel = attributesModelFromJson(jsonString);

import 'dart:convert';

AttributesModel attributesModelFromJson(str) => AttributesModel.fromJson(str);

String attributesModelToJson(AttributesModel data) => json.encode(data.toJson());

class AttributesModel {
  List<Datum>? data;

  AttributesModel({
    this.data,
  });

  factory AttributesModel.fromJson(Map<String, dynamic> json) => AttributesModel(
    data: json["data"] == null ? [] : List<Datum>.from(json["data"]!.map((x) => Datum.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
  };
}

class Datum {
  int? id;
  String? name;
  List<String>? options;
  dynamic image;
  String? createdAt;

  Datum({
    this.id,
    this.name,
    this.options,
    this.image,
    this.createdAt,
  });

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
    id: json["id"],
    name: json["name"],
    options: json["options"] == null ? [] : List<String>.from(json["options"]!.map((x) => x)),
    image: json["image"],
    createdAt: json["createdAt"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "options": options == null ? [] : List<dynamic>.from(options!.map((x) => x)),
    "image": image,
    "createdAt": createdAt,
  };
}
