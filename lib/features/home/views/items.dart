import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nti_ecommerce/core/utils/app_colors.dart';
import 'package:nti_ecommerce/features/cart/views/cart_view.dart';
import 'package:nti_ecommerce/features/home/cubit/category_cubit/category_cubit.dart';
import 'package:nti_ecommerce/features/home/cubit/category_cubit/category_state.dart';
import 'package:nti_ecommerce/features/home/cubit/product_cubit/product_cubit.dart';
import 'package:nti_ecommerce/features/home/cubit/product_cubit/product_state.dart';
import 'package:nti_ecommerce/features/home/views/widgets/custom_category.dart';
import 'package:nti_ecommerce/features/home/views/widgets/most_popular_item.dart';
import 'package:nti_ecommerce/features/profile/view/profile.dart';
import 'home_view.dart';

class ItemsView extends StatefulWidget {
  const ItemsView({super.key});

  @override
  State<ItemsView> createState() => _ItemsViewState();
}

class _ItemsViewState extends State<ItemsView> {
  int _currentIndex = 1;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => CategoryCubit()..getCategories()),
        BlocProvider(create: (context) => ProductCubit()..getProducts()),
      ],
      child: Scaffold(
        appBar: AppBar(
          title: Image.asset("assets/logo.png", width: 111, height: 32),
          centerTitle: true,
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            Navigator.push(context, MaterialPageRoute(builder: (context) => CartView(),));

          },
          backgroundColor: AppColor.primary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(50),
          ),
          child: const Icon(Icons.shopping_bag, color: AppColor.white),
        ),
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: _currentIndex,
          selectedItemColor: AppColor.primary,
          unselectedItemColor: Colors.grey,
          selectedFontSize: 10,
          unselectedFontSize: 10,
          onTap: (index) {
            setState(() {
              _currentIndex = index;
            });
            if (index == 0) {
              Navigator.pushReplacement(
                  context, MaterialPageRoute(builder: (_) => HomeView()));
            } else if (index == 2) {
              Navigator.pushReplacement(
                  context, MaterialPageRoute(builder: (_) => ProfileView()));
            }
          },
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.shopping_cart_outlined),
              label: 'Items',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_2_outlined),
              label: 'Profile',
            ),
          ],
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(10.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "All Featured",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                SizedBox(
                  height: 100,
                  child: BlocBuilder<CategoryCubit, CategoryState>(
                    builder: (context, state) {
                      if (state is CategoryLoadingState) {
                        return const Center(child: CircularProgressIndicator());
                      } else if (state is CategoryErrorState) {
                        return Center(child: Text(state.error));
                      } else if (state is CategorySuccessState) {
                        return ListView.separated(
                          scrollDirection: Axis.horizontal,
                          itemCount: state.categories.length,
                          itemBuilder: (context, index) {
                            final item = state.categories[index];
                            return CustomCategory(
                              image: item.imagePath ?? "assets/category.png",
                              text: item.title ?? "No title",
                            );
                          },
                          separatorBuilder: (context, index) =>
                          const SizedBox(width: 15),
                        );
                      }
                      return const SizedBox();
                    },
                  ),
                ),
                const SizedBox(height: 30),
                const Text(
                  "Products",
                  style: TextStyle(fontWeight: FontWeight.w600, fontSize: 25),
                ),
                const SizedBox(height: 20),
                BlocBuilder<ProductCubit, ProductState>(
                  builder: (context, state) {
                    if (state is ProductLoadingState) {
                      return const Center(child: CircularProgressIndicator());
                    } else if (state is ProductErrorState) {
                      return Center(child: Text(state.error));
                    } else if (state is ProductSuccessState) {
                      return GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: state.products.length,
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 10,
                          mainAxisSpacing: 10,
                          childAspectRatio: 0.7,
                        ),
                        itemBuilder: (context, index) {
                          final item = state.products[index];
                          return MostPopularItem(
                            name: item.name ?? "No name",
                            description: item.description ?? "Unknown",
                            image_path: item.image_path ??
                                "https://via.placeholder.com/240x180.png",
                            price: item.price ?? 0,
                            rating: item.rating ?? 0,
                            isFavorite: item.isFavorite ?? false,
                          );
                        },
                      );
                    }
                    return const SizedBox();
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
