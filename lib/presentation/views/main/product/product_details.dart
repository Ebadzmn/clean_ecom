import 'package:clean_e_commarce/domain/entities/product/product.dart';
import 'package:clean_e_commarce/presentation/blocs/cart/cart_bloc.dart';
import 'package:clean_e_commarce/presentation/blocs/product/product_bloc.dart';
import 'package:clean_e_commarce/presentation/blocs/product/product_event.dart';
import 'package:clean_e_commarce/presentation/blocs/product/product_state.dart';
import 'package:clean_e_commarce/presentation/blocs/productOption/product_option_bloc.dart';
import 'package:clean_e_commarce/presentation/blocs/wishList/wish_list_bloc.dart';
import 'package:clean_e_commarce/presentation/views/main/product/widget/colorPicker_widget.dart';
import 'package:clean_e_commarce/presentation/views/main/product/widget/quantity_widget.dart';
import 'package:clean_e_commarce/presentation/views/main/product/widget/sizePicker_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProductDetails extends StatefulWidget {
  final String productId;
  const ProductDetails({super.key, required this.productId});

  @override
  State<ProductDetails> createState() => _ProductDetailsState();
}

class _ProductDetailsState extends State<ProductDetails> {
  int _currentIndex = 0;
  final PageController _pageController = PageController();
  @override
  void initState() {
    super.initState();
    context
        .read<ProductBloc>()
        .add(FetchProductDetailsIdEvent(id: widget.productId));
  }

  @override
  Widget build(BuildContext context) {
    print("🟢 Received productId: ${widget.productId}");

    return BlocListener<WishListBloc, WishListState>(
      listener: (context, state) {
        if (state is wishListSuccess) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
                content: Text(state.message), backgroundColor: Colors.green),
          );
        } else if (state is WishListError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.message), backgroundColor: Colors.red),
          );
        }
      },
      child: BlocListener<CartBloc, CartState>(
        listener: (context, state) {
          if (state is addCartSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                  content: Text(state.message), backgroundColor: Colors.green),
            );
          } else if (state is CartError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                  content: Text(state.message), backgroundColor: Colors.red),
            );
          }
        },
        child: Scaffold(
          appBar: AppBar(
            title: const Text('Product Details'),
          ),
          body: BlocBuilder<ProductBloc, ProductState>(
            builder: (context, state) {
              if (state is ProductLoading) {
                return const Center(child: CircularProgressIndicator());
              } else if (state is ProductDetailsLoad) {
                final Product product = state.products;

                return Column(
                  children: [
                    Column(
                      children: [
                        SizedBox(
                          height: 250,
                          child: PageView.builder(
                              controller: _pageController,
                              itemCount: product.photos.length,
                              onPageChanged: (index) {
                                setState(() {
                                  _currentIndex = index;
                                });
                              },
                              itemBuilder: (contex, index) {
                                return Padding(
                                  padding: const EdgeInsets.all(10.0),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(16),
                                    child: Container(
                                      color: Colors.grey,
                                      child: Image.network(
                                        product.photos[index],
                                        fit: BoxFit.cover,
                                        width: double.infinity,
                                        height: double.infinity,
                                      ),
                                    ),
                                  ),
                                );
                              }),
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: List.generate(
                                product.photos.length,
                                (index) => AnimatedContainer(
                                      duration:
                                          const Duration(milliseconds: 300),
                                      margin: const EdgeInsets.symmetric(
                                          horizontal: 8),
                                      width: _currentIndex == index ? 10 : 8,
                                      height: _currentIndex == index ? 10 : 8,
                                      decoration: BoxDecoration(
                                          color: _currentIndex == index
                                              ? Colors.blue
                                              : Colors.grey),
                                    ))),
                      ],
                    ),
                    SizedBox(
                      height: 500,
                      child: ListView(
                        padding: const EdgeInsets.all(16.0),
                        children: [
                          /// Product Title
                          Text(
                            product.title,
                            style: const TextStyle(
                                fontSize: 22, fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 8),

                          /// Product Description
                          Text(
                            product.description,
                            style: const TextStyle(
                                fontSize: 16, color: Colors.grey),
                          ),
                          const SizedBox(height: 20),

                          /// Color Picker
                          const Text("Select Color",
                              style: TextStyle(
                                  fontSize: 18, fontWeight: FontWeight.w600)),
                          const SizedBox(height: 10),
                          colorPicker(products: product),
                          const SizedBox(height: 20),

                          /// Size Picker
                          const Text("Select Size",
                              style: TextStyle(
                                  fontSize: 18, fontWeight: FontWeight.w600)),
                          const SizedBox(height: 10),
                          SizepickerWidget(products: product),
                          const SizedBox(height: 20),

                          /// Quantity
                          const Text("Quantity",
                              style: TextStyle(
                                  fontSize: 18, fontWeight: FontWeight.w600)),
                          const SizedBox(height: 10),
                          QuantityWidget(products: product),
                          const SizedBox(height: 30),

                          /// Action Buttons
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              ElevatedButton.icon(
                                onPressed: () {
                                  context.read<WishListBloc>().add(
                                      addWishListEvent(
                                          productId: widget.productId));
                                },
                                icon: const Icon(Icons.favorite_border),
                                label: const Text('Wishlist'),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.pinkAccent,
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 20, vertical: 12),
                                ),
                              ),
                              ElevatedButton.icon(
                                onPressed: () {
                                  final selectedColor = context
                                      .read<ProductOptionBloc>()
                                      .state
                                      .selectedColor;
                                  final selectedSize = context
                                      .read<ProductOptionBloc>()
                                      .state
                                      .selectedSize;
                                  final selectedQuantity = context
                                      .read<ProductOptionBloc>()
                                      .state
                                      .quantity;

                                  if (selectedColor == null ||
                                      selectedSize == null ||
                                      selectedQuantity <= 0) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                          content: Text(
                                              'Please select all options before adding to cart')),
                                    );
                                    return;
                                  }

                                  context.read<CartBloc>().add(addCartEvent(
                                      productId: widget.productId,
                                      color: selectedColor,
                                      size: selectedSize,
                                      Quantity: selectedQuantity));
                                },
                                icon: const Icon(Icons.shopping_cart),
                                label: const Text('Add to Cart'),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.green,
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 20, vertical: 12),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),
                        ],
                      ),
                    ),
                  ],
                );
              } else if (state is ProductError) {
                return Center(child: Text(state.message));
              } else {
                return const Center(child: Text('No product found.'));
              }
            },
          ),
        ),
      ),
    );
  }
}
