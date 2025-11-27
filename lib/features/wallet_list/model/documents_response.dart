import 'dart:convert';

class DocumentsResponse {
    int? status;
    bool? success;
    String? message;
    List<Datum>? data;

    DocumentsResponse({
        this.status,
        this.success,
        this.message,
        this.data,
    });

    factory DocumentsResponse.fromRawJson(String str) => DocumentsResponse.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory DocumentsResponse.fromJson(Map<String, dynamic> json) => DocumentsResponse(
        status: json["status"],
        success: json["success"],
        message: json["message"],
        data: json["data"] == null ? [] : List<Datum>.from(json["data"]!.map((x) => Datum.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "status": status,
        "success": success,
        "message": message,
        "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
    };
}

class Datum {
    int? id;
    String? user;
    String? userFullName;
    String? userAvatar;
    String? title;
    String? number;
    String? issueDate;
    String? expiryDate;
    String? location;
    dynamic file;
    String? notes;

    Datum({
        this.id,
        this.user,
        this.userFullName,
        this.userAvatar,
        this.title,
        this.number,
        this.issueDate,
        this.expiryDate,
        this.location,
        this.file,
        this.notes,
    });

    factory Datum.fromRawJson(String str) => Datum.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        id: json["id"],
        user: json["user"],
        userFullName: json["user_full_name"],
        userAvatar: json["user_avatar"],
        title: json["title"],
        number: json["number"],
        issueDate: json["issue_date"],
        expiryDate: json["expiry_date"],
        location: json["location"],
        file: json["file"],
        notes: json["notes"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "user": user,
        "user_full_name": userFullName,
        "user_avatar": userAvatar,
        "title": title,
        "number": number,
        "issue_date": issueDate,
        "expiry_date": expiryDate,
        "location": location,
        "file": file,
        "notes": notes,
    };
}
