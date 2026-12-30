// To parse this JSON data, do
//
//     final editProfileModel = editProfileModelFromJson(jsonString);

import 'dart:convert';

SavedEstatesModel editProfileModelFromJson(str) => SavedEstatesModel.fromJson(str);

String editProfileModelToJson(SavedEstatesModel data) => json.encode(data.toJson());

class SavedEstatesModel {
  final List<SavedEstate> data;

  SavedEstatesModel({
    required this.data,
  });

  factory SavedEstatesModel.fromJson(Map<String, dynamic> json) => SavedEstatesModel(
        data: List<SavedEstate>.from(json["data"].map((x) => SavedEstate.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "data": List<dynamic>.from(data.map((x) => x.toJson())),
      };
}

class Attribute {
  int? id;
  String? name;
  String? value;
  Image? image;
  String? createdAt;

  Attribute({
    this.id,
    this.name,
    this.value,
    this.image,
    this.createdAt,
  });

  factory Attribute.fromJson(Map<String, dynamic> json) => Attribute(
        id: json["id"],
        name: json["name"],
        value: json["value"],
        image: json["image"] == null ? null : Image.fromJson(json["image"]),
        createdAt: json["createdAt"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "value": value,
        "image": image?.toJson(),
        "createdAt": createdAt,
      };
}

class SavedEstate {
  final int id;
  final String? name;
  final String? description;

  // final String datumIs;
  final String slug;

  // final int isActive;
  // final int inHomePage;
  final int? price;
  final String type;
  final String? city;
  final String? code;
  final String? neighborhood;
  final bool isSaved;
  List<Attribute>? attributes;

//  final List<Image> images;
  final Image? primaryImage;

  // final DateTime createdAt;
  // final DateTime updatedAt;
  // final dynamic deletedAt;

  SavedEstate({
    required this.id,
    required this.name,
    required this.description,
    //  required this.datumIs,
    required this.slug,
    //  required this.isActive,
    //  required this.inHomePage,
    required this.price,
    required this.type,
    required this.city,
    required this.code,
    required this.neighborhood,
    required this.isSaved,
    this.attributes,
    //  required this.images,
    required this.primaryImage,
    //   required this.createdAt,
    //   required this.updatedAt,
//    required this.deletedAt,
  });

  factory SavedEstate.fromJson(Map<String, dynamic> json) => SavedEstate(
        id: json["id"],
        name: json["name"],
        description: json["description"],
        //  datumIs: json["is"],
        slug: json["slug"],
        //  isActive: json["isActive"],
        // inHomePage: json["inHomePage"],
        price: json["price"],
        type: json["type"],
        city: json["city"],
        attributes: json["attributes"] == null ? [] : List<Attribute>.from(json["attributes"]!.map((x) => Attribute.fromJson(x))),
        code: json["code"],
        neighborhood: json["neighborhood"],
        isSaved: json["isSaved"],
        //   images: List<Image>.from(json["images"].map((x) => Image.fromJson(x))),
        primaryImage: json["primaryImage"] == null ? null : Image.fromJson(json["primaryImage"]),
        // createdAt: DateTime.parse(json["createdAt"]),
        //  updatedAt: DateTime.parse(json["updatedAt"]),
        //   deletedAt: json["deletedAt"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "description": description,
        // "is": datumIs,
        "slug": slug,
        // "isActive": isActive,
        //  "inHomePage": inHomePage,
        "price": price,
        "attributes": attributes == null ? [] : List<dynamic>.from(attributes!.map((x) => x.toJson())),
        "type": type,
        "city": city,
        "code": code,
        "neighborhood": neighborhood,
        "isSaved": isSaved,
        //  "images": List<dynamic>.from(images.map((x) => x.toJson())),
        "primaryImage": primaryImage == null ? null : primaryImage!.toJson(),
        //  "createdAt": createdAt.toIso8601String(),
        //  "updatedAt": updatedAt.toIso8601String(),
        //  "deletedAt": deletedAt,
      };
}

class Image {
  final int id;
  final String name;
  final String fileName;
  final String collection;
  final String? url;
  final String size;

  Image({
    required this.id,
    required this.name,
    required this.fileName,
    required this.collection,
    required this.url,
    required this.size,
  });

  factory Image.fromJson(Map<String, dynamic> json) => Image(
        id: json["id"],
        name: json["name"],
        fileName: json["fileName"],
        collection: json["collection"],
        url: json["url"],
        size: json["size"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "fileName": fileName,
        "collection": collection,
        "url": url,
        "size": size,
      };
}
