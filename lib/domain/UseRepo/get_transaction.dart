

import '../trans_model/model.dart';
import '../transaction_repos/trans_repo.dart';

class GetTransactions {
  final TransactionRepository repository;

  GetTransactions(this.repository);

  Future<List<TransModel>> call() {
    return repository.getTransactions();
  }
}
