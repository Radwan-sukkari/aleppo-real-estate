// To parse this JSON data, do
//
//     final seeMoreModel = seeMoreModelFromJson(jsonString);

import 'dart:convert';

SeeMoreModel seeMoreModelFromJson(str) => SeeMoreModel.fromJson(str);

String seeMoreModelToJson(SeeMoreModel data) => json.encode(data.toJson());

class SeeMoreModel {
  final MetaData metaData;
  final List<Estate> estates;

  SeeMoreModel({
    required this.metaData,
    required this.estates,
  });

  factory SeeMoreModel.fromJson(Map<String, dynamic> json) => SeeMoreModel(
        metaData: MetaData.fromJson(json["metaData"]),
        estates:
            List<Estate>.from(json["estates"].map((x) => Estate.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "metaData": metaData.toJson(),
        "estates": List<dynamic>.from(estates.map((x) => x.toJson())),
      };
}

class Estate {
  final int id;
  final String? name;
  final String? description;
  final String estateIs;
  final String slug;
  final int? price;
  final String? type;
  final String? city;
  final String? code;
  final String? neighborhood;
  final bool isSaved;
  final PrimaryImage? primaryImage;
  final DateTime createdAt;

  Estate({
    required this.id,
    required this.name,
    required this.description,
    required this.estateIs,
    required this.slug,
    required this.price,
    required this.type,
    required this.city,
    required this.code,
    required this.neighborhood,
    required this.isSaved,
    required this.primaryImage,
    required this.createdAt,
  });

  factory Estate.fromJson(Map<String, dynamic> json) => Estate(
        id: json["id"],
        name: json["name"],
        description: json["description"],
        estateIs: json["is"],
        slug: json["slug"],
        price: json["price"],
        type: json["type"],
        city: json["city"],
        code: json["code"],
        neighborhood: json["neighborhood"],
        isSaved: json["isSaved"],
        primaryImage: PrimaryImage.fromJson(json["primaryImage"]),
        createdAt: DateTime.parse(json["createdAt"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "description": description,
        "is": estateIs,
        "slug": slug,
        "price": price,
        "type": type,
        "city": city,
        "code": code,
        "neighborhood": neighborhood,
        "isSaved": isSaved,
        "primaryImage": primaryImage?.toJson(),
        "createdAt": createdAt.toIso8601String(),
      };
}

class PrimaryImage {
  final int id;
  final String name;
  final String fileName;
  final String collection;
  final String? url;
  final String size;

  PrimaryImage({
    required this.id,
    required this.name,
    required this.fileName,
    required this.collection,
    required this.url,
    required this.size,
  });

  factory PrimaryImage.fromJson(Map<String, dynamic> json) => PrimaryImage(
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

class MetaData {
  final int? currentPage;
  final String? firstPageUrl;
  final int? from;
  final int? lastPage;
  final String? lastPageUrl;
  final List<Link> links;
  final dynamic? nextPageUrl;
  final String? path;
  final int? perPage;
  final dynamic? prevPageUrl;
  final int? to;
  final int? total;

  MetaData({
    required this.currentPage,
    required this.firstPageUrl,
    required this.from,
    required this.lastPage,
    required this.lastPageUrl,
    required this.links,
    required this.nextPageUrl,
    required this.path,
    required this.perPage,
    required this.prevPageUrl,
    required this.to,
    required this.total,
  });

  factory MetaData.fromJson(Map<String, dynamic> json) => MetaData(
        currentPage: json["current_page"],
        firstPageUrl: json["first_page_url"],
        from: json["from"],
        lastPage: json["last_page"],
        lastPageUrl: json["last_page_url"],
        links: List<Link>.from(json["links"].map((x) => Link.fromJson(x))),
        nextPageUrl: json["next_page_url"],
        path: json["path"],
        perPage: json["per_page"],
        prevPageUrl: json["prev_page_url"],
        to: json["to"],
        total: json["total"],
      );

  Map<String, dynamic> toJson() => {
        "current_page": currentPage,
        "first_page_url": firstPageUrl,
        "from": from,
        "last_page": lastPage,
        "last_page_url": lastPageUrl,
        "links": List<dynamic>.from(links.map((x) => x.toJson())),
        "next_page_url": nextPageUrl,
        "path": path,
        "per_page": perPage,
        "prev_page_url": prevPageUrl,
        "to": to,
        "total": total,
      };
}

class Link {
  final String? url;
  final String? label;
  final bool? active;

  Link({
    required this.url,
    required this.label,
    required this.active,
  });

  factory Link.fromJson(Map<String, dynamic> json) => Link(
        url: json["url"],
        label: json["label"],
        active: json["active"],
      );

  Map<String, dynamic> toJson() => {
        "url": url,
        "label": label,
        "active": active,
      };
}
