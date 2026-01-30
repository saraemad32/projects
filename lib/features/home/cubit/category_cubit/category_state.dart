import 'package:nti_ecommerce/features/home/data/model/get_category_model.dart';

abstract class CategoryState{}
class CategoryInitialState extends CategoryState {}
class CategoryLoadingState extends CategoryState{}
class GetCategoriesIndexChangedState extends CategoryState {}
class CategorySuccessState extends CategoryState{
   final List<Categories> categories;
  CategorySuccessState({required this.categories});
}
class CategoryErrorState extends CategoryState{
   final String error;
  CategoryErrorState({required this.error});

}