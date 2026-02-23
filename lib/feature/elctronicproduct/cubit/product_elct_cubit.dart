import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:project_store/feature/elctronicproduct/model/data.dart';
import 'package:project_store/feature/elctronicproduct/model/model.dart';

part 'product_elct_state.dart';

class ProductElctCubit extends Cubit<ProductElctState> {
  ProductElctCubit() : super(ProductElctInitial());
  getCubit() async{
    emit(ProductElctLoading());
    emit(ProductElctSuccess(prod:await ElctronicData.getData()));
  }
}
