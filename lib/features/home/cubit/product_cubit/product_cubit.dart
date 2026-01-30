import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nti_ecommerce/features/home/cubit/product_cubit/product_state.dart';
import 'package:nti_ecommerce/features/home/data/model/product_model.dart';
import 'package:nti_ecommerce/features/home/data/repo/home_repo.dart';

class ProductCubit extends Cubit<ProductState> {
  ProductCubit() : super(ProductInitialState());

  static ProductCubit get(context) => BlocProvider.of(context);
  int quantity = 1;

  void increaseQty() {
    quantity++;
    emit(ProductDetailsQuantityChanged(quantity: quantity));
  }

  void decreaseQty() {
    if (quantity > 1) {
      quantity--;
      emit(ProductDetailsQuantityChanged(quantity: quantity));
    }
  }

  void getProducts() async {
    emit(ProductLoadingState());
    HomeRepo repo = HomeRepo();
    var result = await repo.getProducts();
    result.fold((error) => emit(ProductErrorState(error: error)),
          (List<Products> products) => emit(ProductSuccessState(products: products)),
    );
  }
}
