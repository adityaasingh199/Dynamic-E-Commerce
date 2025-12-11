import 'package:dynamic_commerce/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/page_bloc/page_bloc.dart';
import '../bloc/page_bloc/page_event.dart';
import 'rendered_page.dart';

class JsonInputPage extends StatefulWidget {
  const JsonInputPage({super.key});

  @override
  State<JsonInputPage> createState() => _JsonInputPageState();
}

class _JsonInputPageState extends State<JsonInputPage> {
  final TextEditingController controller = TextEditingController();

  @override
  void initState() {
    super.initState();

    controller.text = '''
{
  "page": {
    "components": [

      {
        "type": "carousel",
        "images": [
          "https://picsum.photos/900/300?1",
          "https://picsum.photos/900/300?2",
          "https://picsum.photos/900/300?3"
        ],
        "height": 200,
        "padding": 14,
        "autoPlay": true,
        "autoPlayIntervalSeconds": 3
      },

      {
        "type": "product_grid",
        "products": [
          {
            "name": "Wireless Earbuds",
            "details": "Bluetooth 5.3 | 40hr Backup",
            "image": "https://picsum.photos/200?earbuds",
            "price": 1999
          },
          {
            "name": "Digital Watch",
            "details": "Waterproof | Fitness Tracking",
            "image": "https://picsum.photos/200?watch",
            "price": 2499
          },
          {
            "name": "Women's Jacket",
            "details": "Winter Wear",
            "image": "https://picsum.photos/200?jacket",
            "price": 1299
          },
          {
            "name": "Sneakers",
            "details": "Breathable Comfort",
            "image": "https://picsum.photos/200?sneakers",
            "price": 1799
          }
        ],
        "columns": 2,
        "spacing": 12,
        "padding": 14
      },

      {
        "type": "banner",
        "image": "https://picsum.photos/1200/400?sale-banner",
        "padding": 16,
        "radius": 16
      },

      {
        "type": "product_grid",
        "products": [
          {
            "name": "Laptop Backpack",
            "details": "Shockproof | Waterproof",
            "image": "https://picsum.photos/200?bag",
            "price": 999
          },
          {
            "name": "Wireless Keyboard",
            "details": "Low Noise | Rechargeable",
            "image": "https://picsum.photos/200?keyboard",
            "price": 1599
          },
          {
            "name": "Gaming Mouse",
            "details": "RGB | 7200 DPI",
            "image": "https://picsum.photos/200?mouse",
            "price": 899
          },
          {
            "name": "Portable Speaker",
            "details": "Deep Bass | Bluetooth",
            "image": "https://picsum.photos/200?speaker",
            "price": 2199
          }
        ],
        "columns": 2,
        "spacing": 12,
        "padding": 14
      }

    ]
  }
}

''';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        surfaceTintColor: Colors.white,
        title: const Text("Enter JSON"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Expanded(
              child: TextField(
                controller: controller,
                maxLines: null,
                expands: true,
                decoration: InputDecoration(
                  contentPadding: EdgeInsets.symmetric(vertical: 0,horizontal: 12),
                  hintText: "Paste JSON here...",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                style: FilledButton.styleFrom(backgroundColor: AppTheme.primaryColor),
                onPressed: () {
                  context
                      .read<PageBloc>()
                      .add(LoadPageFromJson(controller.text));

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const RenderedPage(),
                    ),
                  );
                },
                child: const Text("Generate UI"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
