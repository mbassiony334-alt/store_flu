part of 'product_elct_cubit.dart';

@immutable
sealed class ProductElctState {}

final class ProductElctInitial extends ProductElctState {}

final class ProductElctLoading extends ProductElctState {}

final class ProductElctSuccess extends ProductElctState {
  final List<ProductElctronic> prod;

  ProductElctSuccess({required this.prod});
}
