import 'package:clean_e_commarce/presentation/blocs/cart/cart_bloc.dart';
import 'package:clean_e_commarce/presentation/views/injection_container.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CartlistPage extends StatelessWidget {
  const CartlistPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<CartBloc>()..add(fetchCartListEvent()),
      child: Scaffold(
        body: BlocConsumer<CartBloc, CartState>(
          listener: (context, state) {
            if (state is CartError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(state.message)),
              );
            }
          },
          builder: (context, state) {
            if (state is CartLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is CartListLoad) {
              final cartItems = state.cartItem;
              if (cartItems.isEmpty) {
                return const Center(child: Text('Your cart is empty'));
              }

              double grandTotal = cartItems.fold(
                0,
                (sum, item) =>
                    sum + (item.productModel.currentPrice * item.quantity),
              );

              return Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: ListView.builder(
                      itemCount: cartItems.length,
                      itemBuilder: (context, index) {
                        final item = cartItems[index];
                        return ListTile(
                          title: Text(item.productModel.title),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                  'Unit Price ${item.productModel.currentPrice}'),
                              Text(
                                  'Total Price ${(item.productModel.currentPrice * item.quantity).toStringAsFixed(2)}'),
                              Row(
                                children: [
                                  IconButton(
                                    onPressed: () {
                                      if (item.quantity > 1) {
                                        context
                                            .read<CartBloc>()
                                            .add(updateCartEvent(
                                              cartItemId: item.id,
                                              Quantity: item.quantity - 1,
                                            ));
                                      }
                                    },
                                    icon: const Icon(Icons.remove),
                                  ),
                                  Text('${item.quantity}'),
                                  IconButton(
                                    onPressed: () {
                                      context
                                          .read<CartBloc>()
                                          .add(updateCartEvent(
                                            cartItemId: item.id,
                                            Quantity: item.quantity + 1,
                                          ));
                                    },
                                    icon: const Icon(Icons.add),
                                  ),
                                  IconButton(
                                      onPressed: () {
                                        context.read<CartBloc>().add(
                                            deleteCartEvent(
                                                cartItemId: item.id));
                                      },
                                      icon: const Icon(Icons.delete))
                                ],
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(12.0),
                    child:
                        Text("Grand Total: ৳${grandTotal.toStringAsFixed(2)}"),
                  )
                ],
              );
            } else if (state is CartError) {
              return Center(child: Text(state.message));
            }

            return const SizedBox();
          },
        ),
      ),
    );
  }
}
