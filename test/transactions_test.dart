import 'package:flutter_test/flutter_test.dart';
import 'package:flutterpay_lab/core/result.dart';
import 'package:flutterpay_lab/core/money_format.dart';
import 'package:flutterpay_lab/features/transactions/domain/transaction.dart';
import 'package:flutterpay_lab/features/transactions/data/in_memory_transaction_repository.dart';

void main()
{
  final t1 = Transaction(
    id: "t1",
    amountMinor: 5050,
    currency: 'BDT',
    createdAt: DateTime.utc(2026, 12, 10),
    note: "Lunch"
  );

  group('asTaka', ()
  {
    test("formats positive amounts", ()
    {
      expect(5050.asTaka(), "৳50.50");
      expect(5.asTaka(), '৳0.05');
    });
    test("formats negative amounts", ()
    {
      expect((-250).asTaka(), "-৳2.50");
      expect((-5).asTaka(), '-৳0.05');
    });
  });

  group("Transaction equality", ()
  {
    test("same values are equal with equal hashCode", ()
    {
      final copy = Transaction(
        id: 't1',
        amountMinor: 5050,
        currency: "BDT",
        createdAt: DateTime.utc(2026, 12, 10),
        note: "Lunch"
      );

      expect(t1, copy);
      expect(t1.hashCode, copy.hashCode);
    });

    group("copyWith", ()
    {
      test("changes one field and keep others", ()
      {
        final changed = t1.copyWith(amountMinor: 100);
        expect(changed.amountMinor, 100);
        expect(changed.id, "t1");
        expect(changed.note, "Lunch");
      });

      test("clearNote sets note to null, even if a note is passed", ()
      {
        expect(t1.copyWith(clearNote: true).note, isNull);
        expect(t1.copyWith(note:"x", clearNote: true).note, isNull);
      });
    });

    group("InMemoryTransactionRepository", ()
    {
      late InMemoryTransactionRepository repo;

      setUp(() => repo = InMemoryTransactionRepository());

      test('add then getById returns the same transaction', () async
      {
        await repo.add(t1);
        final result = await repo.getById(t1.id);

        switch (result){
          case Success(:final value):
            expect(value, t1);
          case Failure(:final message):
            fail('Expected Success, got Failure: $message');
        }
      });

      test('getById with unknown id returns Failure', () async {
        final result = await repo.getById('nope');
        expect(result, isA<Failure<Transaction>>());
      });

      test('adding a duplicate id returns Failure', () async {
        await repo.add(t1);
        final result = await repo.add(t1.copyWith(amountMinor: 999));
        expect(result, isA<Failure<Transaction>>());
      });

      test('getAll returns newest first', () async {
        final older = t1.copyWith(id: 't0', createdAt: DateTime.utc(2026, 12, 1));
        await repo.add(older);
        await repo.add(t1);

        final result = await repo.getAll();
        switch (result) {
          case Success(:final value):
            expect(value.map((t) => t.id).toList(), ['t1', 't0']);
          case Failure(:final message):
            fail(message);
        }
      });

      test('getAll returns a list that callers cannot modify', () async {
        final older = t1.copyWith(id: 't0', createdAt: DateTime.utc(2026, 12, 1));
        await repo.add(older);
        await repo.add(t1);

        final result = await repo.getAll();
        final newer = t1.copyWith(id: 't2', createdAt: DateTime.utc(2026, 12, 11));
        switch (result) {
          case Success(:final value):
            expect(() => value.add(newer), throwsA(isA<UnsupportedError>()));
          case Failure(:final message):
            fail(message);
        }
      });
    });
  });
}