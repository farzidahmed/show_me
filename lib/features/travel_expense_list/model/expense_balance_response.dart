import 'dart:convert';

class ExpenseBalanceResponse {
  int? status;
  bool? success;
  String? message;
  double? youOwe;
  double? youAreOwed;
  double? netBalance;
  String? currencyIcon;
  List<Detailed>? detailed;

  ExpenseBalanceResponse({
    this.status,
    this.success,
    this.message,
    this.youOwe,
    this.youAreOwed,
    this.netBalance, 
    this.currencyIcon, 
    this.detailed,
  });

  ExpenseBalanceResponse copyWith({
    int? status,
    bool? success,
    String? message,
    double? youOwe,
    double? youAreOwed,
    double? netBalance,
    String? currencyIcon,
    List<Detailed>? detailed,
  }) =>
      ExpenseBalanceResponse(
        status: status ?? this.status,
        success: success ?? this.success,
        message: message ?? this.message,
        youOwe: youOwe ?? this.youOwe,
        youAreOwed: youAreOwed ?? this.youAreOwed,
        netBalance: netBalance ?? this.netBalance,
        currencyIcon: currencyIcon ?? this.currencyIcon,
        detailed: detailed ?? this.detailed,
      );

  factory ExpenseBalanceResponse.fromRawJson(String str) =>
      ExpenseBalanceResponse.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ExpenseBalanceResponse.fromJson(Map<String, dynamic> json) =>
      ExpenseBalanceResponse(
        status: json["status"],
        success: json["success"],
        message: json["message"],
        currencyIcon: json["currency_icon"],
        youOwe: (json["you_owe"] as num?)?.toDouble(),
        youAreOwed: (json["you_are_owed"] as num?)?.toDouble(),
        netBalance: (json["net_balance"] as num?)?.toDouble(),
        detailed: json["detailed"] == null
            ? []
            : List<Detailed>.from(
                json["detailed"]!.map((x) => Detailed.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "success": success,
        "message": message,
        "you_owe": youOwe,
        "you_are_owed": youAreOwed,
        "currency_icon": currencyIcon,
        "net_balance": netBalance,
        "detailed": detailed == null
            ? []
            : List<dynamic>.from(detailed!.map((x) => x.toJson())),
      };
}

class Detailed {
  String? userId;
  String? userName;
  dynamic avatar;
  double? amount;
  String? type;

  Detailed({
    this.userId,
    this.userName,
    this.avatar,
    this.amount,
    this.type,
  });

  Detailed copyWith({
    String? userId,
    String? userName,
    dynamic avatar,
    double? amount,
    String? type,
  }) =>
      Detailed(
        userId: userId ?? this.userId,
        userName: userName ?? this.userName,
        avatar: avatar ?? this.avatar,
        amount: amount ?? this.amount,
        type: type ?? this.type,
      );

  factory Detailed.fromRawJson(String str) => Detailed.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Detailed.fromJson(Map<String, dynamic> json) => Detailed(
        userId: json["user_id"],
        userName: json["user_name"],
        avatar: json["avatar"],
        amount: (json["amount"] as num?)?.toDouble(),
        type: json["type"],
      );

  Map<String, dynamic> toJson() => {
        "user_id": userId,
        "user_name": userName,
        "avatar": avatar,
        "amount": amount,
        "type": type,
      };
}