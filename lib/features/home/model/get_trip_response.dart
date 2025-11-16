import 'dart:convert';

class GetTripResponse {
    int? status;
    bool? success;
    String? message;
    List<Datum>? data;

    GetTripResponse({
        this.status,
        this.success,
        this.message,
        this.data,
    });

    GetTripResponse copyWith({
        int? status,
        bool? success,
        String? message,
        List<Datum>? data,
    }) => 
        GetTripResponse(
            status: status ?? this.status,
            success: success ?? this.success,
            message: message ?? this.message,
            data: data ?? this.data,
        );

    factory GetTripResponse.fromRawJson(String str) => GetTripResponse.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory GetTripResponse.fromJson(Map<String, dynamic> json) => GetTripResponse(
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
    String? user;
    String? image;
    String? tripName;
    String? destination;
    DateTime? startDate;
    DateTime? endDate;
    String? description;
    String? status;
    DateTime? createdAt;
    DateTime? updatedAt;
    List<dynamic>? bookings;

    Datum({
        this.id,
        this.user,
        this.image,
        this.tripName,
        this.destination,
        this.startDate,
        this.endDate,
        this.description,
        this.status,
        this.createdAt,
        this.updatedAt,
        this.bookings,
    });

    Datum copyWith({
        int? id,
        String? user,
        String? image,
        String? tripName,
        String? destination,
        DateTime? startDate,
        DateTime? endDate,
        String? description,
        String? status,
        DateTime? createdAt,
        DateTime? updatedAt,
        List<dynamic>? bookings,
    }) => 
        Datum(
            id: id ?? this.id,
            user: user ?? this.user,
            image: image ?? this.image,
            tripName: tripName ?? this.tripName,
            destination: destination ?? this.destination,
            startDate: startDate ?? this.startDate,
            endDate: endDate ?? this.endDate,
            description: description ?? this.description,
            status: status ?? this.status,
            createdAt: createdAt ?? this.createdAt,
            updatedAt: updatedAt ?? this.updatedAt,
            bookings: bookings ?? this.bookings,
        );

    factory Datum.fromRawJson(String str) => Datum.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        id: json["id"],
        user: json["user"],
        image: json["image"],
        tripName: json["trip_name"],
        destination: json["destination"],
        startDate: json["start_date"] == null ? null : DateTime.parse(json["start_date"]),
        endDate: json["end_date"] == null ? null : DateTime.parse(json["end_date"]),
        description: json["description"],
        status: json["status"],
        createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
        bookings: json["bookings"] == null ? [] : List<dynamic>.from(json["bookings"]!.map((x) => x)),
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "user": user,
        "image": image,
        "trip_name": tripName,
        "destination": destination,
        "start_date": "${startDate!.year.toString().padLeft(4, '0')}-${startDate!.month.toString().padLeft(2, '0')}-${startDate!.day.toString().padLeft(2, '0')}",
        "end_date": "${endDate!.year.toString().padLeft(4, '0')}-${endDate!.month.toString().padLeft(2, '0')}-${endDate!.day.toString().padLeft(2, '0')}",
        "description": description,
        "status": status,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
        "bookings": bookings == null ? [] : List<dynamic>.from(bookings!.map((x) => x)),
    };
}
