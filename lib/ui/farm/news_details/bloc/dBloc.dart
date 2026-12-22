import 'package:flutter_bloc/flutter_bloc.dart';

import 'dEvent.dart';
import 'dState.dart';

class DetailBloc extends Bloc<NewsDetailEvent, DetailState> {
  DetailBloc(super.initialState) {
    on<SelectNewsForDetail>((event, emit) {
      try {
        emit(LoadedArticle(selectedArticle: event.article));
      } catch (_) {
        emit(FailureDetail());
      }
    });
  }
}
