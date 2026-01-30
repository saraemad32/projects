import 'package:nti_ecommerce/features/profile/data/model/user_model.dart';

abstract class ProfileState{}
class ProfileInitialState extends ProfileState {}
class ProfileLoadingState extends ProfileState{}
class ProfileSuccessState extends ProfileState{
  final User user;
  ProfileSuccessState({required this.user});
}
class ProfileErrorState extends ProfileState{
  final String error;
  ProfileErrorState({required this.error});

}