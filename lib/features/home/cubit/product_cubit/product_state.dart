import 'package:nti_ecommerce/features/home/data/model/product_model.dart';

abstract class ProductState{}
class ProductInitialState extends ProductState {}
class ProductLoadingState extends ProductState{}
class ProductDetailsQuantityChanged extends ProductState{
  final int quantity;
  ProductDetailsQuantityChanged({required this.quantity});
}
class ProductSuccessState extends ProductState{
  final List<Products> products;
  ProductSuccessState({required this.products});
}
class ProductErrorState extends ProductState{
  final String error;
  ProductErrorState({required this.error});

}
class ProductQtyChanged extends ProductState{}