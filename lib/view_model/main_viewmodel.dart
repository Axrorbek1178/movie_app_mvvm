import 'package:flutter/material.dart';
import 'package:movie_app/core/app_response.dart';
import 'package:movie_app/model/movie.dart';
import 'package:movie_app/model/repositories/popular_repository.dart';

class MainViewModel extends ChangeNotifier {
  ApiResponse _apiResponse = ApiResponse.initial('initial');
  List<Movie> _movies = [];

  List<Movie> get movies {
    return _movies;
  }

  ApiResponse get apiResponse {
    return _apiResponse;
  }

  Future fetchPopular() async {
    try {
      List<Movie> movies = await PopularRepository().fetchPopular();
      _movies = movies;
      _apiResponse = ApiResponse.completed(movies);
    } catch (e) {
      _apiResponse = ApiResponse.error(e.toString());
      print(e);
    }
    notifyListeners();
  }
}
