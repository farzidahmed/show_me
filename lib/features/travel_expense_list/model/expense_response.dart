import 'dart:convert';
import 'package:claradonaldson_app/helpers/string_extension.dart';

class ExpenseResponse {
  int? status;
  bool? success;
  String? message;
  List<Datum>? data;

  ExpenseResponse({this.status, this.success, this.message, this.data});

  factory ExpenseResponse.fromRawJson(String str) =>
      ExpenseResponse.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ExpenseResponse.fromJson(Map<String, dynamic> json) =>
      ExpenseResponse(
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
  String? date;
  List<Expense>? expenses;

  Datum({this.date, this.expenses});

  factory Datum.fromRawJson(String str) => Datum.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
    date: json["date"],
    expenses:
        json["expenses"] == null
            ? []
            : List<Expense>.from(
              json["expenses"]!.map((x) => Expense.fromJson(x)),
            ),
  );

  Map<String, dynamic> toJson() => {
    "date": date,
    "expenses":
        expenses == null
            ? []
            : List<dynamic>.from(expenses!.map((x) => x.toJson())),
  };
}

class Expense {
  int? id;
  int? trip;
  String? title;
  String? amount;
  String? currency;
  DateTime? date;
  String? paidBy;
  String? paidByName;
  List<Split>? splits;
  String? description;
  bool? isReimbursement;
  DateTime? createdAt;
  DateTime? updatedAt;
  String? icon;
  String? currencyIcon;

  Expense({
    this.id,
    this.trip,
    this.title,
    this.amount,
    this.currency,
    this.date,
    this.paidBy,
    this.paidByName,
    this.splits,
    this.description,
    this.isReimbursement,
    this.createdAt,
    this.updatedAt,
    this.icon,
    this.currencyIcon,
  });

  factory Expense.fromRawJson(String str) => Expense.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Expense.fromJson(Map<String, dynamic> json) => Expense(
    id: json["id"],
    trip: json["trip"],
    title: json["title"],
    amount: json["amount"],
    currency: json["currency"],
    date: json["date"] == null ? null : DateTime.parse(json["date"]),
    paidBy: json["paid_by"],
    paidByName: json["paid_by_name"]?.toString().toTitleCase(),
    splits:
        json["splits"] == null
            ? []
            : List<Split>.from(json["splits"]!.map((x) => Split.fromJson(x))),
    description: json["description"],
    isReimbursement: json["is_reimbursement"],
    createdAt:
        json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    updatedAt:
        json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
    icon: json["icon"],
    currencyIcon: json["currency_icon"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "trip": trip,
    "title": title,
    "amount": amount,
    "currency": currency,
    "date":
        "${date!.year.toString().padLeft(4, '0')}-${date!.month.toString().padLeft(2, '0')}-${date!.day.toString().padLeft(2, '0')}",
    "paid_by": paidBy,
    "paid_by_name": paidByName,
    "splits":
        splits == null
            ? []
            : List<dynamic>.from(splits!.map((x) => x.toJson())),
    "description": description,
    "is_reimbursement": isReimbursement,
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
    "icon": icon,
    "currency_icon": currencyIcon,
  };
}

class Split {
  int? id;
  String? user;
  String? userName;
  String? amount;

  Split({this.id, this.user, this.userName, this.amount});

  factory Split.fromRawJson(String str) => Split.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Split.fromJson(Map<String, dynamic> json) => Split(
    id: json["id"],
    user: json["user"],
    userName: json["user_name"],
    amount: json["amount"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "user": user,
    "user_name": userName,
    "amount": amount,
  };
}
