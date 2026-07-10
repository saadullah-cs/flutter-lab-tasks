class FoodModel {
  final String? name;
  final String? restaurant;
  final double? price;
  final double? rating;
  final List<String>? images;

  FoodModel({this.name, this.restaurant, this.price, this.rating, this.images});

  factory FoodModel.fromJson(Map<String, dynamic> json) {
    return FoodModel(
      name: json['name'],
      restaurant: json['restaurant'],
      // Convert to double in case the JSON passes an integer
      price: json['price']?.toDouble(),
      rating: json['rating']?.toDouble(),
      // Safely parse the list of strings
      images: json['images'] != null ? List<String>.from(json['images']) : [],
    );
  }
}