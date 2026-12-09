class Transaction {
  final String id;
  final int amountMinor;
  final String currency;
  final DateTime createdAt;
  final String? note;

  const Transaction({
    required this.id,
    required this.amountMinor,
    required this.currency,
    required this.createdAt,
    this.note,
  });

  Transaction copyWith({
    String? id,
    int? amountMinor,
    String? currency,
    DateTime? createdAt,
    String? note,
    bool clearNote = false,
  }) {
    return Transaction(
      id: id ?? this.id,
      amountMinor: amountMinor ?? this.amountMinor,
      currency: currency ?? this.currency,
      createdAt: createdAt ?? this.createdAt,
      note: clearNote ? null : (note ?? this.note),
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(other, Transaction) || other is Transaction && other.id == id && other.amountMinor == amountMinor && other.currency == currency && other.createdAt == createdAt && other.note == note;
  @override
  int get hashCode => Object.hash(id, amountMinor, currency, createdAt, note);
}
