import 'dart:convert';

class ReimburseBalanceResponse {
    int? status;
    bool? success;
    String? message;
    Data? data;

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
    List<dynamic>? yourDebts;
    List<OtherReimbursement>? otherReimbursements;

    Data({
        this.yourDebts,
        this.otherReimbursements,
    });

    factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Data.fromJson(Map<String, dynamic> json) => Data(
        yourDebts: json["your_debts"] == null ? [] : List<dynamic>.from(json["your_debts"]!.map((x) => x)),
        otherReimbursements: json["other_reimbursements"] == null ? [] : List<OtherReimbursement>.from(json["other_reimbursements"]!.map((x) => OtherReimbursement.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "your_debts": yourDebts == null ? [] : List<dynamic>.from(yourDebts!.map((x) => x)),
        "other_reimbursements": otherReimbursements == null ? [] : List<dynamic>.from(otherReimbursements!.map((x) => x.toJson())),
    };
}

class OtherReimbursement {
    String? fromUserId;
    String? fromUserName;
    dynamic fromUserAvatar;
    String? toUserId;
    String? toUserName;
    dynamic toUserAvatar;
    int? amount;
    String? sentence;

    OtherReimbursement({
        this.fromUserId,
        this.fromUserName,
        this.fromUserAvatar,
        this.toUserId,
        this.toUserName,
        this.toUserAvatar,
        this.amount,
        this.sentence,
    });

    factory OtherReimbursement.fromRawJson(String str) => OtherReimbursement.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory OtherReimbursement.fromJson(Map<String, dynamic> json) => OtherReimbursement(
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
