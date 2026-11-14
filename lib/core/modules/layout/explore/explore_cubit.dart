import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../network/http_requests_service.dart';
import 'explore_states.dart';

class ExploreCubit extends Cubit<ExploreStates> {
  ExploreCubit() : super(ExploreLoading());

  Future<void> getMoviesByGenre (String genreName) async {
    emit(ExploreLoading());
    try{
      final movies = await HttpRequestsService.getAllMovies(genreName);
      emit(ExploreSuccess(movies));
    }catch(e){
      emit(ExploreError(e.toString()));
    }

  }

}




