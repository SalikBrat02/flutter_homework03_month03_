
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_figma_1/add/ass_state.dart';

import 'add_view_model.dart';

class AddCubit extends Cubit<AddState> {
  final AddViewModel vm;

  AddCubit(this.vm) : super(AddState.initial());

  void save(String text) {
    if (text.trim().isEmpty) {
      emit(state.copyWith(showError: true));
      return;
    }

    vm.addTask(text.trim());
    emit(state.copyWith(isSaved: true, showError: false));
  }

  void clearError() {
    emit(state.copyWith(showError: false));
  }
}