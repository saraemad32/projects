import 'package:nti_ecommerce/features/home/data/model/product_model.dart';

class User {
  String? email;
  List<Products>? favoriteProducts;
  int? id;
  String? imagePath;
  String? name;
  String? phone;

  User(
      {this.email,
        this.favoriteProducts,
        this.id,
        this.imagePath,
        this.name,
        this.phone});

  User.fromJson(Map<String, dynamic> json) {
    email = json['email'];
    if (json['favorite_products'] != null) {
      favoriteProducts = <Products>[];
      json['favorite_products'].forEach((v) {
        favoriteProducts!.add(new Products.fromJson(v));
      });
    }
    id = json['id'];
    imagePath = json['image_path'];
    name = json['name'];
    phone = json['phone'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['email'] = this.email;
    if (this.favoriteProducts != null) {
      data['favorite_products'] =
          this.favoriteProducts!.map((v) => v.toJson()).toList();
    }
    data['id'] = this.id;
    data['image_path'] = this.imagePath;
    data['name'] = this.name;
    data['phone'] = this.phone;
    return data;
  }
}