import 'package:flutter/material.dart';
import 'package:nti_ecommerce/features/home/views/product.dart';

class MostPopularItem extends StatelessWidget {
  const MostPopularItem({
    super.key,
     required this.name,
     required this.description,
     required this.image_path,
     this.price,
     this.rating,
     this.isFavorite,
  });


  final String name;
  final String description;
  final String image_path;
  final double? price;
  final double? rating;
  final bool? isFavorite;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 200,
      height: 350,
      child: Card(
        color: Colors.white,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => Product(
                        data: {
                          'name': name,
                          'description': description,
                          'image_path': image_path,
                          'price': price,
                          'rating': rating,
                          'isFavorite': isFavorite,
                        },
                      ),
                    ),
                  );
                },
                child: Container(
                  width: double.infinity,
                  height: 200,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    image: DecorationImage(
                      image: NetworkImage(image_path),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 5,vertical: 2),
              child: Text(
                name,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w400,
                  color: Colors.black,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 5),
              child: Text(
                description,
                style: TextStyle(fontSize: 12,fontWeight: FontWeight.w400, color: Color(0xff000000)),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 5,vertical: 5),
              child: Text(
                '\$$price',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w400,
                  color: Colors.black,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
