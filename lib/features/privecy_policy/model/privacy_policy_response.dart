import 'dart:convert';

class PrivecyPolicyResponse {
    int? status;
    bool? success;
    Data? data;
    String? message;

    PrivecyPolicyResponse({
        this.status,
        this.success,
        this.data,
        this.message,
    });

    factory PrivecyPolicyResponse.fromRawJson(String str) => PrivecyPolicyResponse.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory PrivecyPolicyResponse.fromJson(Map<String, dynamic> json) => PrivecyPolicyResponse(
        status: json["status"],
        success: json["success"],
        data: json["data"] == null ? null : Data.fromJson(json["data"]),
        message: json["message"],
    );

    Map<String, dynamic> toJson() => {
        "status": status,
        "success": success,
        "data": data?.toJson(),
        "message": message,
    };
}

class Data {
    int? id;
    String? title;
    DateTime? effectiveDate;
    String? content;
    String? version;
    bool? isActive;
    DateTime? updatedAt;

    Data({
        this.id,
        this.title,
        this.effectiveDate,
        this.content,
        this.version,
        this.isActive,
        this.updatedAt,
    });

    factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Data.fromJson(Map<String, dynamic> json) => Data(
        id: json["id"],
        title: json["title"],
        effectiveDate: json["effective_date"] == null ? null : DateTime.parse(json["effective_date"]),
        content: json["content"],
        version: json["version"],
        isActive: json["is_active"],
        updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "title": title,
        "effective_date": "${effectiveDate!.year.toString().padLeft(4, '0')}-${effectiveDate!.month.toString().padLeft(2, '0')}-${effectiveDate!.day.toString().padLeft(2, '0')}",
        "content": content,
        "version": version,
        "is_active": isActive,
        "updated_at": updatedAt?.toIso8601String(),
    };
}
