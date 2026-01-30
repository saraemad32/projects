import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nti_ecommerce/features/home/data/model/get_slider.dart';
import 'package:nti_ecommerce/features/home/data/repo/home_repo.dart';
import 'slider_state.dart';

class SliderCubit extends Cubit<SliderState> {
  SliderCubit() : super(SliderInitialState());
  static SliderCubit get(context) => BlocProvider.of(context);

  int currentIndex = 0;

  void onIndexChanged(int newIndex) {
    currentIndex = newIndex;
    emit(HomeSliderChangedState());
  }

  GetSliderResponse? sliderResponse;
  HomeRepo homeRepo = HomeRepo();

  void fetchSlider() async {
    emit(HomeSliderLoadingState());

    var result = await homeRepo.getSlider();

    result.fold(
          (error) {
        emit(HomeSliderErrorState(error: error));
      },
          (GetSliderResponse response) {
        sliderResponse = response;
        emit(HomeSliderSuccessState(sliderResponse: response));
      },
    );
  }
}
