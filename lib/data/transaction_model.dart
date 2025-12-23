
import '../domain/trans_model/model.dart';

class TransactionModel extends TransModel {
  TransactionModel({
    required super.id,
    required super.userId,
    required super.title,
    required super.body,
  });

  factory TransactionModel.fromJson(Map<String, dynamic> json) {
    return TransactionModel(
      userId: json['userId'],
      id: json['id'],
      title: json['title'],
      body: json['body']
    );
  }
}
