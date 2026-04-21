import 'dart:convert';

class GetMessageResponse {
  int? status;
  bool? success;
  String? message;
  List<Datum>? data;

  GetMessageResponse({this.status, this.success, this.message, this.data});

  GetMessageResponse copyWith({
    int? status,
    bool? success,
    String? message,
    List<Datum>? data,
  }) => GetMessageResponse(
    status: status ?? this.status,
    success: success ?? this.success,
    message: message ?? this.message,
    data: data ?? this.data,
  );

  factory GetMessageResponse.fromRawJson(String str) =>
      GetMessageResponse.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory GetMessageResponse.fromJson(Map<String, dynamic> json) =>
      GetMessageResponse(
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
  String? user;
  bool? isActive;
  DateTime? createdAt;
  List<Message>? messages;

  Datum({this.id, this.user, this.isActive, this.createdAt, this.messages});

  Datum copyWith({
    int? id,
    String? user,
    bool? isActive,
    DateTime? createdAt,
    List<Message>? messages,
  }) => Datum(
    id: id ?? this.id,
    user: user ?? this.user,
    isActive: isActive ?? this.isActive,
    createdAt: createdAt ?? this.createdAt,
    messages: messages ?? this.messages,
  );

  factory Datum.fromRawJson(String str) => Datum.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
    id: json["id"],
    user: json["user"],
    isActive: json["is_active"],
    createdAt:
        json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    messages:
        json["messages"] == null
            ? []
            : List<Message>.from(
              json["messages"]!.map((x) => Message.fromJson(x)),
            ),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "user": user,
    "is_active": isActive,
    "created_at": createdAt?.toIso8601String(),
    "messages":
        messages == null
            ? []
            : List<dynamic>.from(messages!.map((x) => x.toJson())),
  };
}

class Message {
  int? id;
  String? sender;
  String? message;
  bool? isRead;
  DateTime? createdAt;

  Message({this.id, this.sender, this.message, this.isRead, this.createdAt});

  Message copyWith({
    int? id,
    String? sender,
    String? message,
    bool? isRead,
    DateTime? createdAt,
  }) => Message(
    id: id ?? this.id,
    sender: sender ?? this.sender,
    message: message ?? this.message,
    isRead: isRead ?? this.isRead,
    createdAt: createdAt ?? this.createdAt,
  );

  factory Message.fromRawJson(String str) => Message.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Message.fromJson(Map<String, dynamic> json) => Message(
    id: json["id"],
    sender: json["sender"],
    message: json["message"],
    isRead: json["is_read"],
    createdAt:
        json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "sender": sender,
    "message": message,
    "is_read": isRead,
    "created_at": createdAt?.toIso8601String(),
  };
}
