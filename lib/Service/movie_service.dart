import 'package:dio/dio.dart';
import 'package:movie_app/Models/movie_model.dart';

class MovieService {
  static Dio dio = Dio();
  static Future<Movie> getMovies() async {
    try {
      Response response = await dio.get(
        "https://apimovie.runasp.net/api/Movies",
      );
      return Movie.fromJson(response.data);
    } on DioException catch (error) {
      throw Exception(error.message);
    } on Exception catch (error) {
      throw Exception(error.toString());
    }
  }
}
