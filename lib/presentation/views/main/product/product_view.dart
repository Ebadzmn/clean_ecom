import 'package:clean_e_commarce/core/router/app_router.dart';
import 'package:clean_e_commarce/core/theme/app_color.dart';

import 'package:clean_e_commarce/presentation/blocs/product/product_bloc.dart';
import 'package:clean_e_commarce/presentation/blocs/product/product_event.dart';
import 'package:clean_e_commarce/presentation/blocs/product/product_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class ProductView extends StatefulWidget {
  final String categoryId;

  const ProductView({super.key, required this.categoryId});

  @override
  State<ProductView> createState() => _ProductViewState();
}

class _ProductViewState extends State<ProductView> {
  final ScrollController _scrollController = ScrollController();
  final int _pageSize = 5;

  @override
  void initState() {
    super.initState();

    context.read<ProductBloc>().add(FetchProductPageEvent(
          page: 1,
          count: _pageSize,
          categoryId: widget.categoryId,
        ));

    _scrollController.addListener(() {
      final bloc = context.read<ProductBloc>();
      final state = bloc.state;

      if (_scrollController.position.pixels >=
              _scrollController.position.maxScrollExtent - 200 &&
          state is ProductPageLoaded &&
          !bloc.isFetching &&
          !state.hasReachedMax) {
        bloc.add(FetchProductPageEvent(
          page: bloc.page,
          count: _pageSize,
          categoryId: widget.categoryId,
        ));
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.only(top: 16),
        child: SizedBox(
            height: 220, // Set enough height for horizontal list
            child: BlocBuilder<ProductBloc, ProductState>(
              builder: (context, state) {
                if (state is ProductInitial || state is ProductLoading) {
                  return const Center(child: CircularProgressIndicator());
                } else if (state is ProductPageLoaded) {
                  final products = state.products;

                  return SizedBox(
                    height: 250,
                    child: ListView.builder(
                        controller: _scrollController,
                        scrollDirection: Axis.horizontal,
                        itemCount: state.hasReachedMax
                            ? products.length
                            : products.length + 1,
                        itemBuilder: (context, index) {
                          if (index < products.length) {
                            final product = products[index];
                            return SizedBox(
                              width: 200,
                              child: GestureDetector(
                                onTap: () {
                                  context.push(AppRoutes.productDetailsPage,
                                      extra: product.id);
                                },
                                child: Card(
                                  margin: const EdgeInsets.symmetric(
                                      horizontal: 10),
                                  shape: RoundedRectangleBorder(
                                    side: const BorderSide(
                                        color: Colors.grey, width: 0.5),
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Container(
                                    color: Colors.white,
                                    child: Padding(
                                      padding: const EdgeInsets.all(10),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Center(
                                            child: Image.network(
                                              product.photos.isNotEmpty
                                                  ? product.photos.first
                                                  : 'https://via.placeholder.com/150',
                                              width: 110,
                                              height: 70,
                                              fit: BoxFit.cover,
                                            ),
                                          ),
                                          const SizedBox(height: 10),
                                          Text(
                                            product.title ?? 'No Title',
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: GoogleFonts.montserrat(
                                              textStyle: const TextStyle(
                                                fontWeight: FontWeight.bold,
                                                fontSize: 12,
                                              ),
                                            ),
                                          ),
                                          Text(
                                            product.description ?? '',
                                            maxLines: 2,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                          const SizedBox(height: 6),
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Text(
                                                '${product.currentPrice.toString() ?? '0'} BDT',
                                                style: const TextStyle(
                                                  fontWeight: FontWeight.bold,
                                                  fontSize: 14,
                                                ),
                                              ),
                                              Container(
                                                height: 40,
                                                width: 40,
                                                decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(16),
                                                  color: AppColors
                                                      .splashbackground,
                                                ),
                                                child: IconButton(
                                                  color: Colors.white,
                                                  onPressed: () {
                                                    // Add to cart or action
                                                  },
                                                  icon: const Icon(Icons.add),
                                                ),
                                              ),
                                            ],
                                          )
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            );
                          } else {
                            return const Padding(
                              padding: EdgeInsets.symmetric(vertical: 22),
                              child: Center(child: CircularProgressIndicator()),
                            );
                          }
                        }),
                  );
                }
                return const SizedBox();
              },
            )),
      ),
    );
  }
}
