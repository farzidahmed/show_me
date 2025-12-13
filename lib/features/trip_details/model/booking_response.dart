import 'dart:convert';

class BookingResponse {
    int? status;
    bool? success;
    String? message;
    List<Datum>? data;

    BookingResponse({
        this.status,
        this.success,
        this.message,
        this.data,
    });

    factory BookingResponse.fromRawJson(String str) => BookingResponse.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory BookingResponse.fromJson(Map<String, dynamic> json) => BookingResponse(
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
    int? trip;
    String? tripName;
    String? bookingName;
    DateTime? date;
    String? dateFormatted;
    String? destination;
    String? startTime;
    String? startTimeFormatted;
    String? endTime;
    String? endTimeFormatted;
    String? confirmationNumber;
    String? travelNotes;

    Datum({
        this.id,
        this.trip,
        this.tripName,
        this.bookingName,
        this.date,
        this.dateFormatted,
        this.destination,
        this.startTime,
        this.startTimeFormatted,
        this.endTime,
        this.endTimeFormatted,
        this.confirmationNumber,
        this.travelNotes,
    });

    factory Datum.fromRawJson(String str) => Datum.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        id: json["id"],
        trip: json["trip"],
        tripName: json["trip_name"],
        bookingName: json["booking_name"],
        date: json["date"] == null ? null : DateTime.parse(json["date"]),
        dateFormatted: json["date_formatted"],
        destination: json["destination"],
        startTime: json["start_time"],
        startTimeFormatted: json["start_time_formatted"],
        endTime: json["end_time"],
        endTimeFormatted: json["end_time_formatted"],
        confirmationNumber: json["confirmation_number"],
        travelNotes: json["travel_notes"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "trip": trip,
        "trip_name": tripName,
        "booking_name": bookingName,
        "date": "${date!.year.toString().padLeft(4, '0')}-${date!.month.toString().padLeft(2, '0')}-${date!.day.toString().padLeft(2, '0')}",
        "date_formatted": dateFormatted,
        "destination": destination,
        "start_time": startTime,
        "start_time_formatted": startTimeFormatted,
        "end_time": endTime,
        "end_time_formatted": endTimeFormatted,
        "confirmation_number": confirmationNumber,
        "travel_notes": travelNotes,
    };
}
