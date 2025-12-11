import 'package:dynamic_commerce/screens/json_input_page.dart';
import 'package:dynamic_commerce/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'bloc/cart_bloc/cart_bloc.dart';
import 'bloc/page_bloc/page_bloc.dart';

void main() {
  runApp(const DynamicApp());
}

class DynamicApp extends StatelessWidget {
  const DynamicApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => PageBloc()),
        BlocProvider(create: (_) => CartBloc()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: "Dynamic Renderer",
        theme: AppTheme.lightTheme,
        home: const JsonInputPage(),
      ),
    );
  }
}
