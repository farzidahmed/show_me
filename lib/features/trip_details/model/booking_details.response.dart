import 'dart:convert';

class GetBookingDetailsResponse {
    int? status;
    bool? success;
    String? message;
    Data? data;

    GetBookingDetailsResponse({
        this.status,
        this.success,
        this.message,
        this.data,
    });

    factory GetBookingDetailsResponse.fromRawJson(String str) => GetBookingDetailsResponse.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory GetBookingDetailsResponse.fromJson(Map<String, dynamic> json) => GetBookingDetailsResponse(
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

    Data({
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

    factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Data.fromJson(Map<String, dynamic> json) => Data(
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
