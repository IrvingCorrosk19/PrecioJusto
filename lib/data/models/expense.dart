class Expense {
  final int? id;
  final double amount;
  final String description;
  final String type; // "supermarket" | "other"
  final String date; // YYYY-MM-DD
  final String createdAt;

  Expense({
    this.id,
    required this.amount,
    required this.description,
    required this.type,
    required this.date,
    required this.createdAt,
  });

  factory Expense.fromMap(Map<String, dynamic> map) {
    return Expense(
      id: map['id'],
      amount: map['amount'],
      description: map['description'],
      type: map['type'],
      date: map['date'],
      createdAt: map['created_at'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'amount': amount,
      'description': description,
      'type': type,
      'date': date,
      'created_at': createdAt,
    };
  }
}

