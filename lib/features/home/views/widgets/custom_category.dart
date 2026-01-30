import 'package:flutter/material.dart';
class CustomCategory extends StatelessWidget {
  const CustomCategory({super.key, required this.image, required this.text, this.onTap});
  final String image;
  final String text;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        GestureDetector(
          onTap: onTap,
          child: Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              image: DecorationImage(image:
                  NetworkImage(image,),
                fit: BoxFit.cover
              ),
              borderRadius: BorderRadius.circular(30),
            ),
          ),
        ),
        SizedBox(height: 15,),
        Text(text,style: TextStyle(fontSize: 10,fontWeight: FontWeight.w400),)
      ],
    );
  }
}
