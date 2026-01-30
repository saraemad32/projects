import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:nti_ecommerce/features/profile/data/model/update_profile_model.dart';
import 'package:nti_ecommerce/features/profile/data/model/user_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProfileRepo {
  Dio dio = Dio();

  ProfileRepo() {
    dio.interceptors.add(
      LogInterceptor(
        requestBody: true,
        responseBody: true,
        requestHeader: true,
        responseHeader: true,
      ),
    );
  }

  Future<Either<String, User>> getUserData() async {
    try {
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      String? accessToken = prefs.getString('access_token');

      if (accessToken == null) {
        return left("Access token is null. Please login.");
      }

      var response = await dio.get(
        'https://nti-ecommerce-api-production-21f8.up.railway.app/api/get_user_data',
        options: Options(headers: {'Authorization': 'Bearer $accessToken'}),
      );

      var userJson = (response.data as Map<String, dynamic>)['user'];
      if (userJson == null) return left("User data not found");

      User user = User.fromJson(userJson);

      return right(user);

    } on DioException catch (e) {
      if (e.response?.data != null) {
        return left(e.response!.data['message'] ?? '');
      } else {
        return left('something went wrong');
      }
    } catch (e) {
      return left('something went wrong');
    }
  }

  Future<Either<String, UpdateProfileResponse>> updateUserData({String? name, String? phone}) async {
    try {
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      String? accessToken = prefs.getString('access_token');
      if (accessToken == null) return Left("Access token is null. Please login.");

      Map<String, dynamic> data = {};
      if (name != null && name.isNotEmpty) data['name'] = name;
      if (phone != null && phone.isNotEmpty) data['phone'] = phone;

      if (data.isEmpty) return Left("Nothing to update. Please provide at least one field.");

      var response = await dio.put(
        'https://nti-ecommerce-api-production-21f8.up.railway.app/api/update_profile',
        data: FormData.fromMap({
          'name': name,
          'phone': phone
        }),
        options: Options(
          headers: {'Authorization': 'Bearer $accessToken'},
        ),
      );

      return Right(UpdateProfileResponse.fromJson(response.data));

    } on DioException catch (e) {
      if (e.response?.data != null) {
        return Left(e.response!.data['message'] ?? 'something went wrong');
      } else {
        return Left('something went wrong');
      }
    } catch (e) {
      return Left('something went wrong');
    }
  }


}
