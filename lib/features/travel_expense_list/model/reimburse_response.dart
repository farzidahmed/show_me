import 'dart:convert';

class ReimburseBalanceResponse {
    final int? status;
    final bool? success;
    final String? message;
    final Data? data;

    ReimburseBalanceResponse({
        this.status,
        this.success,
        this.message,
        this.data,
    });

    factory ReimburseBalanceResponse.fromRawJson(String str) => ReimburseBalanceResponse.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory ReimburseBalanceResponse.fromJson(Map<String, dynamic> json) => ReimburseBalanceResponse(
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
    final YourDebt? yourDebt;
    final List<YourDebt>? otherReimbursements;

    Data({
        this.yourDebt,
        this.otherReimbursements,
    });

    factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Data.fromJson(Map<String, dynamic> json) => Data(
        yourDebt: json["your_debt"] == null ? null : YourDebt.fromJson(json["your_debt"]),
        otherReimbursements: json["other_reimbursements"] == null ? [] : List<YourDebt>.from(json["other_reimbursements"]!.map((x) => YourDebt.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "your_debt": yourDebt?.toJson(),
        "other_reimbursements": otherReimbursements == null ? [] : List<dynamic>.from(otherReimbursements!.map((x) => x.toJson())),
    };
}

class YourDebt {
    final String? expenseId;
    final DateTime? createdAt;
    final String? fromUserId;
    final String? fromUserName;
    final dynamic fromUserAvatar;
    final String? toUserId;
    final String? toUserName;
    final dynamic toUserAvatar;
    final double? amount;
    final String? sentence;

    YourDebt({
        this.expenseId,
        this.createdAt,
        this.fromUserId,
        this.fromUserName,
        this.fromUserAvatar,
        this.toUserId,
        this.toUserName,
        this.toUserAvatar,
        this.amount,
        this.sentence,
    });

    factory YourDebt.fromRawJson(String str) => YourDebt.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory YourDebt.fromJson(Map<String, dynamic> json) => YourDebt(
        expenseId: json["expense_id"],
        createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
        fromUserId: json["from_user_id"],
        fromUserName: json["from_user_name"],
        fromUserAvatar: json["from_user_avatar"],
        toUserId: json["to_user_id"],
        toUserName: json["to_user_name"],
        toUserAvatar: json["to_user_avatar"],
        amount: json["amount"],
        sentence: json["sentence"],
    );

    Map<String, dynamic> toJson() => {
        "expense_id": expenseId,
        "created_at": createdAt?.toIso8601String(),
        "from_user_id": fromUserId,
        "from_user_name": fromUserName,
        "from_user_avatar": fromUserAvatar,
        "to_user_id": toUserId,
        "to_user_name": toUserName,
        "to_user_avatar": toUserAvatar,
        "amount": amount,
        "sentence": sentence,
    };
}
