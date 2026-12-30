// To parse this JSON data, do
//
//     final searchModel = searchModelFromJson(jsonString);

import 'dart:convert';

SearchModel searchModelFromJson(str) => SearchModel.fromJson(str);

String searchModelToJson(SearchModel data) => json.encode(data.toJson());

class SearchModel {
  MetaData? metaData;
  List<Estate>? estates;

  SearchModel({
    this.metaData,
    this.estates,
  });

  factory SearchModel.fromJson(Map<String, dynamic> json) => SearchModel(
    metaData: json["metaData"] == null ? null : MetaData.fromJson(json["metaData"]),
    estates: json["estates"] == null ? [] : List<Estate>.from(json["estates"]!.map((x) => Estate.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "metaData": metaData?.toJson(),
    "estates": estates == null ? [] : List<dynamic>.from(estates!.map((x) => x.toJson())),
  };
}

class Estate {
  int? id;
  String? name;
  String? description;
  String? estateIs;
  String? slug;
  int? price;
  String? type;
  String? city;
  String? code;
  String? neighborhood;
  dynamic address;
  bool? isSaved;
  List<Image>? images;
  Image? primaryImage;
  List<Attribute>? attributes;
  List<Filter>? filters;
  String? createdAt;

  Estate({
    this.id,
    this.name,
    this.description,
    this.estateIs,
    this.slug,
    this.price,
    this.type,
    this.city,
    this.code,
    this.neighborhood,
    this.address,
    this.isSaved,
    this.images,
    this.primaryImage,
    this.attributes,
    this.filters,
    this.createdAt,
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
    address: json["address"],
    isSaved: json["isSaved"],
    images: json["images"] == null ? [] : List<Image>.from(json["images"]!.map((x) => Image.fromJson(x))),
    primaryImage: json["primaryImage"] == null ? null : Image.fromJson(json["primaryImage"]),
    attributes: json["attributes"] == null ? [] : List<Attribute>.from(json["attributes"]!.map((x) => Attribute.fromJson(x))),
    filters: json["filters"] == null ? [] : List<Filter>.from(json["filters"]!.map((x) => Filter.fromJson(x))),
    createdAt: json["createdAt"],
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
    "address": address,
    "isSaved": isSaved,
    "images": images == null ? [] : List<dynamic>.from(images!.map((x) => x.toJson())),
    "primaryImage": primaryImage?.toJson(),
    "attributes": attributes == null ? [] : List<dynamic>.from(attributes!.map((x) => x.toJson())),
    "filters": filters == null ? [] : List<dynamic>.from(filters!.map((x) => x.toJson())),
    "createdAt": createdAt,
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

class Filter {
  int? id;
  String? name;
  String? description;
  String? slug;
  dynamic image;
  String? createdAt;

  Filter({
    this.id,
    this.name,
    this.description,
    this.slug,
    this.image,
    this.createdAt,
  });

  factory Filter.fromJson(Map<String, dynamic> json) => Filter(
    id: json["id"],
    name: json["name"],
    description: json["description"],
    slug: json["slug"],
    image: json["image"],
    createdAt: json["createdAt"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "description": description,
    "slug": slug,
    "image": image,
    "createdAt": createdAt,
  };
}

class MetaData {
  int? currentPage;
  String? firstPageUrl;
  int? from;
  int? lastPage;
  String? lastPageUrl;
  List<Link>? links;
  dynamic nextPageUrl;
  String? path;
  int? perPage;
  dynamic prevPageUrl;
  int? to;
  int? total;

  MetaData({
    this.currentPage,
    this.firstPageUrl,
    this.from,
    this.lastPage,
    this.lastPageUrl,
    this.links,
    this.nextPageUrl,
    this.path,
    this.perPage,
    this.prevPageUrl,
    this.to,
    this.total,
  });

  factory MetaData.fromJson(Map<String, dynamic> json) => MetaData(
    currentPage: json["current_page"],
    firstPageUrl: json["first_page_url"],
    from: json["from"],
    lastPage: json["last_page"],
    lastPageUrl: json["last_page_url"],
    links: json["links"] == null ? [] : List<Link>.from(json["links"]!.map((x) => Link.fromJson(x))),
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
    "links": links == null ? [] : List<dynamic>.from(links!.map((x) => x.toJson())),
    "next_page_url": nextPageUrl,
    "path": path,
    "per_page": perPage,
    "prev_page_url": prevPageUrl,
    "to": to,
    "total": total,
  };
}

class Link {
  String? url;
  String? label;
  bool? active;

  Link({
    this.url,
    this.label,
    this.active,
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
