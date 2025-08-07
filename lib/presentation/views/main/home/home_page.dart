import 'package:clean_e_commarce/presentation/views/main/home/widget/carosel_slider_widget.dart';
import 'package:clean_e_commarce/presentation/views/main/product/product_view.dart';
import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(
                height: 300,
                child: ProductView(categoryId: '67c35b395e8a445235de197e')),
            SizedBox(height: 300, child: CaroselSliderWidget())
          ],
        ),
      ),
    );
  }
}
