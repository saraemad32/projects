import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nti_ecommerce/core/helper/app_popup.dart';
import 'package:nti_ecommerce/core/helper/app_validator.dart';
import 'package:nti_ecommerce/core/utils/app_colors.dart';
import 'package:nti_ecommerce/core/widgets/custom_filled_button.dart';
import 'package:nti_ecommerce/core/widgets/custom_textform_field.dart';
import 'package:nti_ecommerce/features/auth/cubit/register_cubit/register_cubit.dart';
import 'package:nti_ecommerce/features/auth/cubit/register_cubit/register_state.dart';
import 'package:nti_ecommerce/features/auth/views/login_view.dart';

class RegisterView extends StatelessWidget {
  const RegisterView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => RegisterCubit(),
      child: Scaffold(
        appBar: AppBar(),
        body: Padding(
          padding: const EdgeInsets.all(32.0),
          child: BlocConsumer<RegisterCubit, RegisterState>(
            listener: (context, state) {
              if(state is RegisterErrorState){
                SnackBarPopUp().show(
                    context: context,
                    message: state.error,
                    state: PopUpState.error
                );
              }
              else if(state is RegisterSuccessState){
                SnackBarPopUp().show(
                    context: context,
                    message: 'Login successfully',
                    state: PopUpState.success
                );

                Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => LoginView(),), (route) => false);
              }
            },
            builder: (context, state) {
              var cubit = RegisterCubit.get(context);
              return Form(
                key: cubit.formKey,
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Create an\naccount",
                        style: TextStyle(
                          fontSize: 40,
                          fontWeight: FontWeight.w700,
                          color: AppColor.black,
                        ),
                      ),
                      SizedBox(height: 45),
                      CustomFormField(
                        controller: cubit.username,
                        prefix: Icon(Icons.person, color: Colors.grey[700]),
                        hintText: Text(
                          "Full Name",
                          style: TextStyle(color: Colors.grey[700]),
                        ),
                        validator: AppValidation.validateRequired,
                      ),
                      SizedBox(height: 10),
                      CustomFormField(
                        controller: cubit.phone,
                        prefix: Icon(Icons.phone, color: Colors.grey[700]),
                        hintText: Text(
                          "Phone",
                          style: TextStyle(color: Colors.grey[700]),
                        ),
                        validator: AppValidation.validateRequired,
                      ),
                      SizedBox(height: 10),
                      CustomFormField(
                        controller: cubit.email,
                        prefix: Icon(Icons.email, color: Colors.grey[700]),
                        hintText: Text(
                          "Email",
                          style: TextStyle(color: Colors.grey[700]),
                        ),
                        validator: AppValidation.validateEmail,
                      ),
                      SizedBox(height: 10),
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
                      SizedBox(height: 10),
                      CustomFormField(
                        controller: cubit.confirmPassword,
                        obscureText: cubit.confirmPasswordSecure,
                        prefix: Icon(Icons.lock, color: Colors.grey[700]),
                        suffix: IconButton(
                            onPressed: () {
                              cubit.changeConfirmPasswordSecure();
                            },
                            icon: cubit.confirmPasswordSecure?Icon(Icons.visibility_off,color: Colors.grey[700]):Icon(Icons.visibility,color: Colors.grey)
                        ),
                        hintText: Text(
                          "Confirm Password",
                          style: TextStyle(color: Colors.grey[700]),
                        ),
                        validator:
                        (value) => AppValidation.validateConfirmPassword(value,cubit.password.text),

                      ),
                      SizedBox(height: 30,),
                      state is RegisterLoadingState?Center(child: CircularProgressIndicator()):
                      CustomFilledButton(
                        text: "Create Account",
                        onPressed: () {
                          cubit.onRegisterPressed();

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

