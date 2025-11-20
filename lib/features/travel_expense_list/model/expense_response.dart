import 'dart:convert';

class ExpenseResponse {
    int? status;
    bool? success;
    String? message;
    List<Datum>? data;

    ExpenseResponse({
        this.status,
        this.success,
        this.message,
        this.data,
    });

    factory ExpenseResponse.fromRawJson(String str) => ExpenseResponse.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory ExpenseResponse.fromJson(Map<String, dynamic> json) => ExpenseResponse(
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
    String? date;
    List<Expense>? expenses;

    Datum({
        this.date,
        this.expenses,
    });

    factory Datum.fromRawJson(String str) => Datum.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        date: json["date"],
        expenses: json["expenses"] == null ? [] : List<Expense>.from(json["expenses"]!.map((x) => Expense.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "date": date,
        "expenses": expenses == null ? [] : List<dynamic>.from(expenses!.map((x) => x.toJson())),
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
    List<dynamic>? splits;
    String? description;
    DateTime? createdAt;
    DateTime? updatedAt;

    Expense({
        this.id,
        this.trip,
        this.title,
        this.amount,
        this.currency,
        this.date,
        this.paidBy,
        this.splits,
        this.description,
        this.createdAt,
        this.updatedAt,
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
        splits: json["splits"] == null ? [] : List<dynamic>.from(json["splits"]!.map((x) => x)),
        description: json["description"],
        createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "trip": trip,
        "title": title,
        "amount": amount,
        "currency": currency,
        "date": "${date!.year.toString().padLeft(4, '0')}-${date!.month.toString().padLeft(2, '0')}-${date!.day.toString().padLeft(2, '0')}",
        "paid_by": paidBy,
        "splits": splits == null ? [] : List<dynamic>.from(splits!.map((x) => x)),
        "description": description,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
    };
}
