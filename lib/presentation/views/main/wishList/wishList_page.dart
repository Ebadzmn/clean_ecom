import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:clean_e_commarce/presentation/blocs/wishList/wish_list_bloc.dart';

class WishlistPage extends StatelessWidget {
  const WishlistPage({super.key});

  @override
  Widget build(BuildContext context) {
    final scrollController = ScrollController();
    final bloc = context.read<WishListBloc>();

    // Initial fetch
    bloc.add(FetchWishListEvent(page: 1, count: bloc.count));

    scrollController.addListener(() {
      final state = bloc.state;
      if (scrollController.position.pixels >=
              scrollController.position.maxScrollExtent - 200 &&
          state is wishListLoad &&
          !bloc.isFetching &&
          !state.hasReachedMax) {
        bloc.add(FetchWishListEvent(page: bloc.page, count: bloc.count));
      }
    });

    return Scaffold(
      appBar: AppBar(
        title: const Text('Your Wishlist'),
        centerTitle: true,
      ),
      body: BlocBuilder<WishListBloc, WishListState>(
        builder: (context, state) {
          if (state is WishListLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is wishListLoad) {
            final wishList = state.products;

            if (wishList.isEmpty) {
              return const Center(
                child: Text(
                  'Your wishlist is empty!',
                  style: TextStyle(fontSize: 18, color: Colors.grey),
                ),
              );
            }

            return ListView.builder(
              controller: scrollController,
              padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
              itemCount:
                  state.hasReachedMax ? wishList.length : wishList.length + 1,
              itemBuilder: (context, index) {
                if (index < wishList.length) {
                  final item = wishList[index];
                  return Column(
                    children: [
                      ListTile(
                        contentPadding: const EdgeInsets.symmetric(
                            vertical: 8, horizontal: 8),
                        subtitle: Text(
                          item.productModel.title,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        trailing: const Icon(
                          Icons.favorite,
                          color: Colors.redAccent,
                        ),
                        onTap: () {
                          // TODO: Add navigation or action
                        },
                      ),
                      const Divider(height: 1),
                    ],
                  );
                } else {
                  return const Padding(
                    padding: EdgeInsets.symmetric(vertical: 20),
                    child: Center(child: CircularProgressIndicator()),
                  );
                }
              },
            );
          } else if (state is WishListError) {
            return Center(
              child: Text(
                'Error: ${state.message}',
                style: const TextStyle(color: Colors.red, fontSize: 16),
              ),
            );
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }
}
