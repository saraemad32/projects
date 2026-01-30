import 'package:flutter/material.dart';

abstract class LanguageState {}

class LanguageInitialState extends LanguageState {
  final Locale locale;
  LanguageInitialState({required this.locale});
}

class LanguageChangedState extends LanguageState {
  final Locale locale;
  LanguageChangedState({required this.locale});
}
