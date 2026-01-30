
import 'package:nti_ecommerce/features/home/data/model/get_slider.dart';

abstract class SliderState {}
class SliderInitialState extends SliderState {}
class HomeSliderChangedState extends SliderState{}

class HomeSliderLoadingState extends SliderState{}
class HomeSliderSuccessState extends SliderState{
  final GetSliderResponse sliderResponse;
  HomeSliderSuccessState({required this.sliderResponse});
}
class HomeSliderErrorState extends SliderState{
  final String error;
  HomeSliderErrorState({required this.error});

}