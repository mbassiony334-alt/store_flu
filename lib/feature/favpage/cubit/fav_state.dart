part of 'fav_cubit.dart';

@immutable
sealed class FavState {}

final class FavInitial extends FavState {}

final class Favloading extends FavState {}

final class FavAddFav extends FavState {}

final class FavGetFav extends FavState {
  final List<Product> list;

  FavGetFav({required this.list});
}
final class FavDel extends FavState {}
