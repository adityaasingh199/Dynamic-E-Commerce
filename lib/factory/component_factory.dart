import 'package:flutter/material.dart';

import '../models/banner_model.dart';
import '../models/carousel_model.dart';
import '../models/text_model.dart';
import '../models/video_model.dart';
import '../models/product_grid_model.dart';
import '../widgets/banner_widget.dart';
import '../widgets/carousel_widget.dart';
import '../widgets/product_grid_widget.dart';
import '../widgets/text_widget.dart';
import '../widgets/video_widget.dart';



class ComponentFactory {
  static Widget build(dynamic model) {
    if (model is BannerModel) {
      return BannerWidget(model: model);
    }

    if (model is CarouselModel) {
      return CarouselWidget(model: model);
    }

    if (model is TextModel) {
      return TextBlockWidget(model: model);
    }

    if (model is VideoModel) {
      return VideoWidget(model: model);
    }

    if (model is ProductGridModel) {
      return ProductGridWidget(model: model);
    }

    return const SizedBox.shrink();
  }
}
