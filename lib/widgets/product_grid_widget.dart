import 'package:dynamic_commerce/screens/product_cart.dart';
import 'package:flutter/material.dart';
import '../../models/product_grid_model.dart';
import '../../models/product_model.dart';

class ProductGridWidget extends StatelessWidget {
  final ProductGridModel model;

  const ProductGridWidget({super.key, required this.model});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(model.padding),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: model.products.length,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: model.columns,
          mainAxisSpacing: model.spacing,
          crossAxisSpacing: model.spacing,
          childAspectRatio: 0.65,
        ),
        itemBuilder: (_, index) {
          final ProductModel p = model.products[index];
          return ProductCard(product: p);
        },
      ),
    );
  }
}
