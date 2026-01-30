
import 'package:nti_ecommerce/features/home/data/model/product_model.dart';

class ProductCartModel {
  final Products productModel;
  int quantity;

  ProductCartModel({
    required this.productModel,
    this.quantity = 1,
  });
}
