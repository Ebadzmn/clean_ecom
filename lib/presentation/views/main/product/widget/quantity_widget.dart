import 'package:clean_e_commarce/domain/entities/product/product.dart';
import 'package:clean_e_commarce/presentation/blocs/productOption/product_option_bloc.dart';
import 'package:clean_e_commarce/presentation/blocs/productOption/product_option_event.dart';
import 'package:clean_e_commarce/presentation/blocs/productOption/product_option_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class QuantityWidget extends StatelessWidget {
  const QuantityWidget({super.key, required this.products});
  final Product products;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProductOptionBloc, ProductOptionState>(
        builder: (context, state) {
      return Row(
        children: [
          IconButton(
              onPressed: () {
                if (state.quantity > 1) {
                  context.read<ProductOptionBloc>().add(DecreamentQuantity());
                }
              },
              icon: const Icon(Icons.remove)),
          Text('${state.quantity}'),
          IconButton(
              onPressed: () {
                context.read<ProductOptionBloc>().add(IncreamentQuantity());
              },
              icon: const Icon(Icons.add))
        ],
      );
    });
  }
}
