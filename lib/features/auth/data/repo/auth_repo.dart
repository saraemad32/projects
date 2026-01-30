import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:nti_ecommerce/features/auth/data/model/login_response_model.dart';
import 'package:nti_ecommerce/features/auth/data/model/register_response_model.dart';
import 'package:nti_ecommerce/features/auth/data/model/user_model.dart';
import 'package:shared_preferences/shared_preferences.dart';


class AuthRepo {
  Dio dio = Dio(
      BaseOptions(
        connectTimeout: Duration(seconds: 5),
        receiveTimeout: Duration(seconds: 5),
        sendTimeout: Duration(seconds: 5),
      )
  );
  Future<Either<String, UserModel>> login ({
    required String email,
    required String password
  })async
  {
    try{
      var response = await dio.post(
          'https://nti-ecommerce-api-production-21f8.up.railway.app/api/login',
          data: FormData.fromMap({
            'email': email,
            'password': password
          })
      );
      var loginModel = LoginResponseModel.fromJson(response.data as Map<String,dynamic>);
      final SharedPreferences prefs = await SharedPreferences.getInstance();

      if (loginModel.accessToken != null && loginModel.accessToken!.isNotEmpty) {
        await prefs.setString('access_token', loginModel.accessToken!);
      }

      if (loginModel.refreshToken != null && loginModel.refreshToken!.isNotEmpty) {
        await prefs.setString('refresh_token', loginModel.refreshToken!);
      }


      if(loginModel.status == true && loginModel.user != null){
        return right(loginModel.user!);
      }
      else
      {
        throw Exception;
      }

    }
    on DioException catch (e){
      if(e.response?.data != null)
      {
        return left(e.response!.data['message']??'');
      }
      else{
        return left('something went wrong');
      }
    }
    catch(e){
      return left('something went wrong');
    }

  }
  Future<Either<String, String>> register({
    required String name,
    required String email,
    required String phone,
    required String password,

  })async{
    try{

      var response =  await dio.post(
          'https://nti-ecommerce-api-production-21f8.up.railway.app/api/register',
          data: FormData.fromMap({
            'name': name,
            'password': password,
            'email': email,
            'phone': phone
          })
      );

      var basicResponseModel = RegisterResponseModel.fromJson(response.data as Map<String,dynamic>);
      if(basicResponseModel.status == true){
        return right(basicResponseModel.message??'');
      }
      else{
        return left(basicResponseModel.message??'');
      }

    }
    on DioException catch (e){
      if(e.response?.data != null)
      {
        return left(e.response!.data['message']??'');
      }
      else{
        return left('something went wrong');
      }
    }
    catch(e){
      return left('something went wrong');
    }
  }

}