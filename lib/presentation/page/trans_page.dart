import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../provider/trans_provider.dart';


class TransactionPage extends StatefulWidget {
  const TransactionPage({super.key});

  @override
  State<TransactionPage> createState() => _TransactionPageState();
}

class _TransactionPageState extends State<TransactionPage> {
  @override
  void initState() {
    super.initState();
    Future.microtask(
          () => context.read<TransactionProvider>().loadTransactions(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey,
      appBar: AppBar(title: const Text('Transactions'), centerTitle: true
        ,),
      body: Consumer<TransactionProvider>(
        builder: (_, provider, __) {
          if (provider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (provider.error != null) {
            return Center(child: Text(provider.error!));
          }
          return RefreshIndicator(
            onRefresh: provider.loadTransactions,
            child: Padding(
              padding: const EdgeInsets.all(10.0),
              child: ListView.separated(
                itemCount: provider.transactions.length,
                itemBuilder: (_, index) {
                  final transaction = provider.transactions[index];
                  return ListTile(
                    title: Text(transaction.title),
                    subtitle: Text(transaction.body),
                    leading: CircleAvatar(child: Text(transaction.id.toString())),
                    tileColor: Colors.white,
                    style: ListTileStyle.drawer,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15)
                    ),
                  );
                },
                separatorBuilder: (context,_)=> SizedBox(height: 5,),
              ),
            ),
          );
        },
      ),
    );
  }
}
