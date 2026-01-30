import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nti_ecommerce/features/profile/cubit/update_profile_cubit/update_profile_state.dart';
import 'package:nti_ecommerce/features/profile/data/repo/profile_repo.dart';

class UpdateProfileCubit extends Cubit<UpdateProfileState> {
  UpdateProfileCubit() : super(UpdateProfileInitialState());

  static UpdateProfileCubit get(context) => BlocProvider.of(context);

  final formKey = GlobalKey<FormState>();
  final name = TextEditingController();
  final phone = TextEditingController();

  void updateProfile() async {
    if (!formKey.currentState!.validate()) return;

    emit(UpdateProfileLoadingState());

    final repo = ProfileRepo();
    final result = await repo.updateUserData(name: name.text, phone: phone.text);
    result.fold(
          (error) => emit(UpdateProfileErrorState(error: error)),
          (response) {
        print("Server response: ${response.message}");
        emit(UpdateProfileSuccessState(response: response));
      },
    );

  }
}
