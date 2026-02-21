import 'package:bloc/bloc.dart';

import 'package:meta/meta.dart';
import 'package:project_store/feature/pages/model/data.dart';
import 'package:project_store/feature/pages/model/model.dart';

part 'product_state.dart';

class ProductCubit extends Cubit<ProductState> {
  ProductCubit() : super(ProductInitial());
  getDataCubit() async {
    emit(ProductLoadding());
    emit(ProductSuccess(list: await ProductApp.getData()));
  }
}
