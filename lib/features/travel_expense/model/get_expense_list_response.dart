import 'dart:convert';
import 'package:claradonaldson_app/helpers/string_extension.dart';

class GetExpenseListResponse {
    int? status;
    bool? success;
    String? message;
    List<Datum>? data;

    GetExpenseListResponse({
        this.status,
        this.success,
        this.message,
        this.data,
    });

    factory GetExpenseListResponse.fromRawJson(String str) => GetExpenseListResponse.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory GetExpenseListResponse.fromJson(Map<String, dynamic> json) => GetExpenseListResponse(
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
    String? image;
    String? tripName;
    String? destination;
    DateTime? startDate;
    DateTime? endDate;
    String? dateRange;
    String? description;
    String? status;
    DateTime? createdAt;
    DateTime? updatedAt;
    int? totalTodos;
    int? completedTodos;
    String? display;
    List<Member>? members;

    Datum({
        this.id,
        this.user,
        this.image,
        this.tripName,
        this.destination,
        this.startDate,
        this.endDate,
        this.dateRange,
        this.description,
        this.status,
        this.createdAt,
        this.updatedAt,
        this.totalTodos,
        this.completedTodos,
        this.display,
        this.members,
    });

    factory Datum.fromRawJson(String str) => Datum.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        id: json["id"],
        user: json["user"],
        image: json["image"],
        tripName: json["trip_name"],
        destination: json["destination"],
        startDate: json["start_date"] == null ? null : DateTime.parse(json["start_date"]),
        endDate: json["end_date"] == null ? null : DateTime.parse(json["end_date"]),
        dateRange: json["date_range"],
        description: json["description"],
        status: json["status"],
        createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
        totalTodos: json["total_todos"],
        completedTodos: json["completed_todos"],
        display: json["display"],
        members: json["members"] == null ? [] : List<Member>.from(json["members"]!.map((x) => Member.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "user": user,
        "image": image,
        "trip_name": tripName,
        "destination": destination,
        "start_date": "${startDate!.year.toString().padLeft(4, '0')}-${startDate!.month.toString().padLeft(2, '0')}-${startDate!.day.toString().padLeft(2, '0')}",
        "end_date": "${endDate!.year.toString().padLeft(4, '0')}-${endDate!.month.toString().padLeft(2, '0')}-${endDate!.day.toString().padLeft(2, '0')}",
        "date_range": dateRange,
        "description": description,
        "status": status,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
        "total_todos": totalTodos,
        "completed_todos": completedTodos,
        "display": display,
        "members": members == null ? [] : List<dynamic>.from(members!.map((x) => x.toJson())),
    };
}

class Member {
    String? userId;
    String? fullName;
    String? image;
    String? permission;

    Member({
        this.userId,
        this.fullName,
        this.image,
        this.permission,
    });

    factory Member.fromRawJson(String str) => Member.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Member.fromJson(Map<String, dynamic> json) => Member(
        userId: json["user_id"],
        fullName: json["full_name"]?.toString().toTitleCase(),
        image: json["image"],
        permission: json["permission"],
    );

    Map<String, dynamic> toJson() => {
        "user_id": userId,
        "full_name": fullName,
        "image": image,
        "permission": permission,
    };
}
