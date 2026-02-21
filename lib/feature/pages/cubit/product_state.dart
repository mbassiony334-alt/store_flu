part of 'product_cubit.dart';

@immutable
sealed class ProductState {}

final class ProductInitial extends ProductState {}

final class ProductLoadding extends ProductState {}

final class ProductSuccess extends ProductState {
  final List<Product> list;

  ProductSuccess({required this.list});
  
}
