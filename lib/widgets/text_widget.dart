import 'package:flutter/material.dart';
import '../../models/text_model.dart';

class TextBlockWidget extends StatelessWidget {
  final TextModel model;
  const TextBlockWidget({super.key, required this.model});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(model.padding),
      child: Text(
        model.value,
        style: model.toTextStyle(),
        textAlign: model.align,
      ),
    );
  }
}
