import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nti_ecommerce/features/profile/cubit/get_user_cubit/get_user_state.dart';
import 'package:nti_ecommerce/features/profile/data/model/user_model.dart';
import 'package:nti_ecommerce/features/profile/data/repo/profile_repo.dart';

class ProfileCubit extends Cubit<ProfileState> {
  ProfileCubit() : super(ProfileInitialState());

  static ProfileCubit get(context) => BlocProvider.of(context);

  void getProfile() async {
    emit(ProfileLoadingState());
    ProfileRepo repo = ProfileRepo();
    var result = await repo.getUserData();
    result.fold(
          (error) => emit(ProfileErrorState(error: error)),
          (User user) => emit(ProfileSuccessState(user: user)),
    );
  }
}
