import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dots_indicator/dots_indicator.dart';
import 'package:nti_ecommerce/features/splash/cubit/onboarding_cubit.dart';
import 'package:nti_ecommerce/features/splash/cubit/onboarding_state.dart';
import 'package:nti_ecommerce/features/splash/views/get_started.dart';
import 'package:nti_ecommerce/features/splash/views/widgets/custom_onboarding.dart';
import 'package:nti_ecommerce/core/utils/app_colors.dart';

class OnboardingView extends StatelessWidget {
  const OnboardingView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => OnboardingCubit(),
      child: BlocBuilder<OnboardingCubit, OnboardingState>(
        builder: (context, state) {
          var cubit = OnboardingCubit.get(context);
          return Scaffold(
            body: SafeArea(
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(20),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                      GestureDetector(
                        onTap: () => cubit.skip(),
                        child: Text(
                          "Skip",
                          style: TextStyle(
                            color: AppColor.black,
                            fontWeight: FontWeight.w600,
                            fontSize: 18,
                          ),
                        ),
                      ),
                    ],),
                  ),
                  Expanded(
                    child: PageView(
                      controller: cubit.controller,
                      physics: const BouncingScrollPhysics(),
                      onPageChanged: (value) {
                        cubit.changePage(value);
                      },
                      children: const [
                        OnboardPage(
                          image: "assets/onboarding1.png",
                          title: "Choose Your Product",
                          description:
                              "Amet minim mollit non deserunt ullamco est\nsit aliqua dolor do amet sint.",
                        ),
                        OnboardPage(
                          image: "assets/onboarding2.png",
                          title: "Make Payment",
                          description:
                              "Amet minim mollit non deserunt ullamco est\nsit aliqua dolor do amet sint.",
                        ),
                        OnboardPage(
                          image: "assets/onboarding3.png",
                          title: "Get Your Order",
                          description:
                              "Amet minim mollit non deserunt ullamco est\nsit aliqua dolor do amet sint.",
                        ),
                      ],
                    ),
                  ),
              
                  const SizedBox(height: 15),
              
                  DotsIndicator(
                    dotsCount: 3,
                    position: cubit.currentIndex.toDouble(),
                    decorator: DotsDecorator(
                      activeColor: AppColor.black,
                      color: AppColor.lightGrey,
                      size: const Size(9, 9),
                      activeSize: const Size(18, 9),
                      activeShape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(5),
                      ),
                    ),
                    onTap: (index) {
                      cubit.controller.animateToPage(
                        index.toInt(),
                        duration: const Duration(milliseconds: 200),
                        curve: Curves.easeInOut,
                      );
                    },
                  ),
              
                  const SizedBox(height: 25),
              
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        GestureDetector(
                          onTap: () => cubit.previousPage(),
                          child: Text(
                            "Prev",
                            style: TextStyle(
                              color: AppColor.lightGrey,
                              fontWeight: FontWeight.bold,
                              fontSize: 20,
                            ),
                          ),
                        ),
                        TextButton(
                          onPressed: () {
                            if (cubit.currentIndex == 2) {
                              Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => GetStartedView(),));
                            } else {
                              cubit.nextPage();
                            }
                          },
                          child: Text(
                            cubit.currentIndex == 2 ? "Get Started" : "Next",
                            style: const TextStyle(color: AppColor.primary, fontSize: 20,fontWeight: FontWeight.bold),
                          ),
                        ),
                      ],
                    ),
                  ),
              
                  const SizedBox(height: 25),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
