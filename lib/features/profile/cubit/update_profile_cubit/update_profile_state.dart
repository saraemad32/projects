import 'package:nti_ecommerce/features/profile/data/model/update_profile_model.dart';

abstract class UpdateProfileState {}

class UpdateProfileInitialState extends UpdateProfileState {}

class UpdateProfileLoadingState extends UpdateProfileState {}

class UpdateProfileSuccessState extends UpdateProfileState {
  final UpdateProfileResponse response;
  UpdateProfileSuccessState({required this.response});
}

class UpdateProfileErrorState extends UpdateProfileState {
  final String error;
  UpdateProfileErrorState({required this.error});
}
