import 'package:dynamic_commerce/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/page_bloc/page_bloc.dart';



import '../../models/banner_model.dart';
import '../../models/carousel_model.dart';
import '../../models/text_model.dart';
import '../../models/video_model.dart';
import '../../models/product_grid_model.dart';

import '../bloc/cart_bloc/cart_bloc.dart';
import '../bloc/cart_bloc/cart_state.dart';
import '../bloc/page_bloc/page_state.dart';
import '../widgets/banner_widget.dart';
import '../widgets/carousel_widget.dart';
import '../widgets/text_widget.dart';
import '../widgets/video_widget.dart';
import '../widgets/product_grid_widget.dart';

import 'cart_page.dart';

class RenderedPage extends StatelessWidget {
  const RenderedPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: true,
        surfaceTintColor: Colors.white,
        centerTitle: true,
        title: const Text("Discover",style: TextStyle(fontWeight: FontWeight.w600),),
        actionsPadding: EdgeInsets.only(right: 5),
        actions: [
          BlocBuilder<CartBloc, CartState>(
            builder: (_, state) {
              return GestureDetector(
                onTap: (){
                  Navigator.push(
                    context,
                    PageRouteBuilder(
                      transitionDuration: const Duration(milliseconds: 400),
                      pageBuilder: (context, animation, secondaryAnimation) => CartPage(),
                      transitionsBuilder: (context, animation, secondaryAnimation, child) {
                        const begin = Offset(1.0, 0.0);
                        const end = Offset.zero;
                        const curve = Curves.easeInOut;
                        var tween = Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
                        return SlideTransition(position: animation.drive(tween), child: child);
                      },
                    ),
                  );
                },
                child: Stack(
                  alignment: Alignment.topRight,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.shopping_cart,color: Color(0xb3000000),size: 25,),
                      onPressed: () {
                        Navigator.push(
                          context,
                          PageRouteBuilder(
                            transitionDuration: const Duration(milliseconds: 400),
                            pageBuilder: (context, animation, secondaryAnimation) => CartPage(),
                            transitionsBuilder: (context, animation, secondaryAnimation, child) {
                              const begin = Offset(1.0, 0.0);
                              const end = Offset.zero;
                              const curve = Curves.easeInOut;
                              var tween = Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
                              return SlideTransition(position: animation.drive(tween), child: child);
                            },
                          ),
                        );
                      },
                    ),
                    if (state.items.isNotEmpty)
                      Positioned(
                        right: 6,
                        top: 3,
                        child: CircleAvatar(
                          radius: 9,
                          backgroundColor: AppTheme.primaryColor,
                          child: Text(
                            state.items.length.toString(),
                            style: const TextStyle(
                              fontSize: 10,
                              color: Colors.white,
                              fontWeight: FontWeight.w800
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              );
            },
          ),
        ],
      ),

      body: BlocBuilder<PageBloc, PageState>(
        builder: (context, state) {
          if (state is PageLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is PageError) {
            return Center(child: Text(state.message));
          }

          if (state is PageLoaded) {
            return ListView(
              children: state.components.map<Widget>((component) {
                if (component is BannerModel) {
                  return BannerWidget(model: component);
                }

                if (component is CarouselModel) {
                  return CarouselWidget(model: component);
                }

                if (component is TextModel) {
                  return TextBlockWidget(model: component);
                }

                if (component is VideoModel) {
                  return VideoWidget(model: component);
                }

                if (component is ProductGridModel) {
                  return ProductGridWidget(model: component);
                }

                return const SizedBox.shrink();
              }).toList(),
            );
          }

          return const Center(
            child: Text("Enter JSON first."),
          );
        },
      ),
    );
  }
}
