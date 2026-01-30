import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nti_ecommerce/core/utils/app_colors.dart';
import 'package:nti_ecommerce/features/auth/views/login_view.dart';
import 'package:nti_ecommerce/features/home/views/home_view.dart';
import 'package:nti_ecommerce/features/home/views/items.dart';
import 'package:nti_ecommerce/features/profile/cubit/get_user_cubit/get_user_cubit.dart';
import 'package:nti_ecommerce/features/profile/cubit/get_user_cubit/get_user_state.dart';
import 'package:nti_ecommerce/features/profile/view/setting.dart';
import 'package:nti_ecommerce/features/profile/view/update_profile.dart';
import 'package:nti_ecommerce/features/profile/view/widgets/custom_profile_card.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProfileView extends StatefulWidget {
  const ProfileView({super.key});

  @override
  State<ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView> {
  int _currentIndex = 2;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ProfileCubit()..getProfile(),
      child: Scaffold(
        floatingActionButton: FloatingActionButton(
          onPressed: () {},
          backgroundColor: AppColor.primary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(50),
          ),
          child: const Icon(Icons.shopping_bag, color: AppColor.white),
        ),
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: _currentIndex,
          selectedItemColor: AppColor.primary,
          unselectedItemColor: Colors.grey,
          selectedFontSize: 10,
          unselectedFontSize: 10,
          onTap: (index) {
            setState(() {
              _currentIndex = index;
            });
            if (index == 0) {
              Navigator.pushReplacement(
                  context, MaterialPageRoute(builder: (_) => HomeView()));
            } else if (index == 1) {
              Navigator.pushReplacement(
                  context, MaterialPageRoute(builder: (_) => ItemsView()));
            }
          },
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.shopping_cart_outlined),
              label: 'Items',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_2_outlined),
              label: 'Profile',
            ),
          ],
        ),
        body: BlocBuilder<ProfileCubit, ProfileState>(
          builder: (context, state) {
            if (state is ProfileLoadingState) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is ProfileErrorState) {
              return Center(child: Text(state.error));
            } else if (state is ProfileSuccessState) {
              return SingleChildScrollView(
                padding: const EdgeInsets.symmetric(vertical: 40),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        "Profile",
                        style:
                        TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                      ),
                      const SizedBox(height: 20),
                      CircleAvatar(
                        radius: 50,
                        backgroundImage: state.user.imagePath != null
                            ? NetworkImage(state.user.imagePath!)
                            : const AssetImage("assets/profile.png")
                        as ImageProvider,
                      ),
                      const SizedBox(height: 10),
                      Text(
                        state.user.name ?? 'User full Name',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: AppColor.primary,
                        ),
                      ),
                      const SizedBox(height: 30),
                      CustomProfileCard(
                        onTap: () {
                          Navigator.push(context, MaterialPageRoute(builder: (context) => UpdateProfile(),));
                        },
                          preIcon: const Icon(Icons.person_2_outlined),
                          title: "My Profile",
                          sufIcon: const Icon(Icons.arrow_forward_ios_outlined)),
                      const SizedBox(height: 10),
                       CustomProfileCard(
                          preIcon: Icon(Icons.shopping_bag_outlined),
                          title: "My Orders",
                          sufIcon: Icon(Icons.arrow_forward_ios_outlined)),
                      const SizedBox(height: 10),
                       CustomProfileCard(
                          preIcon: Icon(Icons.favorite_border),
                          title: "My Favourites",
                          sufIcon: Icon(Icons.arrow_forward_ios_outlined)),
                      const SizedBox(height: 10),
                       CustomProfileCard(
                         onTap: () {
                           Navigator.push(context, MaterialPageRoute(builder: (context) => Setting(),));
                         },
                          preIcon: Icon(Icons.settings_outlined),
                          title: "Settings",
                          sufIcon: Icon(Icons.arrow_forward_ios_outlined)),
                      const SizedBox(height: 30),
                      Padding(
                        padding: const EdgeInsets.all(15.0),
                        child: Divider(
                          color:AppColor.primary,
                          thickness: 2,
                        ),
                      ),
                      const SizedBox(height: 50),
                       CustomProfileCard(
                         onTap: () async {
                               final pref = await SharedPreferences.getInstance();
                               await pref.clear();
                               Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => LoginView(),));
                         },
                          preIcon: Icon(Icons.logout_outlined),
                          title: "Log Out",
                          ),

                    ],
                  ),
                ),
              );
            }
            return const SizedBox();
          },
        ),
      ),
    );
  }
}

