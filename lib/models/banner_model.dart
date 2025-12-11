class BannerModel {
  final String image;
  final double height;
  final double padding;
  final double radius;

  BannerModel({
    required this.image,
    required this.height,
    required this.padding,
    required this.radius,
  });

  factory BannerModel.fromJson(Map<String, dynamic> json) {
    return BannerModel(
      image: json['image']?.toString() ?? '',
      height: _toDouble(json['height'], 180),
      padding: _toDouble(json['padding'], 16),
      radius: _toDouble(json['radius'], 12),
    );
  }

  static double _toDouble(dynamic value, double defaultValue) {
    if (value == null) return defaultValue;
    if (value is num) return value.toDouble();
    final parsed = double.tryParse(value.toString());
    return parsed ?? defaultValue;
  }

  Map<String, dynamic> toJson() => {
    'image': image,
    'height': height,
    'padding': padding,
    'radius': radius,
  };
}
