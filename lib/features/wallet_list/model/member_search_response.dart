import 'dart:convert';
import 'package:claradonaldson_app/helpers/string_extension.dart';

class MemberSearchResponse {
    int? status;
    bool? success;
    String? message;
    List<Datum>? data;
    int? count;

    MemberSearchResponse({
        this.status,
        this.success,
        this.message,
        this.data,
        this.count,
    });

    factory MemberSearchResponse.fromRawJson(String str) => MemberSearchResponse.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory MemberSearchResponse.fromJson(Map<String, dynamic> json) => MemberSearchResponse(
        status: json["status"],
        success: json["success"],
        message: json["message"],
        data: json["data"] == null ? [] : List<Datum>.from(json["data"]!.map((x) => Datum.fromJson(x))),
        count: json["count"],
    );

    Map<String, dynamic> toJson() => {
        "status": status,
        "success": success,
        "message": message,
        "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
        "count": count,
    };
}

class Datum {
    String? id;
    String? email;
    String? fullName;
    String? phoneNumber;
    dynamic avatar;
    String? firstNameInitial;

    Datum({
        this.id,
        this.email,
        this.fullName,
        this.phoneNumber,
        this.avatar,
        this.firstNameInitial,
    });

    factory Datum.fromRawJson(String str) => Datum.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        id: json["id"],
        email: json["email"],
        fullName: json["full_name"]?.toString().toTitleCase(),
        phoneNumber: json["phone_number"],
        avatar: json["avatar"],
        firstNameInitial: json["first_name_initial"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "email": email,
        "full_name": fullName,
        "phone_number": phoneNumber,
        "avatar": avatar,
        "first_name_initial": firstNameInitial,
    };
}
