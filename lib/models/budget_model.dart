class BudgetModel {
  final String id;
  final String category;
  final double limit;

  BudgetModel({
    required this.id,
    required this.category,
    required this.limit,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'category': category,
      'limit': limit,
    };
  }

  factory BudgetModel.fromMap(Map<String, dynamic> map) {
    return BudgetModel(
      id: map['id'].toString(),
      category: map['category'].toString(),
      limit: (map['limit'] as num).toDouble(),
    );
  }
}