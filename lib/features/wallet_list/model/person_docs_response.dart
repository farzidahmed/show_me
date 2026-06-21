import 'dart:convert';

class PersonDocsResponse {
  int? status;
  bool? success;
  String? message;
  List<Datum>? data;

  PersonDocsResponse({this.status, this.success, this.message, this.data});

  PersonDocsResponse copyWith({
    int? status,
    bool? success,
    String? message,
    List<Datum>? data,
  }) => PersonDocsResponse(
    status: status ?? this.status,
    success: success ?? this.success,
    message: message ?? this.message,
    data: data ?? this.data,
  );

  factory PersonDocsResponse.fromRawJson(String str) =>
      PersonDocsResponse.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory PersonDocsResponse.fromJson(Map<String, dynamic> json) =>
      PersonDocsResponse(
        status: json["status"],
        success: json["success"],
        message: json["message"],
        data:
            json["data"] == null
                ? []
                : List<Datum>.from(json["data"]!.map((x) => Datum.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
    "status": status,
    "success": success,
    "message": message,
    "data":
        data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
  };
}

class Datum {
  int? id;
  String? icon;
  String? title;
  String? number;
  String? issueDate;
  String? expiryDate;
  String? location;
  String? file;
  String? notes;
  bool? isExpired;

  Datum({
    this.id,
    this.icon,
    this.title,
    this.number,
    this.issueDate,
    this.expiryDate,
    this.location,
    this.file,
    this.notes,
    this.isExpired,
  });

  Datum copyWith({
    int? id,
    String? icon,
    String? title,
    String? number,
    String? issueDate,
    String? expiryDate,
    String? location,
    String? file,
    String? notes,
    bool? isExpired,
  }) => Datum(
    id: id ?? this.id,
    icon: icon ?? this.icon,
    title: title ?? this.title,
    number: number ?? this.number,
    issueDate: issueDate ?? this.issueDate,
    expiryDate: expiryDate ?? this.expiryDate,
    location: location ?? this.location,
    file: file ?? this.file,
    notes: notes ?? this.notes,
    isExpired: isExpired ?? this.isExpired,
  );

  factory Datum.fromRawJson(String str) => Datum.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
    id: json["id"],
    icon: json["icon"],
    title: json["title"],
    number: json["number"],
    issueDate: json["issue_date"],
    expiryDate: json["expiry_date"],
    location: json["location"],
    file: json["file"],
    notes: json["notes"],
    isExpired: json["is_expired"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "icon": icon,
    "title": title,
    "number": number,
    "issue_date": issueDate,
    "expiry_date": expiryDate,
    "location": location,
    "file": file,
    "notes": notes,
    "is_expired": isExpired,
  };
}
