import 'package:clean_e_commarce/domain/entities/product/product.dart';
import 'package:clean_e_commarce/presentation/blocs/productOption/product_option_bloc.dart';
import 'package:clean_e_commarce/presentation/blocs/productOption/product_option_event.dart';
import 'package:clean_e_commarce/presentation/blocs/productOption/product_option_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class colorPicker extends StatelessWidget {
  const colorPicker({
    super.key,
    required this.products,
  });

  final Product products;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProductOptionBloc, ProductOptionState>(
      builder: (context, state) {
        return Wrap(
          children: products.colors.map((color) {
            final isSelected = state.selectedColor == color;

            return GestureDetector(
              onTap: () {
                context.read<ProductOptionBloc>().add(SelectColor(color));
              },
              child: Container(
                margin: const EdgeInsets.all(4),
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: isSelected ? Colors.blue : Colors.transparent,
                  border:
                      Border.all(color: isSelected ? Colors.blue : Colors.grey),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  color,
                  style: TextStyle(
                    color: isSelected ? Colors.white : Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            );
          }).toList(),
        );
      },
    );
  }
}
