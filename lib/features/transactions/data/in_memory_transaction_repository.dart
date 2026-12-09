import 'package:flutterpay_lab/core/result.dart';

import 'package:flutterpay_lab/features/transactions/domain/transaction.dart';

import '../domain/transaction_repository.dart';

class InMemoryTransactionRepository implements TransactionRepository {
  final _transactions = <String, Transaction>{};
  @override
  Future<Result<Transaction>> add(Transaction t) {
    if (_transactions.containsKey(t.id)) {
      return Future.value(Failure('Transaction already exists'));
    }
    _transactions[t.id] = t;
    return Future.value(Success(t));
  }

  @override
  Future<Result<List<Transaction>>> getAll() async{
    final list = _transactions.values.toList()
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return Success(List.unmodifiable(list));
  }

  @override
  Future<Result<Transaction>> getById(String id) {
    final t = _transactions[id];
    if (t == null) return Future.value(Failure('Transaction not found'));
    return Future.value(Success(t));
  }
}