import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nti_ecommerce/core/utils/app_colors.dart';
import 'package:nti_ecommerce/core/widgets/custom_filled_button.dart';
import 'package:nti_ecommerce/core/widgets/custom_qty_button.dart';
import 'package:nti_ecommerce/core/widgets/custom_summary_row.dart';
import 'package:nti_ecommerce/features/cart/cubit/cart_cubit.dart';
import 'package:nti_ecommerce/features/cart/cubit/cart_state.dart';
import 'package:nti_ecommerce/features/cart/views/checkout_view.dart';

class CartView extends StatelessWidget {
  const CartView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Cart"),
        centerTitle: true,
        leading: BackButton(),
        actions: [
          IconButton(
            onPressed: CartCubit.get(context).clearCart,
            icon: Icon(Icons.delete),
          ),
        ],
      ),
      body: BlocConsumer<CartCubit, CartState>(
        listener: (context, state) {
          if (state is CartErrorState) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.error)));
          } else if (state is CartSuccessState) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text("Order placed successfully")),
            );
          }
        },
        builder: (context, state) {
          final cubit = CartCubit.get(context);

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "    Shopping List",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.all(16),
                  itemCount: cubit.cart.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 20),
                  itemBuilder: (_, index) {
                    final item = cubit.cart[index];
                    final product = item.productModel;
                    return Card(
                      elevation: 4,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      color: Colors.white,
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Row(
                          children: [
                            Container(
                              width: 90,
                              height: 110,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                image: DecorationImage(
                                  image: NetworkImage(product.image_path ?? ''),
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            const SizedBox(width: 20),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Expanded(
                                        child: Text(
                                          product.name ?? '',
                                          style: const TextStyle(
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                      Spacer(),
                                      CustomQtyButton(
                                        icon: Icons.close,
                                        color: AppColor.black,
                                        onTap: () =>
                                            cubit.removeProductFromCart(index),
                                      ),
                                    ],
                                  ),
                                  Row(
                                    children: [
                                      Text(
                                        product.rating?.toString() ?? '',
                                        style: const TextStyle(fontSize: 13),
                                      ),
                                      const Icon(
                                        Icons.star,
                                        size: 14,
                                        color: Colors.amber,
                                      ),
                                    ],
                                  ),
                                  Text(
                                    "\$${product.price}",
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Row(
                                    children: [
                                      CustomQtyButton(
                                        icon: Icons.remove,
                                        color: AppColor.secondary,
                                        onTap: () =>
                                            cubit.removeProductQuantity(index),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 12,
                                        ),
                                        child: Text(item.quantity.toString()),
                                      ),
                                      CustomQtyButton(
                                        icon: Icons.add,
                                        color: AppColor.primary,
                                        onTap: () =>
                                            cubit.addProductQuantity(index),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  boxShadow: [BoxShadow(blurRadius: 10, color: Colors.black12)],
                ),
                child: Column(
                  children: [
                    CustomSummaryRow(title: "Subtotal", value: cubit.total, isTotal: false),
                    CustomSummaryRow(title: "Tax and Fees", value: 3, isTotal: false),
                    CustomSummaryRow(title: "Delivery Fee", value: 2, isTotal: false),
                    const Divider(),
                    CustomSummaryRow(title: "Order Total", value: cubit.total + 5, isTotal: true),

                    const SizedBox(height: 16),
                    state is CartLoadingState
                        ? const CircularProgressIndicator()
                        : CustomFilledButton(
                            text: "Checkout",
                            onPressed: () {
                              cubit.placeOrder();
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => const CheckoutView(),
                                ),
                              );
                            },
                          ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }

}
