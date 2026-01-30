import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nti_ecommerce/core/utils/app_colors.dart';
import 'package:nti_ecommerce/core/widgets/custom_filled_button.dart';
import 'package:nti_ecommerce/core/widgets/custom_qty_button.dart';
import 'package:nti_ecommerce/features/cart/cubit/cart_cubit.dart';
import 'package:nti_ecommerce/features/cart/data/models/product_cart_model.dart';
import 'package:nti_ecommerce/features/cart/views/cart_view.dart';
import 'package:nti_ecommerce/features/home/cubit/product_cubit/product_cubit.dart';
import 'package:nti_ecommerce/features/home/cubit/product_cubit/product_state.dart';
import 'package:nti_ecommerce/features/home/data/model/product_model.dart';

class Product extends StatelessWidget {
  final Map<String, dynamic> data;
  const Product({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    final cartCubit = CartCubit.get(context);

    return BlocProvider(
      create: (context) => ProductCubit(),
      child: Scaffold(
        appBar: AppBar(title: const Text("Product"), centerTitle: true),
        body: BlocBuilder<ProductCubit, ProductState>(
          builder: (BuildContext context, ProductState state) {
            return SingleChildScrollView(
              padding: const EdgeInsets.all(15),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(
                      height: 350,
                      width: 365,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(25),
                        image: DecorationImage(
                          image: NetworkImage(data['image_path']),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    data['name'],
                    style: const TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    data['description'],
                    style: const TextStyle(fontSize: 15),
                  ),
                  const SizedBox(height: 40),
                  Row(
                    children: [
                      Text(
                        "${data['price']}\$",
                        style: TextStyle(
                          fontSize: 25,
                          fontWeight: FontWeight.bold,
                          color: AppColor.primary,
                        ),
                      ),
                      const Spacer(),
                      CustomQtyButton(
                        icon: Icons.remove,
                        color: AppColor.secondary,
                        onTap: () {
                          ProductCubit.get(context).decreaseQty();
                        },
                      ),
                      const SizedBox(width: 15),
                      Text("${ProductCubit.get(context).quantity}", style: const TextStyle(fontSize: 20)),
                      const SizedBox(width: 15),
                      CustomQtyButton(
                        icon: Icons.add,
                        color: AppColor.primary,
                        onTap: () => ProductCubit.get(context).increaseQty(),
                      ),
                    ],
                  ),
                  const SizedBox(height: 40),
                  CustomFilledButton(
                    text: "Add to cart",
                    onPressed: () {
                      cartCubit.addProductToCart(
                        ProductCartModel(
                          productModel: Products.fromJson(data),
                          quantity: ProductCubit.get(context).quantity,
                        ),
                      );
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("Product added to cart")),
                      );
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => CartView(),),
                      );
                    },
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

}
