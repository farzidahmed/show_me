import 'dart:convert';

class CalenderResponse {
    int? status;
    bool? success;
    String? message;
    List<Datum>? data;

    CalenderResponse({
        this.status,
        this.success,
        this.message,
        this.data,
    });

    CalenderResponse copyWith({
        int? status,
        bool? success,
        String? message,
        List<Datum>? data,
    }) => 
        CalenderResponse(
            status: status ?? this.status,
            success: success ?? this.success,
            message: message ?? this.message,
            data: data ?? this.data,
        );

    factory CalenderResponse.fromRawJson(String str) => CalenderResponse.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory CalenderResponse.fromJson(Map<String, dynamic> json) => CalenderResponse(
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
    DateTime? tripStartDate;
    DateTime? tripEndDate;
    String? bookingName;
    dynamic bookingType;
    DateTime? date;
    String? dateFormatted;
    String? destination;
    String? startTime;
    String? startTimeFormatted;
    String? endTime;
    String? endTimeFormatted;
    String? confirmationNumber;
    String? travelNotes;
    dynamic providerName;
    dynamic providerWebsite;
    dynamic bookingUrl;
    dynamic checkInUrl;
    List<dynamic>? attachments;
    String? icon;
    Actions? actions;

    Datum({
        this.id,
        this.trip,
        this.tripName,
        this.tripStartDate,
        this.tripEndDate,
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

    Datum copyWith({
        int? id,
        int? trip,
        String? tripName,
        DateTime? tripStartDate,
        DateTime? tripEndDate,
        String? bookingName,
        dynamic bookingType,
        DateTime? date,
        String? dateFormatted,
        String? destination,
        String? startTime,
        String? startTimeFormatted,
        String? endTime,
        String? endTimeFormatted,
        String? confirmationNumber,
        String? travelNotes,
        dynamic providerName,
        dynamic providerWebsite,
        dynamic bookingUrl,
        dynamic checkInUrl,
        List<dynamic>? attachments,
        String? icon,
        Actions? actions,
    }) => 
        Datum(
            id: id ?? this.id,
            trip: trip ?? this.trip,
            tripName: tripName ?? this.tripName,
            tripStartDate: tripStartDate ?? this.tripStartDate,
            tripEndDate: tripEndDate ?? this.tripEndDate,
            bookingName: bookingName ?? this.bookingName,
            bookingType: bookingType ?? this.bookingType,
            date: date ?? this.date,
            dateFormatted: dateFormatted ?? this.dateFormatted,
            destination: destination ?? this.destination,
            startTime: startTime ?? this.startTime,
            startTimeFormatted: startTimeFormatted ?? this.startTimeFormatted,
            endTime: endTime ?? this.endTime,
            endTimeFormatted: endTimeFormatted ?? this.endTimeFormatted,
            confirmationNumber: confirmationNumber ?? this.confirmationNumber,
            travelNotes: travelNotes ?? this.travelNotes,
            providerName: providerName ?? this.providerName,
            providerWebsite: providerWebsite ?? this.providerWebsite,
            bookingUrl: bookingUrl ?? this.bookingUrl,
            checkInUrl: checkInUrl ?? this.checkInUrl,
            attachments: attachments ?? this.attachments,
            icon: icon ?? this.icon,
            actions: actions ?? this.actions,
        );

    factory Datum.fromRawJson(String str) => Datum.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        id: json["id"],
        trip: json["trip"],
        tripName: json["trip_name"],
        tripStartDate: json["trip_start_date"] == null ? null : DateTime.parse(json["trip_start_date"]),
        tripEndDate: json["trip_end_date"] == null ? null : DateTime.parse(json["trip_end_date"]),
        bookingName: json["booking_name"],
        bookingType: json["booking_type"],
        date: (json["start_date"] ?? json["date"]) == null ? null : DateTime.parse(json["start_date"] ?? json["date"]),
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
        attachments: json["attachments"] == null ? [] : List<dynamic>.from(json["attachments"]!.map((x) => x)),
        icon: json["icon"],
        actions: json["actions"] == null ? null : Actions.fromJson(json["actions"]),
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "trip": trip,
        "trip_name": tripName,
        "trip_start_date": "${tripStartDate!.year.toString().padLeft(4, '0')}-${tripStartDate!.month.toString().padLeft(2, '0')}-${tripStartDate!.day.toString().padLeft(2, '0')}",
        "trip_end_date": "${tripEndDate!.year.toString().padLeft(4, '0')}-${tripEndDate!.month.toString().padLeft(2, '0')}-${tripEndDate!.day.toString().padLeft(2, '0')}",
        "booking_name": bookingName,
        "booking_type": bookingType,
        "start_date": "${date!.year.toString().padLeft(4, '0')}-${date!.month.toString().padLeft(2, '0')}-${date!.day.toString().padLeft(2, '0')}",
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
        "attachments": attachments == null ? [] : List<dynamic>.from(attachments!.map((x) => x)),
        "icon": icon,
        "actions": actions?.toJson(),
    };
}

class Actions {
    OpenMap? openMap;

    Actions({
        this.openMap,
    });

    Actions copyWith({
        OpenMap? openMap,
    }) => 
        Actions(
            openMap: openMap ?? this.openMap,
        );

    factory Actions.fromRawJson(String str) => Actions.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Actions.fromJson(Map<String, dynamic> json) => Actions(
        openMap: json["open_map"] == null ? null : OpenMap.fromJson(json["open_map"]),
    );

    Map<String, dynamic> toJson() => {
        "open_map": openMap?.toJson(),
    };
}

class OpenMap {
    bool? available;
    String? url;
    String? label;

    OpenMap({
        this.available,
        this.url,
        this.label,
    });

    OpenMap copyWith({
        bool? available,
        String? url,
        String? label,
    }) => 
        OpenMap(
            available: available ?? this.available,
            url: url ?? this.url,
            label: label ?? this.label,
        );

    factory OpenMap.fromRawJson(String str) => OpenMap.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory OpenMap.fromJson(Map<String, dynamic> json) => OpenMap(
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
