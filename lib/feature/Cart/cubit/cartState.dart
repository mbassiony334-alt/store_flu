part of 'cartCubit.dart';

@immutable
sealed class CartState {}

final class CartInitial extends CartState {}

final class Cartloading extends CartState {}

final class CartAdd extends CartState {}

final class CartSucces extends CartState {
  final List<Product> list;

  CartSucces({required this.list});
}

final class CartDEL extends CartState {}
//final class  CartDel extends CartState {}
