import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nti_ecommerce/features/auth/cubit/login_cubit/login_state.dart';
import 'package:nti_ecommerce/features/auth/data/model/user_model.dart';
import 'package:nti_ecommerce/features/auth/data/repo/auth_repo.dart';

class LoginCubit extends Cubit<LoginState>{
  LoginCubit() : super(LoginInitialState());
  static LoginCubit get(context)=>BlocProvider.of(context);
  var email = TextEditingController();
  var password = TextEditingController();
  var formKey = GlobalKey<FormState>();

  void onLoginPressed()async
  {
    if(formKey.currentState?.validate() == true){
      emit(LoginLoadingState());
      AuthRepo repo = AuthRepo();
      var result= await repo.login(
          email: email.text,
          password: password.text
      );
      result.fold((String error)=> emit(LoginErrorState(error)),
              (UserModel user)=> emit(LoginSuccessState(user))
      );

    }

  }
  bool passwordSecure = true;
  void changePasswordSecure(){
    passwordSecure = !passwordSecure;
    emit(LoginPasswordChangedVisibilityState());
  }
}