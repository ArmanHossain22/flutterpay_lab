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
}
