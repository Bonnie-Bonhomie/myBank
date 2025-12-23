
import 'package:dio/dio.dart';
import 'package:mybank/MCore/dio_file.dart';

import '../transaction_model.dart';

abstract class TransactionRemoteDataSource {
  Future<List<TransactionModel>> fetchTransactions();
}

class TransactionRemoteDataSourceImpl
    implements TransactionRemoteDataSource {
  final Dio dio = DioClients.mDio;

  @override

    Future<List<TransactionModel>> fetchTransactions() async {

  final response = await dio.get("/posts");

  return (response.data as List)
      .map((e) => TransactionModel.fromJson(e))
      .toList();

  }
}
