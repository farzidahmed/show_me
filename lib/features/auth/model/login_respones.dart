import 'dart:convert';
import 'package:claradonaldson_app/helpers/string_extension.dart';

class LoginResponse {
    int? status;
    bool? success;
    String? message;
    Data? data;

    LoginResponse({
        this.status,
        this.success,
        this.message,
        this.data,
    });

    LoginResponse copyWith({
        int? status,
        bool? success,
        String? message,
        Data? data,
    }) => 
        LoginResponse(
            status: status ?? this.status,
            success: success ?? this.success,
            message: message ?? this.message,
            data: data ?? this.data,
        );

    factory LoginResponse.fromRawJson(String str) => LoginResponse.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory LoginResponse.fromJson(Map<String, dynamic> json) => LoginResponse(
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
    String? access;
    String? refresh;
    User? user;

    Data({
        this.access,
        this.refresh,
        this.user,
    });

    Data copyWith({
        String? access,
        String? refresh,
        User? user,
    }) => 
        Data(
            access: access ?? this.access,
            refresh: refresh ?? this.refresh,
            user: user ?? this.user,
        );

    factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Data.fromJson(Map<String, dynamic> json) => Data(
        access: json["access"],
        refresh: json["refresh"],
        user: json["user"] == null ? null : User.fromJson(json["user"]),
    );

    Map<String, dynamic> toJson() => {
        "access": access,
        "refresh": refresh,
        "user": user?.toJson(),
    };
}

class User {
    String? id;
    String? email;
    String? fullName;
    String? phoneNumber;

    User({
        this.id,
        this.email,
        this.fullName,
        this.phoneNumber,
    });

    User copyWith({
        String? id,
        String? email,
        String? fullName,
        String? phoneNumber,
    }) => 
        User(
            id: id ?? this.id,
            email: email ?? this.email,
            fullName: fullName ?? this.fullName,
            phoneNumber: phoneNumber ?? this.phoneNumber,
        );

    factory User.fromRawJson(String str) => User.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory User.fromJson(Map<String, dynamic> json) => User(
        id: json["id"],
        email: json["email"],
        fullName: json["full_name"]?.toString().toTitleCase(),
        phoneNumber: json["phone_number"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "email": email,
        "full_name": fullName,
        "phone_number": phoneNumber,
    };
}
