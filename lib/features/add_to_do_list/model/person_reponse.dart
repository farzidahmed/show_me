import 'dart:convert';
import 'package:claradonaldson_app/helpers/string_extension.dart';

class PersonResponse {
  int? status;
  bool? success;
  List<Datum>? data;

  PersonResponse({this.status, this.success, this.data});

  factory PersonResponse.fromRawJson(String str) =>
      PersonResponse.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory PersonResponse.fromJson(Map<String, dynamic> json) {
    List<Datum> datumList = [];

    if (json["data"] != null) {
      // Case 1: data is a List
      if (json["data"] is List) {
        datumList =
            (json["data"] as List)
                .whereType<Map<String, dynamic>>() // only objects
                .map((x) => Datum.fromJson(x))
                .toList();
      }
      // Case 2: data is a Map
      else if (json["data"] is Map) {
        datumList =
            (json["data"] as Map<String, dynamic>).entries
                .where((e) => e.value is Map<String, dynamic>) // only objects
                .map((e) => Datum.fromJson(e.value as Map<String, dynamic>))
                .toList();
      }
    }

    return PersonResponse(
      status: json["status"],
      success: json["success"],
      data: datumList,
    );
  }

  Map<String, dynamic> toJson() => {
    "status": status,
    "success": success,
    "data":
        data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
  };
}

class Datum {
  String? userId;
  String? fullName;
  String? image;
  String? permission;
  DateTime? joinedAt;

  Datum({
    this.userId,
    this.fullName,
    this.image,
    this.permission,
    this.joinedAt,
  });

  factory Datum.fromRawJson(String str) => Datum.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
    userId: json["user_id"]?.toString(),
    fullName: json["full_name"]?.toString().toTitleCase(),
    image: json["image"]?.toString(),
    permission: json["permission"]?.toString(),
    joinedAt:
        json["joined_at"] == null
            ? null
            : DateTime.tryParse(json["joined_at"].toString()),
  );

  Map<String, dynamic> toJson() => {
    "user_id": userId,
    "full_name": fullName,
    "image": image,
    "permission": permission,
    "joined_at": joinedAt?.toIso8601String(),
  };
}
