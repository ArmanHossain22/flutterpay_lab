import 'package:flutterpay_lab/features/transactions/domain/transaction.dart';

import '../../../core/result.dart';

abstract interface class TransactionRepository {
  Future<Result<List<Transaction>>> getAll();
  Future<Result<Transaction>> getById(String id);
  Future<Result<Transaction>> add(Transaction t);
}