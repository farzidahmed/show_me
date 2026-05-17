import 'dart:convert';

class ExpenseDetailsResponse {
  int? status;
  bool? success;
  String? message;
  Data? data;

  ExpenseDetailsResponse({this.status, this.success, this.message, this.data});

  ExpenseDetailsResponse copyWith({
    int? status,
    bool? success,
    String? message,
    Data? data,
  }) => ExpenseDetailsResponse(
    status: status ?? this.status,
    success: success ?? this.success,
    message: message ?? this.message,
    data: data ?? this.data,
  );

  factory ExpenseDetailsResponse.fromRawJson(String str) =>
      ExpenseDetailsResponse.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ExpenseDetailsResponse.fromJson(Map<String, dynamic> json) =>
      ExpenseDetailsResponse(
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
  Expense? expense;
  Reimbursements? reimbursements;

  Data({this.expense, this.reimbursements});

  Data copyWith({Expense? expense, Reimbursements? reimbursements}) => Data(
    expense: expense ?? this.expense,
    reimbursements: reimbursements ?? this.reimbursements,
  );

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    expense: json["expense"] == null ? null : Expense.fromJson(json["expense"]),
    reimbursements:
        json["reimbursements"] == null
            ? null
            : Reimbursements.fromJson(json["reimbursements"]),
  );

  Map<String, dynamic> toJson() => {
    "expense": expense?.toJson(),
    "reimbursements": reimbursements?.toJson(),
  };
}

class Expense {
  String? expenseId;
  String? title;
  dynamic? amount;
  String? currency;
  DateTime? date;
  String? description;
  bool? isReimbursement;
  DateTime? createdAt;

  Expense({
    this.expenseId,
    this.title,
    this.amount,
    this.currency,
    this.date,
    this.description,
    this.isReimbursement,
    this.createdAt,
  });

  Expense copyWith({
    String? expenseId,
    String? title,
    dynamic? amount,
    String? currency,
    DateTime? date,
    String? description,
    bool? isReimbursement,
    DateTime? createdAt,
  }) => Expense(
    expenseId: expenseId ?? this.expenseId,
    title: title ?? this.title,
    amount: amount ?? this.amount,
    currency: currency ?? this.currency,
    date: date ?? this.date,
    description: description ?? this.description,
    isReimbursement: isReimbursement ?? this.isReimbursement,
    createdAt: createdAt ?? this.createdAt,
  );

  factory Expense.fromRawJson(String str) => Expense.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Expense.fromJson(Map<String, dynamic> json) => Expense(
    expenseId: json["expense_id"],
    title: json["title"],
    amount: json["amount"],
    currency: json["currency"],
    date: json["date"] == null ? null : DateTime.parse(json["date"]),
    description: json["description"],
    isReimbursement: json["is_reimbursement"],
    createdAt:
        json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
  );

  Map<String, dynamic> toJson() => {
    "expense_id": expenseId,
    "title": title,
    "amount": amount,
    "currency": currency,
    "date":
        "${date!.year.toString().padLeft(4, '0')}-${date!.month.toString().padLeft(2, '0')}-${date!.day.toString().padLeft(2, '0')}",
    "description": description,
    "is_reimbursement": isReimbursement,
    "created_at": createdAt?.toIso8601String(),
  };
}

class Reimbursements {
  String? expenseId;
  DateTime? createdAt;
  String? fromUserId;
  String? fromUserName;
  dynamic fromUserAvatar;
  String? toUserId;
  String? toUserName;
  String? toUserAvatar;
  dynamic? amount;
  String? sentence;

  Reimbursements({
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

  Reimbursements copyWith({
    String? expenseId,
    DateTime? createdAt,
    String? fromUserId,
    String? fromUserName,
    dynamic fromUserAvatar,
    String? toUserId,
    String? toUserName,
    String? toUserAvatar,
    dynamic? amount,
    String? sentence,
  }) => Reimbursements(
    expenseId: expenseId ?? this.expenseId,
    createdAt: createdAt ?? this.createdAt,
    fromUserId: fromUserId ?? this.fromUserId,
    fromUserName: fromUserName ?? this.fromUserName,
    fromUserAvatar: fromUserAvatar ?? this.fromUserAvatar,
    toUserId: toUserId ?? this.toUserId,
    toUserName: toUserName ?? this.toUserName,
    toUserAvatar: toUserAvatar ?? this.toUserAvatar,
    amount: amount ?? this.amount,
    sentence: sentence ?? this.sentence,
  );

  factory Reimbursements.fromRawJson(String str) =>
      Reimbursements.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Reimbursements.fromJson(Map<String, dynamic> json) => Reimbursements(
    expenseId: json["expense_id"],
    createdAt:
        json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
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
