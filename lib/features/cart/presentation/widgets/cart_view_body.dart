import 'package:e_commerce/features/cart/presentation/widgets/custom_page_view.dart';
import 'package:e_commerce/features/cart/presentation/widgets/page_content.dart';
import 'package:e_commerce/features/cart/presentation/widgets/size_selector.dart';
import 'package:flutter/material.dart';

class CartViewBody extends StatelessWidget {
  const CartViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return const SafeArea(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 15),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomPageview(),
              SizedBox(height: 11),
              SizeSelector(),
              SizedBox(height: 14),
              PageContent(),
            ],
          ),
        ),
      ),
    );
  }
}
