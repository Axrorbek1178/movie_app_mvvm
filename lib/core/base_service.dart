abstract class BaseService {
  final String apiKey = '?api_key=f92e76e439f906df61bde6cdc4e60d3f';
  final String baseUrl = 'https://api.themoviedb.org/3/movie/';

  Future<dynamic> getResponse(String url);
}
