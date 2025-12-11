class VideoModel {
  final String url;
  final bool autoPlay;
  final bool loop;
  final double height;
  final double padding;

  VideoModel({
    required this.url,
    required this.autoPlay,
    required this.loop,
    required this.height,
    required this.padding,
  });

  factory VideoModel.fromJson(Map<String, dynamic> json) {
    return VideoModel(
      url: json['url']?.toString() ?? '',
      autoPlay: (json['autoPlay'] == true),
      loop: (json['loop'] == true),
      height: _toDouble(json['height'], 200),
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
    'url': url,
    'autoPlay': autoPlay,
    'loop': loop,
    'height': height,
    'padding': padding,
  };
}
