class FoodIngredientEntity {
  String name;
  final double weight; // 克，每份菜品中该食材的重量
  final double calories; // 每份菜品中该食材的热量
  final double protein;
  final double fat;
  final double carb;

  FoodIngredientEntity({
    required this.name,
    required this.weight,
    required this.calories,
    required this.protein,
    required this.fat,
    required this.carb,
  });

  // 可选：序列化方法
  Map<String, dynamic> toJson() => {
    'name': name,
    'weight': weight,
    'calories': calories,
    'protein': protein,
    'fat': fat,
    'carb': carb,
  };

  factory FoodIngredientEntity.fromJson(Map<String, dynamic> json) =>
      FoodIngredientEntity(
        name: json['name'] ?? '',
        weight: json['weight']?.toDouble() ?? 0.0,
        calories: json['calories']?.toDouble() ?? 0.0,
        protein: json['protein']?.toDouble() ?? 0.0,
        fat: json['fat']?.toDouble() ?? 0.0,
        carb: json['carb']?.toDouble() ?? 0.0,
      );
}

class IrResultEntity {
  final String name;
  final String imageUrl;
  final double weight; // 克，每份菜品的总重量
  final double calories; // 每份菜品的总热量
  final double protein; // 每份菜品的总蛋白质
  final double fat; // 每份菜品的总脂肪
  final double carb; // 每份菜品的总碳水
  final List<FoodEntity> foodEntities;

  IrResultEntity({required this.imageUrl, required this.foodEntities})
    : name = foodEntities.map((e) => e.name).join('+'),
      weight = foodEntities.fold(0.0, (sum, e) => sum + e.weight),
      calories = foodEntities.fold(0.0, (sum, e) => sum + e.calories),
      protein = foodEntities.fold(0.0, (sum, e) => sum + e.protein),
      fat = foodEntities.fold(0.0, (sum, e) => sum + e.fat),
      carb = foodEntities.fold(0.0, (sum, e) => sum + e.carb);

  // 序列化方法
  Map<String, dynamic> toJson() => {
    'name': name,
    'imageUrl': imageUrl,
    'weight': weight,
    'calories': calories,
    'protein': protein,
    'fat': fat,
    'carb': carb,
    'foodEntities': foodEntities
        .map((ingredient) => ingredient.toJson())
        .toList(),
  };

  factory IrResultEntity.fromJson(Map<String, dynamic> json) => IrResultEntity(
    imageUrl: json['imageUrl'] ?? '',
    foodEntities:
        (json['foodEntities'] as List<dynamic>?)
            ?.map((e) => FoodEntity.fromJson(e))
            .toList() ??
        [],
  );
}

class FoodEntity {
  final String name;
  final double weight; // 克，每份菜品的总重量
  final double calories; // 每份菜品的总热量
  final double protein; // 每份菜品的总蛋白质
  final double fat; // 每份菜品的总脂肪
  final double carb; // 每份菜品的总碳水
  final List<FoodIngredientEntity> ingredients;

  const FoodEntity({
    required this.name,
    required this.weight,
    required this.calories,
    required this.protein,
    required this.fat,
    required this.carb,
    required this.ingredients,
  });

  // 复制方法，用于更新份数
  FoodEntity copyWith({
    String? name,
    String? imageUrl,
    double? weight,
    double? calories,
    double? protein,
    double? fat,
    double? carb,
    List<FoodIngredientEntity>? ingredients,
    int? serving,
  }) {
    return FoodEntity(
      name: name ?? this.name,
      weight: weight ?? this.weight,
      calories: calories ?? this.calories,
      protein: protein ?? this.protein,
      fat: fat ?? this.fat,
      carb: carb ?? this.carb,
      ingredients: ingredients ?? this.ingredients,
    );
  }

  // 序列化方法
  Map<String, dynamic> toJson() => {
    'name': name,
    'weight': weight,
    'calories': calories,
    'protein': protein,
    'fat': fat,
    'carb': carb,
    'ingredients': ingredients
        .map((ingredient) => ingredient.toJson())
        .toList(),
  };

  factory FoodEntity.fromJson(Map<String, dynamic> json) => FoodEntity(
    name: json['name'] ?? '',
    weight: json['weight']?.toDouble() ?? 0.0,
    calories: json['calories']?.toDouble() ?? 0.0,
    protein: json['protein']?.toDouble() ?? 0.0,
    fat: json['fat']?.toDouble() ?? 0.0,
    carb: json['carb']?.toDouble() ?? 0.0,
    ingredients:
        (json['ingredients'] as List<dynamic>?)
            ?.map((e) => FoodIngredientEntity.fromJson(e))
            .toList() ??
        [],
  );
}
