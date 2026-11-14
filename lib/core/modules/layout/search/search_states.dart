import 'package:movies_app/core/models/movie_model.dart';

sealed class SearchStates {}

class SearchInitial extends SearchStates {}
class SearchLoading extends SearchStates {}
class SearchError extends SearchStates {
  final String message ;
  SearchError(this.message);
}
class SearchSuccess extends SearchStates {
  final List<MovieModel> movies;
  SearchSuccess(this.movies);
}
