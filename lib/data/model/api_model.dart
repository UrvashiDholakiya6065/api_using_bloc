//Used for api model


class ApiModel {
  final int userId;
  final int id;
  final String title;
  final String body;

  ApiModel({
    required this.userId,
    required this.id,
    required this.title,
    required this.body,
  });

//API → JSON → fromJson → Model → UI
  factory ApiModel.fromJson(Map<String, dynamic> json) {
    return ApiModel(
      userId: json['userId'],
      id: json['id'],
      title: json['title'],
      body: json['body'],
    );
  }

 // UI → Model → toJson → JSON → API
  Map<String, dynamic> toJson() {
    return {
      'userId': userId,
      'id': id,
      'title': title,
      'body': body,
    };
  }
}