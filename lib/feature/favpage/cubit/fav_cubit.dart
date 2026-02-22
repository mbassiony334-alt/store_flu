import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:project_store/feature/favpage/model/datafav.dart';
import 'package:project_store/feature/pages/model/data.dart';

part 'fav_state.dart';

class FavCubit extends Cubit<FavState> {
  FavCubit() : super(FavInitial());

  addfavour(String id) {
    emit(Favloading());
    Fovproduct.addFavourity(productId: id);
    emit(FavAddFav());
  }

  

  getfavour() async {
    emit(Favloading());

    emit(FavGetFav(list: await Fovproduct.getFavourity()));
  }

  delFavour({required String id}) {
    emit(Favloading());
    Fovproduct.delFavourity(productId: id);
    emit(FavDel());
    getfavour();
  }
}
