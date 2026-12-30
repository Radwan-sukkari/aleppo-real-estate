// To parse this JSON data, do
//
//     final estateDetailsModel = estateDetailsModelFromJson(jsonString);

import 'dart:convert';

EstateDetailsModel estateDetailsModelFromJson(str) => EstateDetailsModel.fromJson(str);

String estateDetailsModelToJson(EstateDetailsModel data) => json.encode(data.toJson());

class EstateDetailsModel {
  Data? data;

  EstateDetailsModel({
    this.data,
  });

  factory EstateDetailsModel.fromJson(Map<String, dynamic> json) => EstateDetailsModel(
    data: json["data"] == null ? null : Data.fromJson(json["data"]),
  );

  Map<String, dynamic> toJson() => {
    "data": data?.toJson(),
  };
}

class Data {
  int? id;
  String? name;
  String? description;
  String? slug;
  Image? primaryImage;
  int? isActive;
  int? inHomePage;
  int? price;
  String? type;
  String? dataIs;
  String? city;
  String? neighborhood;
  List<Image>? images;
  List<Attribute>? attributes;
  List<Category>? filters;
  Category? category;
  List<Owner>? owners;
  String? createdAt;
  String? updatedAt;
  String? deletedAt;
  String? code;

  Data({
    this.id,
    this.name,
    this.description,
    this.slug,
    this.primaryImage,
    this.isActive,
    this.inHomePage,
    this.price,
    this.type,
    this.dataIs,
    this.city,
    this.neighborhood,
    this.images,
    this.code,
    this.attributes,
    this.filters,
    this.category,
    this.owners,
    this.createdAt,
    this.updatedAt,
    this.deletedAt,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    id: json["id"],
    name: json["name"],
    description: json["description"],
    slug: json["slug"],
    code: json["code"],
    primaryImage: json["primaryImage"] == null ? null : Image.fromJson(json["primaryImage"]),
    isActive: json["isActive"],
    inHomePage: json["inHomePage"],
    price: json["price"],
    type: json["type"],
    dataIs: json["is"],
    city: json["city"],
    neighborhood: json["neighborhood"],
    images: json["images"] == null ? [] : List<Image>.from(json["images"]!.map((x) => Image.fromJson(x))),
    attributes: json["attributes"] == null ? [] : List<Attribute>.from(json["attributes"]!.map((x) => Attribute.fromJson(x))),
    filters: json["filters"] == null ? [] : List<Category>.from(json["filters"]!.map((x) => Category.fromJson(x))),
    category: json["category"] == null ? null : Category.fromJson(json["category"]),
    owners: json["owners"] == null ? [] : List<Owner>.from(json["owners"]!.map((x) => Owner.fromJson(x))),
    createdAt: json["createdAt"],
    updatedAt: json["updatedAt"],
    deletedAt: json["deletedAt"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "code": code,
    "description": description,
    "slug": slug,
    "primaryImage": primaryImage?.toJson(),
    "isActive": isActive,
    "inHomePage": inHomePage,
    "price": price,
    "type": type,
    "is": dataIs,
    "city": city,
    "neighborhood": neighborhood,
    "images": images == null ? [] : List<dynamic>.from(images!.map((x) => x.toJson())),
    "attributes": attributes == null ? [] : List<dynamic>.from(attributes!.map((x) => x.toJson())),
    "filters": filters == null ? [] : List<dynamic>.from(filters!.map((x) => x.toJson())),
    "category": category?.toJson(),
    "owners": owners == null ? [] : List<dynamic>.from(owners!.map((x) => x.toJson())),
    "createdAt": createdAt,
    "updatedAt": updatedAt,
    "deletedAt": deletedAt,
  };
}

class Attribute {
  int? id;
  String? name;
  String? type;
  int? categoryId;
  String? value;
  Image? image;
  String? createdAt;
  String? updatedAt;
  String? deletedAt;

  Attribute({
    this.id,
    this.name,
    this.type,
    this.categoryId,
    this.value,
    this.image,
    this.createdAt,
    this.updatedAt,
    this.deletedAt,
  });

  factory Attribute.fromJson(Map<String, dynamic> json) => Attribute(
    id: json["id"],
    name: json["name"],
    type: json["type"],
    categoryId: json["categoryId"],
    value: json["value"],
    image: json["image"] == null ? null : Image.fromJson(json["image"]),
    createdAt: json["createdAt"],
    updatedAt: json["updatedAt"],
    deletedAt: json["deletedAt"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "type": type,
    "categoryId": categoryId,
    "value": value,
    "image": image?.toJson(),
    "createdAt": createdAt,
    "updatedAt": updatedAt,
    "deletedAt": deletedAt,
  };
}

class Image {
  int? id;
  String? name;
  String? fileName;
  String? collection;
  String? url;
  String? size;

  Image({
    this.id,
    this.name,
    this.fileName,
    this.collection,
    this.url,
    this.size,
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

class Category {
  int? id;
  String? name;
  String? slug;
  String? description;
  Image? primaryImage;
  List<String>? estates;
  String? createdAt;
  String? updatedAt;
  String? deletedAt;
  String? example;
  List<String>? image;

  Category({
    this.id,
    this.name,
    this.slug,
    this.description,
    this.primaryImage,
    this.estates,
    this.createdAt,
    this.updatedAt,
    this.deletedAt,
    this.example,
    this.image,
  });

  factory Category.fromJson(Map<String, dynamic> json) => Category(
    id: json["id"],
    name: json["name"],
    slug: json["slug"],
    description: json["description"],
    primaryImage: json["primaryImage"] == null ? null : Image.fromJson(json["primaryImage"]),
    estates: json["estates"] == null ? [] : List<String>.from(json["estates"]!.map((x) => x)),
    createdAt: json["createdAt"],
    updatedAt: json["updatedAt"],
    deletedAt: json["deletedAt"],
    example: json["example"],
    image: json["image"] == null ? [] : List<String>.from(json["image"]!.map((x) => x)),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "slug": slug,
    "description": description,
    "primaryImage": primaryImage?.toJson(),
    "estates": estates == null ? [] : List<dynamic>.from(estates!.map((x) => x)),
    "createdAt": createdAt,
    "updatedAt": updatedAt,
    "deletedAt": deletedAt,
    "example": example,
    "image": image == null ? [] : List<dynamic>.from(image!.map((x) => x)),
  };
}

class Owner {
  int? id;
  String? fullName;
  String? phone;
  int? age;
  String? whatsAppPhone;
  Image? image;
  List<String>? estates;
  String? createdAt;
  String? updatedAt;
  String? deletedAt;

  Owner({
    this.id,
    this.fullName,
    this.phone,
    this.age,
    this.whatsAppPhone,
    this.image,
    this.estates,
    this.createdAt,
    this.updatedAt,
    this.deletedAt,
  });

  factory Owner.fromJson(Map<String, dynamic> json) => Owner(
    id: json["id"],
    fullName: json["fullName"],
    phone: json["phone"],
    age: json["age"],
    whatsAppPhone: json["whatsAppPhone"],
    image: json["image"] == null ? null : Image.fromJson(json["image"]),
    estates: json["estates"] == null ? [] : List<String>.from(json["estates"]!.map((x) => x)),
    createdAt: json["createdAt"],
    updatedAt: json["updatedAt"],
    deletedAt: json["deletedAt"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "fullName": fullName,
    "phone": phone,
    "age": age,
    "whatsAppPhone": whatsAppPhone,
    "image": image?.toJson(),
    "estates": estates == null ? [] : List<dynamic>.from(estates!.map((x) => x)),
    "createdAt": createdAt,
    "updatedAt": updatedAt,
    "deletedAt": deletedAt,
  };
}
