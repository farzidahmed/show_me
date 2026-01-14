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
    String? bookingType;
    DateTime? date;
    String? dateFormatted;
    String? destination;
    String? startTime;
    String? startTimeFormatted;
    String? endTime;
    String? endTimeFormatted;
    String? confirmationNumber;
    String? travelNotes;
    String? providerName;
    String? providerWebsite;
    String? bookingUrl;
    String? checkInUrl;
    List<Attachment>? attachments;
    String? icon;
    Actions? actions;

    Data({
        this.id,
        this.trip,
        this.tripName,
        this.bookingName,
        this.bookingType,
        this.date,
        this.dateFormatted,
        this.destination,
        this.startTime,
        this.startTimeFormatted,
        this.endTime,
        this.endTimeFormatted,
        this.confirmationNumber,
        this.travelNotes,
        this.providerName,
        this.providerWebsite,
        this.bookingUrl,
        this.checkInUrl,
        this.attachments,
        this.icon,
        this.actions,
    });

    factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Data.fromJson(Map<String, dynamic> json) => Data(
        id: json["id"],
        trip: json["trip"],
        tripName: json["trip_name"],
        bookingName: json["booking_name"],
        bookingType: json["booking_type"],
        date: json["date"] == null ? null : DateTime.parse(json["date"]),
        dateFormatted: json["date_formatted"],
        destination: json["destination"],
        startTime: json["start_time"],
        startTimeFormatted: json["start_time_formatted"],
        endTime: json["end_time"],
        endTimeFormatted: json["end_time_formatted"],
        confirmationNumber: json["confirmation_number"],
        travelNotes: json["travel_notes"],
        providerName: json["provider_name"],
        providerWebsite: json["provider_website"],
        bookingUrl: json["booking_url"],
        checkInUrl: json["check_in_url"],
        attachments: json["attachments"] == null ? [] : List<Attachment>.from(json["attachments"]!.map((x) => Attachment.fromJson(x))),
        icon: json["icon"],
        actions: json["actions"] == null ? null : Actions.fromJson(json["actions"]),
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "trip": trip,
        "trip_name": tripName,
        "booking_name": bookingName,
        "booking_type": bookingType,
        "date": "${date!.year.toString().padLeft(4, '0')}-${date!.month.toString().padLeft(2, '0')}-${date!.day.toString().padLeft(2, '0')}",
        "date_formatted": dateFormatted,
        "destination": destination,
        "start_time": startTime,
        "start_time_formatted": startTimeFormatted,
        "end_time": endTime,
        "end_time_formatted": endTimeFormatted,
        "confirmation_number": confirmationNumber,
        "travel_notes": travelNotes,
        "provider_name": providerName,
        "provider_website": providerWebsite,
        "booking_url": bookingUrl,
        "check_in_url": checkInUrl,
        "attachments": attachments == null ? [] : List<dynamic>.from(attachments!.map((x) => x.toJson())),
        "icon": icon,
        "actions": actions?.toJson(),
    };
}

class Actions {
    CheckIn? openMap;
    CheckIn? checkIn;
    CheckIn? viewBooking;
    CheckIn? visitWebsite;

    Actions({
        this.openMap,
        this.checkIn,
        this.viewBooking,
        this.visitWebsite,
    });

    factory Actions.fromRawJson(String str) => Actions.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Actions.fromJson(Map<String, dynamic> json) => Actions(
        openMap: json["open_map"] == null ? null : CheckIn.fromJson(json["open_map"]),
        checkIn: json["check_in"] == null ? null : CheckIn.fromJson(json["check_in"]),
        viewBooking: json["view_booking"] == null ? null : CheckIn.fromJson(json["view_booking"]),
        visitWebsite: json["visit_website"] == null ? null : CheckIn.fromJson(json["visit_website"]),
    );

    Map<String, dynamic> toJson() => {
        "open_map": openMap?.toJson(),
        "check_in": checkIn?.toJson(),
        "view_booking": viewBooking?.toJson(),
        "visit_website": visitWebsite?.toJson(),
    };
}

class CheckIn {
    bool? available;
    String? url;
    String? label;

    CheckIn({
        this.available,
        this.url,
        this.label,
    });

    factory CheckIn.fromRawJson(String str) => CheckIn.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory CheckIn.fromJson(Map<String, dynamic> json) => CheckIn(
        available: json["available"],
        url: json["url"],
        label: json["label"],
    );

    Map<String, dynamic> toJson() => {
        "available": available,
        "url": url,
        "label": label,
    };
}

class Attachment {
    int? id;
    int? booking;
    String? title;
    String? number;
    String? location;
    String? issueDate;
    String? expiryDate;
    String? file;
    String? notes;

    Attachment({
        this.id,
        this.booking,
        this.title,
        this.number,
        this.location,
        this.issueDate,
        this.expiryDate,
        this.file,
        this.notes,
    });

    factory Attachment.fromRawJson(String str) => Attachment.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Attachment.fromJson(Map<String, dynamic> json) => Attachment(
        id: json["id"],
        booking: json["booking"],
        title: json["title"],
        number: json["number"],
        location: json["location"],
        issueDate: json["Issue_date"],
        expiryDate: json["expiry_date"],
        file: json["file"],
        notes: json["notes"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "booking": booking,
        "title": title,
        "number": number,
        "location": location,
        "Issue_date": issueDate,
        "expiry_date": expiryDate,
        "file": file,
        "notes": notes,
    };
}
