import 'dart:convert';
import 'package:claradonaldson_app/helpers/string_extension.dart';

class MemberListResponse {
    int? status;
    bool? success;
    List<Datum>? data;

    MemberListResponse({
        this.status,
        this.success,
        this.data,
    });

    factory MemberListResponse.fromRawJson(String str) => MemberListResponse.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory MemberListResponse.fromJson(Map<String, dynamic> json) => MemberListResponse(
        status: json["status"],
        success: json["success"],
        data: json["data"] == null ? [] : List<Datum>.from(json["data"]!.map((x) => Datum.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "status": status,
        "success": success,
        "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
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
        userId: json["user_id"],
        fullName: json["full_name"]?.toString().toTitleCase(),
        image: json["image"],
        permission: json["permission"],
        joinedAt: json["joined_at"] == null ? null : DateTime.parse(json["joined_at"]),
    );

    Map<String, dynamic> toJson() => {
        "user_id": userId,
        "full_name": fullName,
        "image": image,
        "permission": permission,
        "joined_at": joinedAt?.toIso8601String(),
    };
}
