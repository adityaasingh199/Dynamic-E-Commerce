import 'package:dynamic_commerce/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../models/product_model.dart';
import '../bloc/cart_bloc/cart_bloc.dart';
import '../bloc/cart_bloc/cart_event.dart';
import '../bloc/cart_bloc/cart_state.dart';

class ProductCard extends StatelessWidget {
  final ProductModel product;
  const ProductCard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black12.withOpacity(0.05),
            blurRadius: 8,
            spreadRadius: 2,
          )
        ],
      ),

      child: Stack(
        children: [
          Column(

            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// IMAGE BOX
              ClipRRect(
                borderRadius: const BorderRadius.vertical(top: Radius.circular(18)),
                child: Image.network(
                  product.image,
                  height: 125,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),

              const SizedBox(height: 8),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    /// NAME
                    Text(
                      product.name,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                      maxLines: 1,
                    ),

                    /// DETAILS
                    Text(
                      product.details,
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.grey[600],
                      ),
                      maxLines: 1,
                    ),

                    const SizedBox(height: 4),

                    /// PRICE
                    Text(
                      "₹${product.price}",
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        color: Color(0xffFF660E),
                      ),
                    ),

                    const SizedBox(height: 7),

                    /// CART BUTTON / QTY
                    BlocBuilder<CartBloc, CartState>(
                      builder: (context, state) {
                        final qty = state.items[product];


                        if (qty == null) {
                          return GestureDetector(
                            onTap: ()=>context.read<CartBloc>().add(AddQuantity(product)),
                            child: Container(
                              width: double.infinity,
                              padding: const EdgeInsets.symmetric(vertical: 6),
                              decoration: BoxDecoration(
                                color: Color(0xffffffff),
                                borderRadius: BorderRadius.circular(11),
                                border: Border.all(color:AppTheme.primaryColor,width: 1)
                              ),
                              child: Center(
                                child: Text(
                                  "Add to Cart",
                                  style: TextStyle(color: AppTheme.primaryColor,fontSize: 16,fontWeight: FontWeight.w500),
                                ),
                              ),
                            ),
                          );
                        }


                        return Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: AppTheme.primaryColor,
                            borderRadius: BorderRadius.circular(11),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              // Minus
                              GestureDetector(
                                onTap: () {
                                  context
                                      .read<CartBloc>()
                                      .add(RemoveQuantity(product));
                                },
                                child: const Icon(Icons.remove, size: 22,color: Colors.white,),
                              ),

                              const SizedBox(width: 14),

                              /// Quantity
                              Text(
                                qty.toString(),
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,color: Colors.white
                                ),
                              ),

                              const SizedBox(width: 14),

                              /// Plus
                              GestureDetector(
                                onTap: () {
                                  context
                                      .read<CartBloc>()
                                      .add(AddQuantity(product));
                                },
                                child: const Icon(Icons.add, size: 22,color: Colors.white,),
                              ),
                            ],
                          ),
                        );
                      },
                    ),


                  ],
                ),
              ),
            ],
          ),
          Align(
            alignment: Alignment.topRight,
            child: Container(
                padding: EdgeInsets.all(6),
                decoration: BoxDecoration(
                    color: AppTheme.primaryColor,
                    borderRadius: BorderRadius.only(topRight: Radius.circular(18),bottomLeft: Radius.circular(8))
                ),
                child: Icon(Icons.favorite_border_rounded,size: 23,color: Colors.white,)
            ),
          ),
        ],
      ),
    );
  }
}
