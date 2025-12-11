import 'package:flutter/material.dart';

class TextModel {
  final String value;
  final double size;
  final String weight;
  final TextAlign align;
  final double padding;

  TextModel({
    required this.value,
    required this.size,
    required this.weight,
    required this.align,
    required this.padding,
  });

  factory TextModel.fromJson(Map<String, dynamic> json) {
    return TextModel(
      value: json['value']?.toString() ?? '',
      size: _toDouble(json['size'], 16),
      weight: (json['weight']?.toString() ?? 'normal'),
      align: _parseAlign(json['align']),
      padding: _toDouble(json['padding'], 16),
    );
  }

  static TextAlign _parseAlign(dynamic value) {
    final s = value?.toString().toLowerCase();
    switch (s) {
      case 'center':
        return TextAlign.center;
      case 'right':
        return TextAlign.right;
      case 'justify':
        return TextAlign.justify;
      default:
        return TextAlign.left;
    }
  }

  static double _toDouble(dynamic value, double defaultValue) {
    if (value == null) return defaultValue;
    if (value is num) return value.toDouble();
    final parsed = double.tryParse(value.toString());
    return parsed ?? defaultValue;
  }

  TextStyle toTextStyle() {
    return TextStyle(
      fontSize: size,
      fontWeight: weight == 'bold' ? FontWeight.bold : FontWeight.normal,
    );
  }

  Map<String, dynamic> toJson() => {
    'value': value,
    'size': size,
    'weight': weight,
    'align': align.toString(),
    'padding': padding,
  };
}
