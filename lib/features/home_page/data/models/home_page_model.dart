// To parse this JSON data, do
//
//     final homePageModel = homePageModelFromJson(jsonString);

import 'dart:convert';

HomePageModel homePageModelFromJson(str) => HomePageModel.fromJson(str);

String homePageModelToJson(HomePageModel data) => json.encode(data.toJson());

class HomePageModel {
  final List<Category> categories;
  final List<RecentlyAdded> recentlyAdded;
  final List<RecentlyAdded> investmentsEstates;
  final List<RecentlyAdded> urgentEstates;

  HomePageModel({
    required this.categories,
    required this.recentlyAdded,
    required this.investmentsEstates,
    required this.urgentEstates,
  });

  factory HomePageModel.fromJson(Map<String, dynamic> json) => HomePageModel(
        categories: List<Category>.from(json["categories"].map((x) => Category.fromJson(x))),
        recentlyAdded: List<RecentlyAdded>.from(json["recentlyAdded"].map((x) => RecentlyAdded.fromJson(x))),
        investmentsEstates: List<RecentlyAdded>.from(json["investmentsEstates"].map((x) => RecentlyAdded.fromJson(x))),
        urgentEstates: List<RecentlyAdded>.from(json["urgentEstates"].map((x) => RecentlyAdded.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "categories": List<dynamic>.from(categories.map((x) => x.toJson())),
        "recentlyAdded": List<dynamic>.from(recentlyAdded.map((x) => x.toJson())),
        "investmentsEstates": List<dynamic>.from(investmentsEstates.map((x) => x.toJson())),
        "urgentEstates": List<dynamic>.from(urgentEstates.map((x) => x.toJson())),
      };
}

class Category {
  final int id;
  final String? name;

  // final String slug;
//  final String description;
  final PrimaryImage? primaryImage;

  // final DateTime createdAt;

  Category({
    required this.id,
    required this.name,
    //  required this.slug,
    // required this.description,
    required this.primaryImage,
    //  required this.createdAt,
  });

  factory Category.fromJson(Map<String, dynamic> json) => Category(
        id: json["id"],
        name: json["name"],
        //  slug: json["slug"],
        //  description: json["description"],
        primaryImage: json["primaryImage"] == null ? null : PrimaryImage.fromJson(json["primaryImage"]),
        //  createdAt: DateTime.parse(json["createdAt"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        // "slug": slug,
        // "description": description,
        "primaryImage": primaryImage?.toJson(),
        // "createdAt": createdAt.toIso8601String(),
      };
}

class PrimaryImage {
  //final int id;
  // final String ?name;
//  final String? fileName;
  // final String ?collection;
  final String? url;

  // final String ?size;

  PrimaryImage({
    //   required this.id,
    //  required this.name,
    //  required this.fileName,
    //  required this.collection,
    required this.url,
    //  required this.size,
  });

  factory PrimaryImage.fromJson(Map<String, dynamic> json) => PrimaryImage(
        //  id: json["id"],
        //  name: json["name"],
        //  fileName: json["fileName"],
        //  collection: json["collection"],
        url: json["url"],
        //  size: json["size"],
      );

  Map<String, dynamic> toJson() => {
        //    "id": id,
        //   "name": name,
        //    "fileName": fileName,
        //    "collection": collection,
        "url": url,
        // "size": size,
      };
}

class RecentlyAdded {
  final int id;
  final String? name;

  // final String? description;
  // final String investmentsEstateIs;
  final String slug;
  final int? price;
  final String? type;
  final String? city;
  final String? neighborhood;
  final bool isSaved;
  final PrimaryImage? primaryImage;

  // final DateTime createdAt;
  final String? code;

  RecentlyAdded({
    required this.id,
    required this.name,
    //  required this.description,
    //   required this.investmentsEstateIs,
    //   required this.slug,
    required this.price,
    required this.type,
    required this.city,
    required this.neighborhood,
    required this.isSaved,
    required this.slug,
    required this.primaryImage,
    // required this.createdAt,
    required this.code,
  });

  factory RecentlyAdded.fromJson(Map<String, dynamic> json) => RecentlyAdded(
        id: json["id"],
        name: json["name"],
        //   description: json["description"],
        //   investmentsEstateIs: json["is"],
        //   slug: json["slug"],
        price: json["price"],
        slug: json["slug"],
        type: json["type"],
        city: json["city"] == null ? '' : json['city'],
        neighborhood: json["neighborhood"] == null ? '' : json['neighborhood'],
        isSaved: json["isSaved"],
        primaryImage: json["primaryImage"] == null ? PrimaryImage(url: '') : PrimaryImage.fromJson(json["primaryImage"]),
        // createdAt: DateTime.parse(json["createdAt"]),
        code: json["code"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        //   "description": description,
        //   "is": investmentsEstateIs,
        //    "slug": slug,
        "price": price,
        "slug": slug,
        "type": type,
        "city": city,
        "neighborhood": neighborhood,
        "isSaved": isSaved,
        "primaryImage": primaryImage?.toJson(),
        //  "createdAt": createdAt.toIso8601String(),
        "code": code
      };
}
