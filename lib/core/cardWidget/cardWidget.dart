// ignore: file_names
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:project_store/feature/Cart/cubit/cartCubit.dart';
import 'package:project_store/feature/favpage/cubit/fav_cubit.dart';
import 'package:project_store/feature/pages/model/data.dart';

class CardWidget extends StatelessWidget {
  const CardWidget({super.key, required this.prod});

  final Product prod;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Card(
        elevation: 6,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// 🖼 الصورة
              ClipRRect(
                borderRadius: BorderRadius.circular(15),
                child: SizedBox(
                  height: 180,
                  width: double.infinity,
                  child: Image.network(
                    prod.image,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        color: Colors.grey.shade200,
                        child: const Icon(
                          Icons.image_not_supported,
                          size: 40,
                          color: Colors.grey,
                        ),
                      );
                    },
                  ),
                ),
              ),

              const Gap(15),

              /// 🏷 العنوان
              Text(
                prod.name,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),

              const Gap(10),

              /// ⭐ التقييم + 💰 السعر
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "\$${prod.price}",
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.green,
                    ),
                  ),
                  Spacer(),

                  IconButton(
                    onPressed: () {
                      context.read<FavCubit>().addfavour(prod.id);
                    },
                    icon: Icon(Icons.favorite, size: 20, color: Colors.red),
                  ),IconButton(
                    onPressed: () {
                      context.read<CartCubit>().addCart(prod.id);
                    },
                    icon: Icon(Icons.shopping_cart, size: 20, color: Colors.lightBlue),
                  ),
                 
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
