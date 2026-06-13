import 'dart:convert';
import 'package:claradonaldson_app/helpers/string_extension.dart';

class PersonResponseWallet {
    int? status;
    bool? success;
    String? message;
    List<Datum>? data;

    PersonResponseWallet({
        this.status,
        this.success,
        this.message,
        this.data,
    });

    factory PersonResponseWallet.fromRawJson(String str) => PersonResponseWallet.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory PersonResponseWallet.fromJson(Map<String, dynamic> json) => PersonResponseWallet(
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
    String? name;
    String? firstWord;

    Datum({
        this.id,
        this.name,
        this.firstWord,
    });

    factory Datum.fromRawJson(String str) => Datum.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        id: json["id"],
        name: json["name"]?.toString().toTitleCase(),
        firstWord: json["first_word"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "first_word": firstWord,
    };
}
