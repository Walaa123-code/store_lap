import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:product_laptop/features/favorite/cubit/fav_cubit.dart';
import 'package:product_laptop/features/favorite/view/screen/favorite_screen.dart';
import '../../../cart/cubit/cart_cubit.dart';
import '../../model/lab_model.dart';

class SuccessWidget extends StatelessWidget {
   const SuccessWidget({super.key, required this.product});
  final Product product;
 // final LapModel lapModel;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Card(
            elevation: 4,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(
                color: Color(0x3f9dbbb5),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            product!.name!,
                            style: TextStyle(
                                color: Colors.teal,
                                fontWeight: FontWeight.bold,
                                fontSize: 20),
                          ),
                          IconButton(
                              onPressed: () {
                                context
                                    .read<FavCubit>()
                                    .addFavoriteCubit(id: product.id!);
                                Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) =>
                                            FavoriteScreen()));
                              },
                              icon: Icon(
                                Icons.favorite_border_outlined,
                                size: 25,
                                color: Colors.teal,
                              ))
                        ],
                      ),
                      SizedBox(
                        height: 5,
                      ),
                      Image.network(product.image!),
                      Text(
                        product.description!,
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: 15,
                            fontWeight: FontWeight.w600),
                      ),
                      SizedBox(
                        height: 8,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            ' ${product.price.toString()}\$',
                            style: TextStyle(
                                color: Colors.teal,
                                fontWeight: FontWeight.bold,
                                fontSize: 20),
                          ),
                          ElevatedButton.icon(
                            onPressed: () {
                              BlocProvider.of<CartCubit>(context)
                                  .addCartCubit( productId: product.id!);
                            },
                            icon: Icon(
                              Icons.add_shopping_cart,
                              color: Colors.black,
                              size: 22,
                            ),
                            label: Text("Add To Cart",
                                style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 20,
                                    fontWeight: FontWeight.w500)),
                            style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.teal,
                                foregroundColor: Colors.white,
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(15))),
                          )
                        ],
                      )
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
