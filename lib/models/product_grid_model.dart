import 'package:dynamic_commerce/models/product_model.dart';

class ProductGridModel {
  final List<ProductModel> products;
  final int columns;
  final double spacing;
  final double padding;

  ProductGridModel({
    required this.products,
    required this.columns,
    required this.spacing,
    required this.padding,
  });

  factory ProductGridModel.fromJson(Map<String, dynamic> json) {
    final raw = json['products'];
    final list = <ProductModel>[];
    if (raw is List) {
      for (final e in raw) {
        if (e is Map<String, dynamic>) {
          list.add(ProductModel.fromJson(e));
        } else if (e is Map) {
          list.add(ProductModel.fromJson(Map<String, dynamic>.from(e)));
        }
      }
    }

    return ProductGridModel(
      products: list,
      columns: (json['columns'] is int) ? json['columns'] : int.tryParse(json['columns']?.toString() ?? '') ?? 2,
      spacing: _toDouble(json['spacing'], 12),
      padding: _toDouble(json['padding'], 12),
    );
  }

  static double _toDouble(dynamic value, double defaultValue) {
    if (value == null) return defaultValue;
    if (value is num) return value.toDouble();
    final parsed = double.tryParse(value.toString());
    return parsed ?? defaultValue;
  }

  Map<String, dynamic> toJson() => {
    'products': products.map((p) => p.toJson()).toList(),
    'columns': columns,
    'spacing': spacing,
    'padding': padding,
  };
}
