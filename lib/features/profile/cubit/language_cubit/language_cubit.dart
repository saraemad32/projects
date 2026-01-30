import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'language_state.dart';

class LanguageCubit extends Cubit<LanguageState> {
  LanguageCubit() : super(LanguageInitialState(locale: const Locale('en')));

  static LanguageCubit get(context) => BlocProvider.of(context);

  void changeLanguage(String langCode) {
    emit(LanguageChangedState(locale: Locale(langCode)));
  }

  String get currentLang {
    if (state is LanguageChangedState) {
      return (state as LanguageChangedState).locale.languageCode.toUpperCase();
    }
    if (state is LanguageInitialState) {
      return (state as LanguageInitialState).locale.languageCode.toUpperCase();
    }
    return 'EN';
  }
}
