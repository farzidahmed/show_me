import 'dart:convert';

class CurrencyResponse {
    final int? status;
    final bool? success;
    final String? message;
    final List<Datum>? data;

    CurrencyResponse({
        this.status,
        this.success,
        this.message,
        this.data,
    });

    factory CurrencyResponse.fromRawJson(String str) => CurrencyResponse.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory CurrencyResponse.fromJson(Map<String, dynamic> json) => CurrencyResponse(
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
    final String? code;
    final String? name;

    Datum({
        this.code,
        this.name,
    });

    factory Datum.fromRawJson(String str) => Datum.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        code: json["code"],
        name: json["name"],
    );

    Map<String, dynamic> toJson() => {
        "code": code,
        "name": name,
    };
}
