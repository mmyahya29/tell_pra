// Dart model for the response data
class StatsResponse {
  bool status;
  int responseCode;
  List<StatusData> data;
  String message;

  StatsResponse({
    required this.status,
    required this.responseCode,
    required this.data,
    required this.message,
  });

  // Factory method to parse the JSON response
  factory StatsResponse.fromJson(Map<String, dynamic> json) {
    return StatsResponse(
      status: json['status'],
      responseCode: json['ResponseCode'],
      data: List<StatusData>.from(json['data'].map((item) => StatusData.fromJson(item))),
      message: json['message'],
    );
  }

  // Convert the Dart object back to JSON (optional)
  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'ResponseCode': responseCode,
      'data': data.map((item) => item.toJson()).toList(),
      'message': message,
    };
  }
}

class StatusData {
  int statusId;
  int total;

  StatusData({
    required this.statusId,
    required this.total,
  });

  // Factory method to parse individual data object
  factory StatusData.fromJson(Map<String, dynamic> json) {
    return StatusData(
      statusId: json['status_id'],
      total: json['total'],
    );
  }

  // Convert individual data object back to JSON (optional)
  Map<String, dynamic> toJson() {
    return {
      'status_id': statusId,
      'total': total,
    };
  }
}
