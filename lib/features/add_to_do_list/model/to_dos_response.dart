import 'dart:convert';
import 'package:claradonaldson_app/helpers/string_extension.dart';

class TodosResponse {
    int? status;
    bool? success;
    String? message;
    List<Datum>? data;
    Summary? summary;

    TodosResponse({
        this.status,
        this.success,
        this.message,
        this.data,
        this.summary,
    });

    factory TodosResponse.fromRawJson(String str) => TodosResponse.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory TodosResponse.fromJson(Map<String, dynamic> json) => TodosResponse(
        status: json["status"],
        success: json["success"],
        message: json["message"],
        data: json["data"] == null ? [] : List<Datum>.from(json["data"]!.map((x) => Datum.fromJson(x))),
        summary: json["summary"] == null ? null : Summary.fromJson(json["summary"]),
    );

    Map<String, dynamic> toJson() => {
        "status": status,
        "success": success,
        "message": message,
        "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
        "summary": summary?.toJson(),
    };
}

class Datum {
    int? id;
    String? tripName;
    String? title;
    String? dueDate;
    String? assignedToUsername;
    String? notes;
    bool? isCompleted;

    Datum({
        this.id,
        this.tripName,
        this.title,
        this.dueDate,
        this.assignedToUsername,
        this.notes,
        this.isCompleted,
    });

    factory Datum.fromRawJson(String str) => Datum.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Datum.fromJson(Map<String, dynamic> json) => Datum(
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

class Summary {
    int? completed;
    int? total;
    String? display;

    Summary({
        this.completed,
        this.total,
        this.display,
    });

    factory Summary.fromRawJson(String str) => Summary.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Summary.fromJson(Map<String, dynamic> json) => Summary(
        completed: json["completed"],
        total: json["total"],
        display: json["display"],
    );

    Map<String, dynamic> toJson() => {
        "completed": completed,
        "total": total,
        "display": display,
    };
}
