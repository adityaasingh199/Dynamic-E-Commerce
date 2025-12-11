
import 'dart:convert';


import 'package:dynamic_commerce/bloc/page_bloc/page_event.dart';
import 'package:dynamic_commerce/bloc/page_bloc/page_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../models/banner_model.dart';
import '../../models/carousel_model.dart';
import '../../models/product_grid_model.dart';
import '../../models/text_model.dart';
import '../../models/video_model.dart';

class PageBloc extends Bloc<PageEvent, PageState> {
  PageBloc() : super(PageInitial()) {
    on<LoadPageFromJson>(_onLoadFromJson);
  }

  void _onLoadFromJson(
      LoadPageFromJson event, Emitter<PageState> emit) {
    try {
      emit(PageLoading());

      final decoded = jsonDecode(event.jsonString);

      if (decoded is! Map || decoded['page'] == null) {
        throw Exception("Missing 'page' key in JSON");
      }

      final page = decoded['page'];

      if (page['components'] is! List) {
        throw Exception("'components' must be a JSON list");
      }

      final componentsJson = page['components'] as List;
      final parsedComponents = <dynamic>[];

      for (final c in componentsJson) {
        if (c is! Map) continue;

        final type = c['type']?.toString().toLowerCase();

        switch (type) {
          case 'banner':
            parsedComponents.add(BannerModel.fromJson(Map<String, dynamic>.from(c)));
            break;

          case 'carousel':
            parsedComponents.add(CarouselModel.fromJson(Map<String, dynamic>.from(c)));
            break;

          case 'text':
            parsedComponents.add(TextModel.fromJson(Map<String, dynamic>.from(c)));
            break;

          case 'video':
            parsedComponents.add(VideoModel.fromJson(Map<String, dynamic>.from(c)));
            break;

          case 'product_grid':
            parsedComponents.add(ProductGridModel.fromJson(Map<String, dynamic>.from(c)));
            break;

          default:
            throw Exception("Unsupported component type: $type");
        }
      }

      emit(PageLoaded(parsedComponents));
    } catch (e) {
      emit(PageError("Invalid JSON: ${e.toString()}"));
    }
  }
}
