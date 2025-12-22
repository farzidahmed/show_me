import 'dart:convert';

class ChatRetriveResponse {
    int? status;
    bool? success;
    String? message;
    List<Datum>? data;

    ChatRetriveResponse({
        this.status,
        this.success,
        this.message,
        this.data,
    });

    factory ChatRetriveResponse.fromRawJson(String str) => ChatRetriveResponse.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory ChatRetriveResponse.fromJson(Map<String, dynamic> json) => ChatRetriveResponse(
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
    String? sender;
    double? senderId;
    String? content;
    DateTime? timestamp;

    Datum({
        this.id,
        this.sender,
        this.senderId,
        this.content,
        this.timestamp,
    });

    factory Datum.fromRawJson(String str) => Datum.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        id: json["id"],
        sender: json["sender"],
        senderId: json["sender_id"]?.toDouble(),
        content: json["content"],
        timestamp: json["timestamp"] == null ? null : DateTime.parse(json["timestamp"]),
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "sender": sender,
        "sender_id": senderId,
        "content": content,
        "timestamp": timestamp?.toIso8601String(),
    };

  void operator [](String other) {}
}
