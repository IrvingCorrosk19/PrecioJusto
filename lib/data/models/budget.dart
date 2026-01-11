class Budget {
  final int? id;
  final int month;
  final int year;
  final double amount;
  final String createdAt;
  final String updatedAt;

  Budget({
    this.id,
    required this.month,
    required this.year,
    required this.amount,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Budget.fromMap(Map<String, dynamic> map) {
    return Budget(
      id: map['id'],
      month: map['month'],
      year: map['year'],
      amount: map['amount'],
      createdAt: map['created_at'],
      updatedAt: map['updated_at'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'month': month,
      'year': year,
      'amount': amount,
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }
}

