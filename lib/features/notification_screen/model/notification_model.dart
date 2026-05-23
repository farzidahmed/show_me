import 'dart:convert';

class NotificationResponse {
  int? status;
  bool? success;
  String? message;
  List<Datum>? data;

  NotificationResponse({this.status, this.success, this.message, this.data});

  NotificationResponse copyWith({
    int? status,
    bool? success,
    String? message,
    List<Datum>? data,
  }) => NotificationResponse(
    status: status ?? this.status,
    success: success ?? this.success,
    message: message ?? this.message,
    data: data ?? this.data,
  );

  factory NotificationResponse.fromRawJson(String str) =>
      NotificationResponse.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory NotificationResponse.fromJson(Map<String, dynamic> json) =>
      NotificationResponse(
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
  String? title;
  String? message;
  String? notificationType;
  Data? data;
  bool? isRead;
  DateTime? createdAt;
  bool? isInvited;
  String? invitationToken;

  Datum({
    this.id,
    this.title,
    this.message,
    this.notificationType,
    this.data,
    this.isRead,
    this.createdAt,
    this.isInvited,
    this.invitationToken,
  });

  Datum copyWith({
    int? id,
    String? title,
    String? message,
    String? notificationType,
    Data? data,
    bool? isRead,
    DateTime? createdAt,
    bool? isInvited,
    String? invitationToken,
  }) => Datum(
    id: id ?? this.id,
    title: title ?? this.title,
    message: message ?? this.message,
    notificationType: notificationType ?? this.notificationType,
    data: data ?? this.data,
    isRead: isRead ?? this.isRead,
    createdAt: createdAt ?? this.createdAt,
    isInvited: isInvited ?? this.isInvited,
    invitationToken: invitationToken ?? this.invitationToken,
  );

  factory Datum.fromRawJson(String str) => Datum.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
    id: json["id"],
    title: json["title"],
    message: json["message"],
    notificationType: json["notification_type"],
    data: json["data"] == null ? null : Data.fromJson(json["data"]),
    isRead: json["is_read"],
    createdAt:
        json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    isInvited: json["is_invited"],
    invitationToken: json["invitation_token"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "title": title,
    "message": message,
    "notification_type": notificationType,
    "data": data?.toJson(),
    "is_read": isRead,
    "created_at": createdAt?.toIso8601String(),
    "is_invited": isInvited,
    "invitation_token": invitationToken,
  };
}

class Data {
  String? tripId;
  String? bookingId;
  String? memberId;
  String? permission;
  String? invitationId;
  String? token;
  String? expenseId;
  String? splitId;
  String? amount;
  String? walletId;
  String? userId;
  String? profileId;
  String? acceptedBy;

  Data({
    this.tripId,
    this.bookingId,
    this.memberId,
    this.permission,
    this.invitationId,
    this.token,
    this.expenseId,
    this.splitId,
    this.amount,
    this.walletId,
    this.userId,
    this.profileId,
    this.acceptedBy,
  });

  Data copyWith({
    String? tripId,
    String? bookingId,
    String? memberId,
    String? permission,
    String? invitationId,
    String? token,
    String? expenseId,
    String? splitId,
    String? amount,
    String? walletId,
    String? userId,
    String? profileId,
    String? acceptedBy,
  }) => Data(
    tripId: tripId ?? this.tripId,
    bookingId: bookingId ?? this.bookingId,
    memberId: memberId ?? this.memberId,
    permission: permission ?? this.permission,
    invitationId: invitationId ?? this.invitationId,
    token: token ?? this.token,
    expenseId: expenseId ?? this.expenseId,
    splitId: splitId ?? this.splitId,
    amount: amount ?? this.amount,
    walletId: walletId ?? this.walletId,
    userId: userId ?? this.userId,
    profileId: profileId ?? this.profileId,
    acceptedBy: acceptedBy ?? this.acceptedBy,
  );

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    tripId: json["trip_id"],
    bookingId: json["booking_id"],
    memberId: json["member_id"],
    permission: json["permission"],
    invitationId: json["invitation_id"],
    token: json["token"],
    expenseId: json["expense_id"],
    splitId: json["split_id"],
    amount: json["amount"],
    walletId: json["wallet_id"],
    userId: json["user_id"],
    profileId: json["profile_id"],
    acceptedBy: json["accepted_by"],
  );

  Map<String, dynamic> toJson() => {
    "trip_id": tripId,
    "booking_id": bookingId,
    "member_id": memberId,
    "permission": permission,
    "invitation_id": invitationId,
    "token": token,
    "expense_id": expenseId,
    "split_id": splitId,
    "amount": amount,
    "wallet_id": walletId,
    "user_id": userId,
    "profile_id": profileId,
    "accepted_by": acceptedBy,
  };
}
