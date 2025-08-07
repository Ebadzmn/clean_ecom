import 'package:clean_e_commarce/presentation/blocs/category/category_bloc.dart';
import 'package:clean_e_commarce/presentation/blocs/category/category_event.dart';
import 'package:clean_e_commarce/presentation/blocs/category/category_state.dart';
import 'package:clean_e_commarce/presentation/blocs/product/product_bloc.dart';
import 'package:clean_e_commarce/presentation/blocs/product/product_event.dart';
import 'package:clean_e_commarce/presentation/views/injection_container.dart';
import 'package:clean_e_commarce/presentation/views/main/product/product_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
// Import the service locator

class CategoryScreen extends StatefulWidget {
  const CategoryScreen({super.key});

  @override
  State<CategoryScreen> createState() => _CategoryScreenState();
}

class _CategoryScreenState extends State<CategoryScreen> {
  final ScrollController _scrollController = ScrollController();
  final int _pageSize = 20;

  @override
  void initState() {
    super.initState();

    context.read<CategoryBloc>().add(FetchCategoryPageEvent(1, _pageSize));

    _scrollController.addListener(() {
      final bloc = context.read<CategoryBloc>();
      final state = bloc.state;

      if (_scrollController.position.pixels >=
              _scrollController.position.maxScrollExtent - 200 &&
          state is CategoryPageLoaded &&
          !bloc.isFetching &&
          !state.hasReachedMax) {
        bloc.add(FetchCategoryPageEvent(bloc.page, _pageSize));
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
      appBar: AppBar(title: const Text("Categories")),
      body: Column(
        children: [
          SizedBox(
            height: 50,
            child: BlocBuilder<CategoryBloc, CategoryState>(
              builder: (context, state) {
                if (state is CategoryInitial || state is CategoryPageLoading) {
                  return const Center(child: CircularProgressIndicator());
                } else if (state is CategoryPageError) {
                  return Center(child: Text("Error: ${state.message}"));
                } else if (state is CategoryPageLoaded) {
                  final categories = state.categories;

                  return ListView.builder(
                    scrollDirection: Axis.horizontal,
                    controller: _scrollController,
                    itemCount: state.hasReachedMax
                        ? categories.length
                        : categories.length + 1, // +1 for loading indicator
                    itemBuilder: (context, index) {
                      if (index < categories.length) {
                        final category = categories[index];
                        return GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => BlocProvider(
                                    create: (_) => sl<ProductBloc>()
                                      ..add(FetchProductPageEvent(
                                        page: 1,
                                        count: 10,
                                        categoryId: category
                                            .id, // ✅ এখানে ঠিকভাবে পাঠাচ্ছি
                                      )),
                                    child: ProductView(
                                        categoryId: category.id), // ✅ এখানেও
                                  ),
                                ),
                              );
                            },
                            child: Container(
                              decoration:
                                  const BoxDecoration(color: Colors.amber),
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Column(
                                  children: [Text(category.title)],
                                ),
                              ),
                            ));
                      } else {
                        return const Padding(
                          padding: EdgeInsets.symmetric(vertical: 16),
                          child: Center(child: CircularProgressIndicator()),
                        );
                      }
                    },
                  );
                }

                return const SizedBox.shrink();
              },
            ),
          ),
        ],
      ),
    );
  }
}
