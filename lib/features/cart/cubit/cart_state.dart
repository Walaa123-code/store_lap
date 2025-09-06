
import 'package:product_laptop/features/home_lab/model/lab_model.dart';

sealed class CartState {}

final class CartInitial extends CartState {}

final class CartLoading extends CartState {}

final class CartSuccessState extends CartState {}

final class CartRemoveState extends CartState {
  final List<LapModel> product;
  CartRemoveState({required this.product});
}

final class CartGetState extends CartState {
  final List<LapModel> product;
  CartGetState({required this.product});
}