import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movies_app/core/models/movie_model.dart';
import '../../../network/http_requests_service.dart';
import 'movie_details_states.dart';

class MovieDetailsCubit extends Cubit<MovieDetailsStates> {
  MovieDetailsCubit() : super(MovieDetailsInitial());

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  Future<void> getMovieDetails(MovieModel movie) async {
    emit(MovieDetailsLoading());
    try {
      final movieId = movie.id is int ? movie.id as int : int.parse(movie.id.toString());
       final movieDetails = await HttpRequestsService.getMovieDetails(movieId);
       final similarMovies = await HttpRequestsService.getMovieSuggestions(movieId);

      bool isFav = false;
      final userId = _auth.currentUser?.uid;

      if (userId != null) {
        final docSnapshot = await _firestore
            .collection('users')
            .doc(userId)
            .collection('wishlist')
            .doc(movie.id.toString())
            .get();

        isFav = docSnapshot.exists;
      }

      emit(
        MovieDetailsSuccess(
          movieDetails: movieDetails,
          similarMovies: similarMovies,
          isFavorite: isFav,
        ),
      );
    } catch (e) {
      emit(MovieDetailsError("$e")); /// very Important
    }
  }

  Future<void> toggleWishlist(MovieModel movie) async {
    final currentState = state;
    if (currentState is MovieDetailsSuccess) {
      final newFavoriteStatus = !currentState.isFavorite;
      final userId = _auth.currentUser?.uid;

      if (userId != null) {
        try {
          final docRef = _firestore
              .collection('users')
              .doc(userId)
              .collection('wishlist')
              .doc(movie.id.toString());

          if (newFavoriteStatus) {
            await docRef.set({
              'id': movie.id,
              'title': movie.title,
              'medium_cover_image': movie.mediumCoverImage, /// important
              'rating': movie.rating,
              'year': movie.year,
              'addedAt': FieldValue.serverTimestamp(),
            });
          } else {
            await docRef.delete();
          }

          emit(currentState.copyWith(isFavorite: newFavoriteStatus));
        } catch (e) {
        //
        }
      }
    }
  }
}