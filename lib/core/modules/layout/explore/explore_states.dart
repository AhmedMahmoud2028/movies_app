import 'package:movies_app/core/models/movie_model.dart';

sealed class ExploreStates {}

class ExploreLoading extends ExploreStates {}

class ExploreError extends ExploreStates {
  final String message;
  ExploreError(this.message);
}

class ExploreSuccess extends ExploreStates {
  final List<MovieModel> movies;
  ExploreSuccess(this.movies);
}