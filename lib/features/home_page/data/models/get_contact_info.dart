// To parse this JSON data, do
//
//     final getContactInfo = getContactInfoFromJson(jsonString);

import 'dart:convert';

GetContactInfo getContactInfoFromJson(str) => GetContactInfo.fromJson(str);

String getContactInfoToJson(GetContactInfo data) => json.encode(data.toJson());

class GetContactInfo {
  String? telegramLink;
  String? whatsappLink;
  String? phone;

  GetContactInfo({
    this.telegramLink,
    this.whatsappLink,
    this.phone,
  });

  factory GetContactInfo.fromJson(Map<String, dynamic> json) => GetContactInfo(
    telegramLink: json["telegramLink"],
    whatsappLink: json["whatsappLink"],
    phone: json["phone"],
  );

  Map<String, dynamic> toJson() => {
    "telegramLink": telegramLink,
    "whatsappLink": whatsappLink,
    "phone": phone,
  };
}
