// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class PostModels {
 final int userId;
  final int id;
  final String title;
  final String body;

  const PostModels({
    required this.userId,
    required this.id,
    required this.title,
    required this.body,
  });


  PostModels copyWith({
    int? userId,
    int? id,
    String? title,
    String? body,
  }) {
    return PostModels(
      userId: userId ?? this.userId,
      id: id ?? this.id,
      title: title ?? this.title,
      body: body ?? this.body,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'userId': userId,
      'id': id,
      'title': title,
      'body': body,
    };
  }

  factory PostModels.fromJson(Map<String, dynamic> json) {
    return PostModels(
      userId: json['userId'] as int,
      id: json['id'] as int,
      title: json['title'] as String,
      body: json['body'] as String,
    );
  }

}
