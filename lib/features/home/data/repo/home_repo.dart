import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:nti_ecommerce/features/home/data/model/get_category_model.dart';
import 'package:nti_ecommerce/features/home/data/model/get_product_model.dart';
import 'package:nti_ecommerce/features/home/data/model/get_slider.dart';
import 'package:nti_ecommerce/features/home/data/model/product_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HomeRepo {
  Dio dio = Dio();

  HomeRepo() {
    dio.interceptors.add(
      LogInterceptor(
        requestBody: true,
        responseBody: true,
        requestHeader: true,
        responseHeader: true,
      ),
    );
  }

  Future<Either<String, List<Categories>>> getCategoriesRepo() async {
    try {
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      String? accessToken = prefs.getString('access_token');

      if (accessToken == null) {
        return left("Access token is null. Please login.");
      }

      var response = await dio.get(
        "https://nti-ecommerce-api-production-21f8.up.railway.app/api/categories",
        options: Options(headers: {'Authorization': 'Bearer $accessToken'}),
      );

      if (response.data is Map<String, dynamic>) {
        var getcategoryModel = GetCategoryModel.fromJson(response.data);

        if (getcategoryModel.status == true &&
            getcategoryModel.categories != null) {
          return right(getcategoryModel.categories!);
        } else {
          return left("No categories found or status false");
        }
      } else {
        return left("Unexpected response format: ${response.data.runtimeType}");
      }
    } on DioException catch (e) {
      if (e.response?.data != null) {
        return left(e.response!.data['message'] ?? 'Dio error without message');
      } else {
        return left('Dio error without response data');
      }
    } catch (e) {
      return left("Unexpected error: $e");
    }
  }

  Future<Either<String, GetSliderResponse>> getSlider() async {
    try {
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      String? accessToken = prefs.getString('access_token');
      var response = await dio.get(
        "https://nti-ecommerce-api-production-21f8.up.railway.app/api/sliders",
        options: Options(headers: {'Authorization': 'Bearer $accessToken'}),
      );
      var getSliderResponse = GetSliderResponse.fromJson(
        response.data as Map<String, dynamic>,
      );
      if (getSliderResponse.status == true &&
          getSliderResponse.sliders != null) {
        return right(getSliderResponse);
      } else {
        return left("No sliders found or status false");
      }
    } on DioException catch (e) {
      if (e.response?.data != null) {
        return left(e.response!.data['message'] ?? 'Dio error without message');
      } else {
        return left('Dio error without response data');
      }
    } catch (e) {
      return left("Unexpected error: $e");
    }
  }

  Future<Either<String, List<Products>>> getProducts() async {
    try {
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      String? accessToken = prefs.getString('access_token');

      if (accessToken == null) {
        return left("Access token is null. Please login.");
      }
      var response = await dio.get(
        'https://nti-ecommerce-api-production-21f8.up.railway.app/api/products',
        options: Options(headers: {'Authorization': 'Bearer $accessToken'}),
      );
      var getProductsModel = GetProductModel.fromJson(
        response.data as Map<String, dynamic>,
      );

      if (getProductsModel.status == true &&
          getProductsModel.products != null) {
        return right(getProductsModel.products ?? []);
      } else {
        return left("No products found or status false");
      }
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
}

/*
Future<Either<String, List<ProductsModel>>> getProducts() async {
    try {
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      String? accessToken = prefs.getString('access_token');
      var response = await dio.get(
        'https://nti-ecommerce-api-production-d543.up.railway.app/api/products',
        options: Options(headers: {'Authorization': 'Bearer $accessToken'}),
      );
      var getProductsModel = GetProductResponseModel.fromJson(
        response.data as Map<String, dynamic>,
      );
      print(' products :  ${getProductsModel.products}');
      return right(getProductsModel.products ?? []);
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

  Future<Either<String, GetUserData>> getUserData() async {
    try {
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      String? accessToken = prefs.getString('access_token');

      var response = await dio.get(
        'https://nti-ecommerce-api-production-d543.up.railway.app/api/get_user_data',
        options: Options(headers: {'Authorization': 'Bearer $accessToken'}),
      );
      GetUserData user = GetUserData.fromJson(
        (response.data as Map<String, dynamic>)['user'] as Map<String, dynamic>,
      );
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
 */
