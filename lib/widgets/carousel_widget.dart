import 'dart:async';
import 'package:flutter/material.dart';
import '../../models/carousel_model.dart';

class CarouselWidget extends StatefulWidget {
  final CarouselModel model;

  const CarouselWidget({super.key, required this.model});

  @override
  State<CarouselWidget> createState() => _CarouselWidgetState();
}

class _CarouselWidgetState extends State<CarouselWidget> {
  late PageController controller;
  Timer? timer;

  @override
  void initState() {
    super.initState();
    controller = PageController();

    if (widget.model.autoPlay) {
      timer = Timer.periodic(
        Duration(seconds: widget.model.autoPlayIntervalSeconds),
            (_) {
          if (!controller.hasClients) return;
          int next = (controller.page?.round() ?? 0) + 1;
          controller.animateToPage(
            next % widget.model.images.length,
            duration: const Duration(milliseconds: 400),
            curve: Curves.easeOut,
          );
        },
      );
    }
  }

  @override
  void dispose() {
    timer?.cancel();
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final model = widget.model;

    if (model.images.isEmpty) return const SizedBox.shrink();

    return Padding(
      padding: EdgeInsets.all(model.padding),
      child: SizedBox(
        height: model.height,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: PageView.builder(
            controller: controller,
            itemCount: model.images.length,
            itemBuilder: (_, i) => Image.network(
              model.images[i],
              fit: BoxFit.cover,
            ),
          ),
        ),
      ),
    );
  }
}
