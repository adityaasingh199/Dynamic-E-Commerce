import 'package:flutter/material.dart';
import '../../models/banner_model.dart';

class BannerWidget extends StatelessWidget {
  final BannerModel model;
  const BannerWidget({super.key, required this.model});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(model.padding),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(model.radius),
        child: Image.network(
          model.image,
          height: model.height,
          width: double.infinity,
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
