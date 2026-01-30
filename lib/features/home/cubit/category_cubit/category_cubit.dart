import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nti_ecommerce/features/home/data/model/get_category_model.dart';
import 'package:nti_ecommerce/features/home/data/repo/home_repo.dart';
import 'category_state.dart';

class CategoryCubit extends Cubit<CategoryState> {
  CategoryCubit() : super(CategoryInitialState());

  static CategoryCubit get(context) => BlocProvider.of(context);
  int selectedCategoryIndex = 0;
  void selectCategory(int index) {
    selectedCategoryIndex = index;
    emit(GetCategoriesIndexChangedState());
  }
  List<Categories> newCategories = [];
  void getCategories() async {
    emit(CategoryLoadingState());
    HomeRepo repo = HomeRepo();
    var result = await repo.getCategoriesRepo();
    result.fold(
      (error) => emit(CategoryErrorState(error: error)),
      (List<Categories> categories) {
        newCategories=categories;
          emit(CategorySuccessState(categories: categories));

        }
    );
  }
}
