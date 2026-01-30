import 'package:nti_ecommerce/features/home/data/model/product_model.dart';

class GetSliderResponse {
  List<Products>? sliders;
  bool? status;

  GetSliderResponse({this.sliders, this.status});

  GetSliderResponse.fromJson(Map<String, dynamic> json) {
    if (json['sliders'] != null) {
      sliders = <Products>[];
      json['sliders'].forEach((v) {
        sliders!.add(new Products.fromJson(v));
      });
    }
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.sliders != null) {
      data['sliders'] = this.sliders!.map((v) => v.toJson()).toList();
    }
    data['status'] = this.status;
    return data;
  }
}
