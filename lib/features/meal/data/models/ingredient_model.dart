class IngredientModel {
  final String? name;
  final String? amount;

  const IngredientModel({this.name, this.amount});

  factory IngredientModel.fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return const IngredientModel();
    }

    return IngredientModel(
      name: json['name'] as String?,
      amount: json['amount'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {'name': name, 'amount': amount};
  }
}
