import 'package:nti_ecommerce/features/profile/data/model/user_model.dart';

class GetUserData {
  bool? status;
  User? user;

  GetUserData({this.status, this.user});

  GetUserData.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    user = json['user'] != null ? new User.fromJson(json['user']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    if (this.user != null) {
      data['user'] = this.user!.toJson();
    }
    return data;
  }
}


