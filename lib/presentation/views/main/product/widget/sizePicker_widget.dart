import 'package:clean_e_commarce/domain/entities/product/product.dart';
import 'package:clean_e_commarce/presentation/blocs/productOption/product_option_bloc.dart';
import 'package:clean_e_commarce/presentation/blocs/productOption/product_option_event.dart';
import 'package:clean_e_commarce/presentation/blocs/productOption/product_option_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SizepickerWidget extends StatelessWidget {
  const SizepickerWidget({super.key, required this.products});
  final Product products;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProductOptionBloc, ProductOptionState>(
        builder: (context, state) {
      return Wrap(
        children: products.sizes.map((sizes) {
          final isSelected = state.selectedSize == sizes;
          return GestureDetector(
            onTap: () {
              context.read<ProductOptionBloc>().add(SelectSize(sizes));
            },
            child: Container(
              margin: const EdgeInsets.all(4),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                  color: isSelected ? Colors.blue : Colors.white,
                  border:
                      Border.all(color: isSelected ? Colors.blue : Colors.red),
                  borderRadius: BorderRadius.circular(8)),
              child: Text(
                sizes,
                style: TextStyle(
                    color: isSelected
                        ? Colors.white
                        : const Color.fromARGB(255, 67, 0, 0),
                    fontWeight: FontWeight.bold),
              ),
            ),
          );
        }).toList(),
      );
    });
  }
}
