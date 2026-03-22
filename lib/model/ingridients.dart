class Ingredients {
  Ingredients({this.calorie, this.proteins, this.fots, this.carbs});
  String? calorie;
  String? proteins;
  String? fots;
  String? carbs;

  factory Ingredients.fromJson(Map<String, dynamic> map) {
    return Ingredients(
      calorie: map['calorie'],
      proteins: map['proteins'],
      fots: map['fats'],
      carbs: map['carbs'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'calorie': calorie,
      'proteins': proteins,
      'fats': fots,
      'carbs': carbs,
    };
  }


}
