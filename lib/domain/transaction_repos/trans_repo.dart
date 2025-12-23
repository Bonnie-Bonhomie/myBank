
import '../trans_model/model.dart';

abstract class TransactionRepository {
  Future<List<TransModel>> getTransactions();
}