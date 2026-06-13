import 'dart:convert';
import 'package:claradonaldson_app/helpers/string_extension.dart';

class ProfileResponse {
    int? status;
    bool? success;
    String? message;
    Data? data;

    ProfileResponse({
        this.status,
        this.success,
        this.message,
        this.data,
    });

    ProfileResponse copyWith({
        int? status,
        bool? success,
        String? message,
        Data? data,
    }) => 
        ProfileResponse(
            status: status ?? this.status,
            success: success ?? this.success,
            message: message ?? this.message,
            data: data ?? this.data,
        );

    factory ProfileResponse.fromRawJson(String str) => ProfileResponse.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory ProfileResponse.fromJson(Map<String, dynamic> json) => ProfileResponse(
        status: json["status"],
        success: json["success"],
        message: json["message"],
        data: json["data"] == null ? null : Data.fromJson(json["data"]),
    );

    Map<String, dynamic> toJson() => {
        "status": status,
        "success": success,
        "message": message,
        "data": data?.toJson(),
    };
}

class Data {
    String? id;
    String? fullName;
    String? email;
    String? phoneNumber;
    String? avatar;
    String? address;
    DateTime? createdAt;
    DateTime? updatedAt;

    Data({
        this.id,
        this.fullName,
        this.email,
        this.phoneNumber,
        this.avatar,
        this.address,
        this.createdAt,
        this.updatedAt,
    });

    Data copyWith({
        String? id,
        String? fullName,
        String? email,
        String? phoneNumber,
        String? avatar,
        String? address,
        DateTime? createdAt,
        DateTime? updatedAt,
    }) => 
        Data(
            id: id ?? this.id,
            fullName: fullName ?? this.fullName,
            email: email ?? this.email,
            phoneNumber: phoneNumber ?? this.phoneNumber,
            avatar: avatar ?? this.avatar,
            address: address ?? this.address,
            createdAt: createdAt ?? this.createdAt,
            updatedAt: updatedAt ?? this.updatedAt,
        );

    factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Data.fromJson(Map<String, dynamic> json) => Data(
        id: json["id"],
        fullName: json["full_name"]?.toString().toTitleCase(),
        email: json["email"],
        phoneNumber: json["phone_number"],
        avatar: json["avatar"],
        address: json["address"],
        createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "full_name": fullName,
        "email": email,
        "phone_number": phoneNumber,
        "avatar": avatar,
        "address": address,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
    };
}
