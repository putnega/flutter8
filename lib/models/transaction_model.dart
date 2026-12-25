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
      'createdAt': createdAt,
      'totalAmount': totalAmount,
      'payAmount': payAmount,
      'changeAmount': changeAmount,
    };
  }

  factory TransactionModel.fromMap(Map<String, dynamic> map) {
    return TransactionModel(
      id: map['id'],
      createdAt: map['createdAt'],
      totalAmount: (map['totalAmount'] as num).toDouble(),
      payAmount: (map['payAmount'] as num).toDouble(),
      changeAmount: (map['changeAmount'] as num).toDouble(),
    );
  }
}
