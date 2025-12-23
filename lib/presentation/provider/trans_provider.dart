import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

import '../../domain/UseRepo/get_transaction.dart';
import '../../domain/trans_model/model.dart';

class TransactionProvider extends ChangeNotifier {
  final GetTransactions getTransact;

  TransactionProvider(this.getTransact);

  bool isLoading = false;
  String? error;
  List<TransModel> transactions = [];

  Future<void> loadTransactions() async {
    isLoading = true;
    error = null;

    try {
      transactions = await getTransact();
    }
    on DioException catch (e) {
      throw (e.message ?? 'Network error');
    }
    catch (e) {
      error = 'Failed to load transactions';
    }

    isLoading = false;
    notifyListeners();
  }
}
