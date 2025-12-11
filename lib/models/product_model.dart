class ProductModel {
  final String name;
  final String details;
  final String image;
  final double price;

  ProductModel({
    required this.name,
    required this.details,
    required this.image,
    required this.price,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      name: json['name']?.toString() ?? '',
      details: json['details']?.toString() ?? '',
      image: json['image']?.toString() ?? '',
      price: _toDouble(json['price'], 0.0),
    );
  }

  static double _toDouble(dynamic value, double defaultValue) {
    if (value == null) return defaultValue;
    if (value is num) return value.toDouble();
    final parsed = double.tryParse(value.toString());
    return parsed ?? defaultValue;
  }

  Map<String, dynamic> toJson() => {
    'name': name,
    'details': details,
    'image': image,
    'price': price,
  };

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ProductModel &&
        other.name == name &&
        other.image == image &&
        other.price == price;
  }

  @override
  int get hashCode => Object.hash(name, image, price);
}
