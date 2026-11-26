import 'package:flutter/material.dart';
import 'package:movie_app/Models/movie_model.dart';
import 'package:movie_app/Service/movie_service.dart';

class MovieProvider extends ChangeNotifier {
  Movie? movie;
  Future<void> getAllMovies() async {
    movie = await MovieService.getMovies();
    notifyListeners();
  }
}
