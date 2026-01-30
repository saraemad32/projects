import 'package:flutter_bloc/flutter_bloc.dart';
import 'cart_state.dart';
import '../data/models/product_cart_model.dart';
import '../data/repo/cart_repo.dart';

class CartCubit extends Cubit<CartState> {
  CartCubit() : super(CartInitialState());
  static CartCubit get(context) => BlocProvider.of(context);

  List<ProductCartModel> cart = [];
  double total = 0;

  void addProductToCart(ProductCartModel newProduct) {

    cart.add(newProduct);
    _calculateTotal();
    emit(CartAddProductState());
  }

  void removeProductFromCart(int index) {
    cart.removeAt(index);
    _calculateTotal();
    emit(CartRemoveProductState());
  }

  void addProductQuantity(int index) {
    cart[index].quantity++;
    _calculateTotal();
    emit(CartAddQuantityState());
  }

  void removeProductQuantity(int index) {
    if (cart[index].quantity > 1) {
      cart[index].quantity--;
      _calculateTotal();
      emit(CartRemoveQuantityState());
    }
  }

  void clearCart() {
    cart = [];
    total = 0;
    emit(CartClearState());
  }

  void _calculateTotal() {
    total = cart.fold(0, (sum, item) => sum + (item.productModel.price! * item.quantity));
  }

  void placeOrder() async {
    if (cart.isNotEmpty) return;

    emit(CartLoadingState());
    final repo = CartRepo();
    final result = await repo.placeOrder(cart: cart);

    result.fold(
          (error) => emit(CartErrorState(error: error)),
          (_) {
        emit(CartSuccessState());
        clearCart();
      },
    );
  }
}
