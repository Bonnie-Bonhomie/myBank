import 'package:flutter/material.dart';
import 'package:mybank/data/repository/transaction_repo.dart';
import 'package:mybank/presentation/page/trans_page.dart';
import 'package:provider/provider.dart';

import 'data/datasource/trans_datasource.dart';
import 'domain/UseRepo/get_transaction.dart';
import 'presentation/provider/trans_provider.dart';

void main() {
  final remoteDataSource = TransactionRemoteDataSourceImpl();
  final repository = TransactionRepoImplement(remoteDataSource);
  final getTransactions = GetTransactions(repository);

  runApp(MyApp(getTransactions));
}

class MyApp extends StatelessWidget {
  final GetTransactions getTransactions;

  const MyApp(this.getTransactions, {super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => TransactionProvider(getTransactions),
      child: const MaterialApp(
        debugShowCheckedModeBanner: false,
        home: TransactionPage(),
      ),
    );
  }
}
