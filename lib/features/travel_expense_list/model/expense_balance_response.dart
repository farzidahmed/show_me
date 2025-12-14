import 'dart:convert';

class ExpenseBalanceResponse {
    int? status;
    bool? success;
    String? message;
    int? youOwe;
    int? youAreOwed;
    int? netBalance;
    List<Detailed>? detailed;

    ExpenseBalanceResponse({
        this.status,
        this.success,
        this.message,
        this.youOwe,
        this.youAreOwed,
        this.netBalance,
        this.detailed,
    });

    factory ExpenseBalanceResponse.fromRawJson(String str) => ExpenseBalanceResponse.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory ExpenseBalanceResponse.fromJson(Map<String, dynamic> json) => ExpenseBalanceResponse(
        status: json["status"],
        success: json["success"],
        message: json["message"],
        youOwe: json["you_owe"],
        youAreOwed: json["you_are_owed"],
        netBalance: json["net_balance"],
        detailed: json["detailed"] == null ? [] : List<Detailed>.from(json["detailed"]!.map((x) => Detailed.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "status": status,
        "success": success,
        "message": message,
        "you_owe": youOwe,
        "you_are_owed": youAreOwed,
        "net_balance": netBalance,
        "detailed": detailed == null ? [] : List<dynamic>.from(detailed!.map((x) => x.toJson())),
    };
}

class Detailed {
    String? userId;
    String? userName;
    String? avatar;
    int? amount;
    String? type;

    Detailed({
        this.userId,
        this.userName,
        this.avatar,
        this.amount,
        this.type,
    });

    factory Detailed.fromRawJson(String str) => Detailed.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Detailed.fromJson(Map<String, dynamic> json) => Detailed(
        userId: json["user_id"],
        userName: json["user_name"],
        avatar: json["avatar"],
        amount: json["amount"],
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
