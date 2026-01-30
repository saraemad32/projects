import 'package:flutter/material.dart';
import 'package:nti_ecommerce/core/utils/app_colors.dart';
import 'package:nti_ecommerce/core/widgets/custom_filled_button.dart';
import 'package:nti_ecommerce/core/widgets/custom_outlin_button.dart';
import 'package:nti_ecommerce/features/auth/views/login_view.dart';
import 'package:nti_ecommerce/features/auth/views/register_view.dart';
class GetStartedView extends StatelessWidget {
  const GetStartedView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        alignment: Alignment.bottomCenter,
        decoration: BoxDecoration(
          image: DecorationImage(image: AssetImage("assets/background.png"), fit: BoxFit.cover),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.5),
              spreadRadius: 5,
              blurRadius: 30,
            )
          ]
        ),
        child: Container(
          width: double.infinity,
          height: 362,
          decoration: BoxDecoration(
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.5),
                  spreadRadius: 5,
                  blurRadius: 50,
                  offset: Offset(0, 10),
                )
              ],

          ),
          child: Column(
            children: [
              Text("You want\nAuthentic, here\nyou go!",style: TextStyle(
                color: AppColor.white,
                fontSize: 34,
                fontWeight: FontWeight.bold,
              ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 10,),
              Text("Find it here,buy it now!",
                style: TextStyle(
                  color: AppColor.white,
                  fontSize: 20,
                  fontWeight: FontWeight.w400,
                  letterSpacing: 1
              ),),
              SizedBox(height: 20,),
              CustomFilledButton(
                width: 279,
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => LoginView(),));
                },
                text: "Login",
              ),
              SizedBox(height: 15,),
              CustomOutlineButton(
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => RegisterView(),));
                },
                text: "Register",
              ),
            ],
          ),
        ),
      ),
    );
  }
}
