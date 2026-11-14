import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movies_app/core/network/http_requests_service.dart';
import '../../../models/movie_model.dart';
import 'search_states.dart';

class SearchCubit extends Cubit<SearchStates> {
  Timer? _debounceTimer;

  SearchCubit() : super(SearchInitial());

  void searchMovies(String query) {
    if (query.trim().isEmpty) {
      _debounceTimer?.cancel();
      emit(SearchInitial());
      return;
    }

    if (_debounceTimer?.isActive ?? false) {
      _debounceTimer?.cancel();
    }

    _debounceTimer = Timer(const Duration(milliseconds: 500), () async {
      emit(SearchLoading());

      try {
         List<MovieModel> movies = await HttpRequestsService.getSearchMovie(query);
        emit(SearchSuccess(movies));
      } catch (e) {
        emit(SearchError(e.toString()));
      }
    });
  }

  @override
  Future<void> close() {
    _debounceTimer?.cancel();
    return super.close();
  }
}