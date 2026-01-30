import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nti_ecommerce/core/helper/app_popup.dart';
import 'package:nti_ecommerce/core/helper/app_validator.dart';
import 'package:nti_ecommerce/core/utils/app_colors.dart';
import 'package:nti_ecommerce/core/widgets/custom_filled_button.dart';
import 'package:nti_ecommerce/core/widgets/custom_textform_field.dart';
import 'package:nti_ecommerce/features/auth/cubit/login_cubit/login_cubit.dart';
import 'package:nti_ecommerce/features/auth/cubit/login_cubit/login_state.dart';
import 'package:nti_ecommerce/features/home/views/home_view.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => LoginCubit(),
      child: Scaffold(
        appBar: AppBar(),
        body: Padding(
          padding: const EdgeInsets.all(32.0),
          child: BlocConsumer<LoginCubit, LoginState>(
            listener: (context, state) {
              if(state is LoginErrorState){
                SnackBarPopUp().show(
                    context: context,
                    message: state.error,
                    state: PopUpState.error
                );
              }
              else if(state is LoginSuccessState){
                SnackBarPopUp().show(
                    context: context,
                    message: 'Login successfully\nWelcome ${state.user.name}',
                    state: PopUpState.success
                );

                Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => HomeView(),));
              }
            },
            builder: (context, state) {
              var cubit = LoginCubit.get(context);
              return Form(
                key: cubit.formKey,
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Welcome\nBack!",
                        style: TextStyle(
                          fontSize: 40,
                          fontWeight: FontWeight.w700,
                          color: AppColor.black,
                        ),
                      ),
                      SizedBox(height: 45),
                      CustomFormField(
                        controller: cubit.email,
                        prefix: Icon(Icons.email, color: Colors.grey[700]),
                        hintText: Text(
                          "Email",
                          style: TextStyle(color: Colors.grey[700]),
                        ),
                        validator: AppValidation.validateEmail,
                      ),
                      SizedBox(height: 30),
                      CustomFormField(
                        controller: cubit.password,
                        obscureText: cubit.passwordSecure,
                        prefix: Icon(Icons.lock, color: Colors.grey[700]),
                        suffix: IconButton(
                          onPressed: () {
                            cubit.changePasswordSecure();
                          },
                          icon: cubit.passwordSecure?Icon(Icons.visibility_off,color: Colors.grey[700]):Icon(Icons.visibility,color: Colors.grey)
                        ),
                        hintText: Text(
                          "Password",
                          style: TextStyle(color: Colors.grey[700]),
                        ),
                        validator:AppValidation.validatePassword,

                      ),
                      SizedBox(height: 60,),
                      state is LoginLoadingState?Center(child: CircularProgressIndicator()):
                      CustomFilledButton(
                        text: "Login",
                        onPressed: () {
                          cubit.onLoginPressed();
                        },
                      )
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
