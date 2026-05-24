import 'dart:convert';

class NotificationResponse {
    int? status;
    bool? success;
    String? message;
    List<Datum>? data;

    NotificationResponse({
        this.status,
        this.success,
        this.message,
        this.data,
    });

    NotificationResponse copyWith({
        int? status,
        bool? success,
        String? message,
        List<Datum>? data,
    }) => 
        NotificationResponse(
            status: status ?? this.status,
            success: success ?? this.success,
            message: message ?? this.message,
            data: data ?? this.data,
        );

    factory NotificationResponse.fromRawJson(String str) => NotificationResponse.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory NotificationResponse.fromJson(Map<String, dynamic> json) => NotificationResponse(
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
    String? title;
    String? message;
    String? notificationType;
    bool? isRead;
    DateTime? createdAt;
    bool? isInvited;
    String? token;

    Datum({
        this.id,
        this.title,
        this.message,
        this.notificationType,
        this.isRead,
        this.createdAt,
        this.isInvited,
        this.token,
    });

    Datum copyWith({
        int? id,
        String? title,
        String? message,
        String? notificationType,
        bool? isRead,
        DateTime? createdAt,
        bool? isInvited,
        String? token,
    }) => 
        Datum(
            id: id ?? this.id,
            title: title ?? this.title,
            message: message ?? this.message,
            notificationType: notificationType ?? this.notificationType,
            isRead: isRead ?? this.isRead,
            createdAt: createdAt ?? this.createdAt,
            isInvited: isInvited ?? this.isInvited,
            token: token ?? this.token,
        );

    factory Datum.fromRawJson(String str) => Datum.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        id: json["id"],
        title: json["title"],
        message: json["message"],
        notificationType: json["notification_type"],
        isRead: json["is_read"],
        createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
        isInvited: json["is_invited"],
        token: json["token"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "title": title,
        "message": message,
        "notification_type": notificationType,
        "is_read": isRead,
        "created_at": createdAt?.toIso8601String(),
        "is_invited": isInvited,
        "token": token,
    };
}
