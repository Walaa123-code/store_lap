import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'core/bloc_ob.dart';
import 'features/my_app/my_app.dart';

void main() {
  MyBlocObserver ob = MyBlocObserver();
  Bloc.observer = ob;

  runApp(const MyApp());
}