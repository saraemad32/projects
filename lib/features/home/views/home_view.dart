import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nti_ecommerce/core/utils/app_colors.dart';
import 'package:nti_ecommerce/features/cart/views/cart_view.dart';
import 'package:nti_ecommerce/features/home/cubit/category_cubit/category_cubit.dart';
import 'package:nti_ecommerce/features/home/cubit/category_cubit/category_state.dart';
import 'package:nti_ecommerce/features/home/cubit/product_cubit/product_cubit.dart';
import 'package:nti_ecommerce/features/home/cubit/slider_cubit/slider_cubit.dart';
import 'package:nti_ecommerce/features/home/cubit/slider_cubit/slider_state.dart';
import 'package:nti_ecommerce/features/home/views/widgets/custom_carsousal_slider.dart';
import 'package:nti_ecommerce/features/home/views/widgets/custom_category.dart';
import 'package:nti_ecommerce/features/home/views/widgets/most_popular_item.dart';
import 'package:nti_ecommerce/features/home/views/widgets/slider_item_builder.dart';
import 'package:nti_ecommerce/features/profile/view/profile.dart';

import 'items.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  int _currentIndex = 0;
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => CategoryCubit()..getCategories()),
        BlocProvider(create: (context) => SliderCubit()..fetchSlider()),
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
            if (index == 2) {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => ProfileView()),
              );
            } else if (index == 1) {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => ItemsView()),
              );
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
            padding: EdgeInsets.all(10.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CupertinoSearchTextField(
                  backgroundColor: Colors.white,
                  placeholder: "Search any Product..",
                  style: TextStyle(fontSize: 15),
                  onChanged: (value) {},
                ),
                const SizedBox(height: 10),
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
                      } else if (state is CategorySuccessState ||
                          state is GetCategoriesIndexChangedState) {
                        return ListView.separated(
                          scrollDirection: Axis.horizontal,
                          itemCount: CategoryCubit.get(
                            context,
                          ).newCategories.length,
                          itemBuilder: (context, index) {
                            return CustomCategory(
                              onTap: () => CategoryCubit.get(
                                context,
                              ).selectCategory(index),
                              image:
                                  CategoryCubit.get(
                                    context,
                                  ).newCategories[index].imagePath ??
                                  "assets/category.png",
                              text:
                                  CategoryCubit.get(
                                    context,
                                  ).newCategories[index].title ??
                                  "No title",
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
                const SizedBox(height: 10),
                BlocBuilder<SliderCubit, SliderState>(
                  builder: (context, state) {
                    final cubit = context.read<SliderCubit>();
                    final sliders = cubit.sliderResponse?.sliders ?? [];
                    if (state is HomeSliderLoadingState) {
                      return const Center(child: CircularProgressIndicator());
                    }
                    if (state is HomeSliderErrorState) {
                      return Center(child: Text(state.error));
                    }
                    if (sliders.isEmpty) return const SizedBox();
                    return Column(
                      children: [
                        CustomCarousalSlider(
                          items: List.generate(
                            sliders.length,
                            (index) => SliderItemBuilder(
                              title: "50-40% OFF",
                              description:
                                  "Now in (product_cubit)\nAll colours",
                              imageUrl:
                                  sliders[index].image_path ??
                                  "https://via.placeholder.com/600x300.png",
                            ),
                          ),
                          onPageChanged: (index) => cubit.onIndexChanged(index),
                        ),
                        const SizedBox(height: 8),
                        DotsIndicator(
                          dotsCount: sliders.length,
                          position: cubit.currentIndex.toDouble(),
                          decorator: const DotsDecorator(
                            activeColor: Color(0xfffc9eac),
                            color: Color(0xfffc9eac),
                            spacing: EdgeInsets.symmetric(horizontal: 3),
                            size: Size.square(7),
                            activeSize: Size(10, 10),
                          ),
                        ),
                      ],
                    );
                  },
                ),
                const SizedBox(height: 30),
                const Text(
                  "Recommended",
                  style: TextStyle(fontWeight: FontWeight.w600, fontSize: 25),
                ),
                const SizedBox(height: 20),
                BlocBuilder<CategoryCubit, CategoryState>(
                  builder: (context, state) {
                    if (state is CategoryLoadingState) {
                      return const Center(child: CircularProgressIndicator());
                    } else if (state is CategoryErrorState) {
                      return Center(child: Text(state.error));
                    } else if (state is CategorySuccessState ||
                        state is GetCategoriesIndexChangedState) {
                      return SizedBox(
                        height: 300,
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          separatorBuilder: (context, index) =>
                              const SizedBox(width: 10),
                          itemCount:
                              CategoryCubit.get(context)
                                  .newCategories[CategoryCubit.get(
                                    context,
                                  ).selectedCategoryIndex]
                                  .products
                                  ?.length ??
                              0,
                          itemBuilder: (context, index) {
                            return MostPopularItem(
                              name:
                                  CategoryCubit.get(context)
                                      .newCategories[CategoryCubit.get(
                                        context,
                                      ).selectedCategoryIndex]
                                      .products?[index]
                                      .name ??
                                  "No name",
                              description:
                                  CategoryCubit.get(context)
                                      .newCategories[CategoryCubit.get(
                                        context,
                                      ).selectedCategoryIndex]
                                      .products?[index]
                                      .description ??
                                  "Unknown",
                              image_path:
                                  CategoryCubit.get(context)
                                      .newCategories[CategoryCubit.get(
                                        context,
                                      ).selectedCategoryIndex]
                                      .products?[index]
                                      .image_path ??
                                  "https://via.placeholder.com/240x180.png",
                              price: CategoryCubit.get(context).newCategories[CategoryCubit.get(context).selectedCategoryIndex].products?[index].price ?? 0,
                              rating: CategoryCubit.get(context).newCategories[CategoryCubit.get(context).selectedCategoryIndex].products?[index].rating ?? 0,
                              isFavorite: CategoryCubit.get(context).newCategories[CategoryCubit.get(context).selectedCategoryIndex].products?[index].isFavorite ?? false,
                            );
                          },
                        ),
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
