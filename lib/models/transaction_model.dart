class TransactionModel {
  final int id;
  final String createdAt;
  final double totalAmount;
  final double payAmount;
  final double changeAmount;

  TransactionModel({
    required this.id,
    required this.createdAt,
    required this.totalAmount,
    required this.payAmount,
    required this.changeAmount,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'created_at': createdAt,
      'total_amount': totalAmount,
      'pay_amount': payAmount,
      'change_amount': changeAmount,
    };
  }

  factory TransactionModel.fromMap(Map<String, dynamic> map) {
    return TransactionModel(
      id: map['id'],
      createdAt: map['created_at'],
      totalAmount: (map['total_amount'] as num).toDouble(),
      payAmount: (map['pay_amount'] as num).toDouble(),
      changeAmount: (map['change_amount'] as num).toDouble(),
    );
  }
}
