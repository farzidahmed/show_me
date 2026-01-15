import 'dart:convert';

class PrivecyPolicyResponse {
    String? status;
    Data? data;

    PrivecyPolicyResponse({
        this.status,
        this.data,
    });

    factory PrivecyPolicyResponse.fromRawJson(String str) => PrivecyPolicyResponse.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory PrivecyPolicyResponse.fromJson(Map<String, dynamic> json) => PrivecyPolicyResponse(
        status: json["status"],
        data: json["data"] == null ? null : Data.fromJson(json["data"]),
    );

    Map<String, dynamic> toJson() => {
        "status": status,
        "data": data?.toJson(),
    };
}

class Data {
    int? id;
    String? pageTitle;
    String? pageSlug;
    String? pageContent;

    Data({
        this.id,
        this.pageTitle,
        this.pageSlug,
        this.pageContent,
    });

    factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Data.fromJson(Map<String, dynamic> json) => Data(
        id: json["id"],
        pageTitle: json["page_title"],
        pageSlug: json["page_slug"],
        pageContent: json["page_content"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "page_title": pageTitle,
        "page_slug": pageSlug,
        "page_content": pageContent,
    };
}