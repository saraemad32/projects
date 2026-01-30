import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nti_ecommerce/core/utils/app_colors.dart';
import 'package:nti_ecommerce/features/profile/cubit/language_cubit/language_cubit.dart';
import 'package:nti_ecommerce/features/profile/cubit/language_cubit/language_state.dart';

class Setting extends StatelessWidget {
  const Setting({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = LanguageCubit.get(context);

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text("Setting"),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              "Language",
              style: TextStyle(fontSize: 20, color: Colors.black87),
            ),
            BlocBuilder<LanguageCubit, LanguageState>(
              builder: (context, state) {
                final selectedLang = cubit.currentLang;

                return Container(
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    children: [
                      _buildLangButton(
                        context,
                        lang: "AR",
                        isSelected: selectedLang == "AR",
                      ),
                      _buildLangButton(
                        context,
                        lang: "EN",
                        isSelected: selectedLang == "EN",
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLangButton(
      BuildContext context, {
        required String lang,
        required bool isSelected,
      }) {
    return GestureDetector(
      onTap: () {
        LanguageCubit.get(context)
            .changeLanguage(lang.toLowerCase());
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? AppColor.primary : AppColor.secondary,
          borderRadius: BorderRadius.circular(6),
        ),
        child: Text(
          lang,
          style: TextStyle(
            color: isSelected ? AppColor.white : AppColor.black,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
