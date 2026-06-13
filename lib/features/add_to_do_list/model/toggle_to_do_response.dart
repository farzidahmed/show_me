import 'dart:convert';
import 'package:claradonaldson_app/helpers/string_extension.dart';

class ToggleTodoResponse {
    int? status;
    bool? success;
    String? message;
    Data? data;

    ToggleTodoResponse({
        this.status,
        this.success,
        this.message,
        this.data,
    });

    factory ToggleTodoResponse.fromRawJson(String str) => ToggleTodoResponse.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory ToggleTodoResponse.fromJson(Map<String, dynamic> json) => ToggleTodoResponse(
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
    int? id;
    String? tripName;
    String? title;
    String? dueDate;
    String? assignedToUsername;
    String? notes;
    bool? isCompleted;

    Data({
        this.id,
        this.tripName,
        this.title,
        this.dueDate,
        this.assignedToUsername,
        this.notes,
        this.isCompleted,
    });

    factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Data.fromJson(Map<String, dynamic> json) => Data(
        id: json["id"],
        tripName: json["trip_name"],
        title: json["title"],
        dueDate: json["due_date"],
        assignedToUsername: json["assigned_to_username"]?.toString().toTitleCase(),
        notes: json["notes"],
        isCompleted: json["is_completed"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "trip_name": tripName,
        "title": title,
        "due_date": dueDate,
        "assigned_to_username": assignedToUsername,
        "notes": notes,
        "is_completed": isCompleted,
    };
}
