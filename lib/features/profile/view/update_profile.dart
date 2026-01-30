import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nti_ecommerce/core/helper/app_validator.dart';
import 'package:nti_ecommerce/core/widgets/custom_filled_button.dart';
import 'package:nti_ecommerce/core/widgets/custom_textform_field.dart';
import 'package:nti_ecommerce/features/profile/cubit/update_profile_cubit/update_profile_cubit.dart';
import 'package:nti_ecommerce/features/profile/cubit/update_profile_cubit/update_profile_state.dart';

class UpdateProfile extends StatelessWidget {
  const UpdateProfile({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => UpdateProfileCubit(),
      child: Scaffold(
        appBar: AppBar(title: Text("Update Profile")),
        body: BlocBuilder<UpdateProfileCubit, UpdateProfileState>(
          builder: (context, state) {
            var cubit = UpdateProfileCubit.get(context);

            if (state is UpdateProfileLoadingState) {
              return const Center(child: CircularProgressIndicator());
            }

            return SingleChildScrollView(
              padding: const EdgeInsets.all(15),
              child: Form(
                key: cubit.formKey,
                child: Column(
                  children: [
                    const Text(
                      "Profile",
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                    ),
                    const SizedBox(height: 20),
                    const CircleAvatar(
                      radius: 50,
                      child: Image(
                        image: AssetImage("assets/profile.png"),
                      ),
                    ),
                    const SizedBox(height: 50),
                    CustomFormField(
                      controller: cubit.name,
                      prefix: const Icon(Icons.person, color: Colors.grey),
                      hintText: const Text("Full Name", style: TextStyle(color: Colors.grey)),
                      validator: AppValidation.validateRequired,
                    ),
                    const SizedBox(height: 20),
                    CustomFormField(
                      controller: cubit.phone,
                      prefix: const Icon(Icons.phone, color: Colors.grey),
                      hintText: const Text("Phone", style: TextStyle(color: Colors.grey)),
                      validator: AppValidation.validateRequired,
                    ),
                    const SizedBox(height: 30),
                    CustomFilledButton(
                      text: "Update",
                      onPressed: () => cubit.updateProfile(),
                    ),
                    const SizedBox(height: 16),
                    if (state is UpdateProfileSuccessState)
                      Text(
                        state.response.message ?? 'Profile updated successfully',
                        style: const TextStyle(color: Colors.green),
                      ),
                    if (state is UpdateProfileErrorState)
                      Text(
                        state.error,
                        style: const TextStyle(color: Colors.red),
                      ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
