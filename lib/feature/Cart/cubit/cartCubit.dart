import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:project_store/feature/Cart/model/cart.dart';

import 'package:project_store/feature/pages/model/data.dart';

part 'cartState.dart';

class CartCubit extends Cubit<CartState> {
  CartCubit() : super(CartInitial());

  addCart(String id) {
    emit(Cartloading());
    Cartproduct.addcart(productId: id);
    emit(CartAdd());
  }

  getallcart() async {
    emit(Cartloading());

    emit(CartSucces(list: await Cartproduct.getAllcart()));
  }

  delCART({required String id}) {
    emit(Cartloading());
    Cartproduct.delcart(productId: id);
    emit(CartDEL());
    getallcart();
  }
}
