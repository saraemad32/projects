import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:nti_ecommerce/features/cart/cubit/cart_cubit.dart';
import 'package:nti_ecommerce/features/home/views/home_view.dart';
import 'package:nti_ecommerce/features/profile/cubit/language_cubit/language_cubit.dart';
import 'package:nti_ecommerce/features/profile/cubit/language_cubit/language_state.dart';
import 'package:nti_ecommerce/features/splash/views/splash_view.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'core/utils/app_colors.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final SharedPreferences prefs = await SharedPreferences.getInstance();
  String? token = prefs.getString('access_token');

  runApp(MyApp(isLoggedIn: token != null));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key, this.isLoggedIn = false});
  final bool isLoggedIn;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => CartCubit()),
        BlocProvider(create: (_) => LanguageCubit()),
      ],
      child: BlocBuilder<LanguageCubit, LanguageState>(
        builder: (context, state) {
          Locale locale = const Locale('en');
          if (state is LanguageChangedState) {
            locale = state.locale;
          } else if (state is LanguageInitialState) {
            locale = state.locale;
          }
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            locale: locale,
            supportedLocales: const [Locale('en'), Locale('ar')],
            localizationsDelegates: const [
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            theme: ThemeData(
              colorScheme: ColorScheme.fromSeed(seedColor: AppColor.primary),
            ),
            home:  SplashView(),
          );
        },
      ),
    );
  }
}
