import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:product_laptop/features/auth/cubit/auth_cubit.dart';
import 'package:product_laptop/features/auth/view/screen/login_screen.dart';
import 'package:product_laptop/features/auth/view/screen/register_screen.dart';
import 'package:product_laptop/features/favorite/cubit/fav_cubit.dart';
import '../cart/cubit/cart_cubit.dart';
import '../home_lab/cubit/lab_cubit.dart';

void main() {
  runApp(const MyApp());

}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return
      MultiBlocProvider(
        providers: [
          BlocProvider(create: (context) => LapCubit()..getDataCubit()),
          BlocProvider(create: (context) => CartCubit()..getCartCubit()),
          BlocProvider(create: (context) => FavCubit()),
          BlocProvider(create: (context) => AuthCubit()),
        ],
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          home: RegisterScreen(),

        ),
      );
  }
}
