import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:product_laptop/features/favorite/cubit/fav_cubit.dart';

import '../../../cart/cubit/cart_cubit.dart';
import '../../cubit/fav_state.dart';

class FavoriteScreen extends StatelessWidget {
  const FavoriteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          toolbarHeight: 80,
          title: Text("Favorite"),
        ),
        body: BlocBuilder<FavCubit, FavState>(builder: (context, state) {
          if (state is FavGetSuccessState) {
            return ListView.builder(
              itemCount: state.product.length,
                itemBuilder: (context, index) {
              return
            //   return GridView.builder(
            //       gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            //           crossAxisCount: 2),
            //       itemCount: state.labFav.length,
            //       itemBuilder: (context, index) {
            //         return
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            color: Color(0x3f9dbbb5),
                              borderRadius: BorderRadius.circular(12)),
                          child: Image.network(
                             state.product[index].product![index].image!,
                          ),
                        ),
                        SizedBox(
                          height: 10,
                        ),
                        Text(state.product[index].product![index].name!),
                        SizedBox(
                          height: 5,
                        ),
                        Text(state.product[index].product![index].status!),
                        SizedBox(
                          height: 5,
                        ),
                        Text(' ${state.product[index].product![index].price!.toString()}\$'),
                        SizedBox(
                          height: 15,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            ElevatedButton.icon(
                              onPressed: () {
                                BlocProvider.of<CartCubit>(context)
                                    .addCartCubit( productId: state.product[index].product![index].id!);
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
                                      borderRadius: BorderRadius.circular(12))),
                            ),
                            IconButton(onPressed: (){}, icon: Icon(Icons.delete_outline, size: 25,))
                          ],
                        )
                      ],
                    ),
                  ),
                ),
              );
            });
          }
          return Center(
              child: CircularProgressIndicator(
            color: Colors.teal,
          ));
        }));
  }
}
