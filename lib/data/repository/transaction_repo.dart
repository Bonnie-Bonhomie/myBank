

import '../../domain/trans_model/model.dart';
import '../../domain/transaction_repos/trans_repo.dart';
import '../datasource/trans_datasource.dart';

class TransactionRepoImplement implements TransactionRepository {
  final TransactionRemoteDataSource dataSource;

  TransactionRepoImplement(this.dataSource);

  @override
  Future<List<TransModel>> getTransactions() {
    return dataSource.fetchTransactions();
  }
}
