class CarouselModel {
  final List<String> images;
  final double height;
  final double padding;
  final bool autoPlay;
  final int autoPlayIntervalSeconds;

  CarouselModel({
    required this.images,
    required this.height,
    required this.padding,
    required this.autoPlay,
    required this.autoPlayIntervalSeconds,
  });

  factory CarouselModel.fromJson(Map<String, dynamic> json) {
    final imagesRaw = json['images'];
    final images = <String>[];
    if (imagesRaw is List) {
      for (final e in imagesRaw) {
        if (e != null) images.add(e.toString());
      }
    }

    return CarouselModel(
      images: images,
      height: _toDouble(json['height'], 220),
      padding: _toDouble(json['padding'], 12),
      autoPlay: (json['autoPlay'] == true),
      autoPlayIntervalSeconds: (json['autoPlayIntervalSeconds'] is int)
          ? json['autoPlayIntervalSeconds']
          : int.tryParse(json['autoPlayIntervalSeconds']?.toString() ?? '') ?? 3,
    );
  }

  static double _toDouble(dynamic value, double defaultValue) {
    if (value == null) return defaultValue;
    if (value is num) return value.toDouble();
    final parsed = double.tryParse(value.toString());
    return parsed ?? defaultValue;
  }

  Map<String, dynamic> toJson() => {
    'images': images,
    'height': height,
    'padding': padding,
    'autoPlay': autoPlay,
    'autoPlayIntervalSeconds': autoPlayIntervalSeconds,
  };
}
