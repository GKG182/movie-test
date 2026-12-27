<<<<<<< HEAD
import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:http/http.dart' as http;
import 'package:movie_explorer/helper/app_error.dart';
import 'package:movie_explorer/model/fetch_data.dart';

final baseUrl = 'https://movies-api.accel.li/api/v2/';

final String orderedby = 'desc';

class MovieParameter {
  final int page;
  final String orderBy;

  MovieParameter({required this.page, required this.orderBy});
  MovieParameter copyWith({int? page, String? orderBy}) {
    return MovieParameter(
      page: page ?? this.page,
      orderBy: orderBy ?? this.orderBy,
    );
  }

  @override
  bool operator ==(Object other) =>
      other is MovieParameter && other.page == page && other.orderBy == orderBy;

  @override
  int get hashCode => Object.hash(page, orderBy);
}

final watchListProvider = FutureProvider<MovieList>((ref) async {
  try {
    final watchListUrl = '${baseUrl}list_movies.json';
    final url = Uri.parse(watchListUrl);
    final response = await http.get(url).timeout(const Duration(seconds: 10));
    if (response.statusCode != 200)
      throw ApiException.fromStatusCode(response.statusCode);

    final data = jsonDecode(response.body);
    return MovieList.fromJson(data["data"]);
  } catch (e) {
    rethrow;
  }
});

final searchProvider = FutureProvider.autoDispose
    .family<MovieList, MovieParameter>((ref, param) async {
      try {
        final searchUrl =
            '${baseUrl}list_movies.json'
            '?query_term=${Uri.encodeQueryComponent(param.orderBy)}'
            '&limit=20'
            '&page=${param.page}';
        final url = Uri.parse(searchUrl);
        final response = await http
            .get(url)
            .timeout(const Duration(seconds: 10));
        if (response.statusCode != 200)
          throw ApiException.fromStatusCode(response.statusCode);

        final data = jsonDecode(response.body);
        return MovieList.fromJson(data["data"]);
      } catch (e) {
        throw ApiException.fromException(e);
      }
    });

final movieDetailProvider = FutureProvider.family<MovieDetail, int>((
  ref,
  id,
) async {
  try {
    final movieDetailUrl =
        '${baseUrl}movie_details.json?movie_id=$id&with_cast=true';
    final url = Uri.parse(movieDetailUrl);
    final response = await http.get(url).timeout(const Duration(seconds: 10));
    if (response.statusCode != 200)
      throw ApiException.fromStatusCode(response.statusCode);

    final data = jsonDecode(response.body);

    return MovieDetail.fromJson(data["data"]);
  } catch (e) {
    throw ApiException.fromException(e);
  }
});

Future<void> checkImage() async {
  final url = Uri.parse(
    'https://yts.pw/assets/images/movies/crossfire_2026/large-cover.jpg',
  );

  final response = await http.get(
    url,
    headers: {'User-Agent': 'Mozilla/5.0', 'Referer': 'https://yts.pw/'},
  );

  print('Status: ${response.statusCode}');
  print('Content-Type: ${response.headers['content-type']}');
}

//................................................................Latest (Date Added.)............................................
final latestMovieProvider = FutureProvider.family<MovieList, MovieParameter>((
  ref,
  param,
) async {
  try {
    final latestMoviesUrl =
        '${baseUrl}list_movies.json?sort_by=date_added&order_by=${param.orderBy}&limit=20&page=${param.page}';
    final url = Uri.parse(latestMoviesUrl);
    final response = await http.get(url).timeout(const Duration(seconds: 10));
    if (response.statusCode != 200)
      throw ApiException.fromStatusCode(response.statusCode);

    final data = jsonDecode(response.body);
    return MovieList.fromJson(data["data"]);
  } catch (e) {
    throw ApiException.fromException(e);
  }
});

//.................................................................Top Rated Movies..................................................
final topRatedProvider = FutureProvider.family<MovieList, MovieParameter>((
  ref,
  param,
) async {
  try {
    final topRatedUrl =
        '${baseUrl}list_movies.json?sort_by=rating&order_by=${param.orderBy}&limit=20&page=${param.page}';
    final url = Uri.parse(topRatedUrl);
    final response = await http.get(url).timeout(const Duration(seconds: 10));
    if (response.statusCode != 200)
      throw ApiException.fromStatusCode(response.statusCode);

    final data = jsonDecode(response.body);
    return MovieList.fromJson(data["data"]);
  } catch (e) {
    throw ApiException.fromException(e);
  }
});

//.................................................................Top Rated Movies..................................................
final mostDownloadProvider = FutureProvider.family<MovieList, MovieParameter>((
  ref,
  param,
) async {
  try {
    final mostDownloadUrl =
        '${baseUrl}list_movies.json?sort_by=download_count&order_by=${param.orderBy}&limit=20&page=${param.page}';
    final url = Uri.parse(mostDownloadUrl);
    final response = await http.get(url).timeout(const Duration(seconds: 10));
    if (response.statusCode != 200)
      throw ApiException.fromStatusCode(response.statusCode);

    final data = jsonDecode(response.body);
    return MovieList.fromJson(data["data"]);
  } catch (e) {
    throw ApiException.fromException(e);
  }
});

//............................................................Parametes.....................................
final mostDownloadParamProvider = StateProvider<MovieParameter>(
  (ref) => MovieParameter(page: 1, orderBy: 'desc'),
);
final topRatedParamProvider = StateProvider<MovieParameter>(
  (ref) => MovieParameter(page: 1, orderBy: 'desc'),
);
final latestParamProvider = StateProvider<MovieParameter>(
  (ref) => MovieParameter(page: 1, orderBy: 'desc'),
);
final searchParamProvider = StateProvider<MovieParameter>(
  (ref) => MovieParameter(page: 1, orderBy: ''),
);
final generParamProvider = StateProvider<MovieParameter>(
  (ref) => MovieParameter(page: 1, orderBy: 'All'),
);

final fetchListMovies = FutureProvider.family<MovieList, MovieParameter>((
  ref,
  param,
) async {
  try {
    final queryParameters = <String, String>{
      'limit': '20',
      'page': param.page.toString(),
    };

    if (param.orderBy.trim().toLowerCase() != 'all') {
      queryParameters['genre'] = param.orderBy.trim();
    }

    final url = Uri.https(
      'movies-api.accel.li',
      '/api/v2/list_movies.json',
      queryParameters,
    );

    final response = await http.get(url).timeout(const Duration(seconds: 25));
    if (response.statusCode != 200)
      throw ApiException.fromStatusCode(response.statusCode);

    final data = jsonDecode(response.body);
    return MovieList.fromJson(data['data']);
  } catch (e) {
    throw ApiException.fromException(e);
  }
});

final genresProvider = StateProvider<Set<String>>((ref) => {"All"});
=======
import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:http/http.dart' as http;
import 'package:movie_explorer/helper/app_error.dart';
import 'package:movie_explorer/model/fetch_data.dart';

final baseUrl = 'https://movies-api.accel.li/api/v2/';

final String orderedby = 'desc';

class MovieParameter {
  final int page;
  final String orderBy;

  MovieParameter({required this.page, required this.orderBy});
  MovieParameter copyWith({int? page, String? orderBy}) {
    return MovieParameter(
      page: page ?? this.page,
      orderBy: orderBy ?? this.orderBy,
    );
  }

  @override
  bool operator ==(Object other) =>
      other is MovieParameter && other.page == page && other.orderBy == orderBy;

  @override
  int get hashCode => Object.hash(page, orderBy);
}

final watchListProvider = FutureProvider<MovieList>((ref) async {
  try {
    final watchListUrl = '${baseUrl}list_movies.json';
    final url = Uri.parse(watchListUrl);
    final response = await http.get(url).timeout(const Duration(seconds: 10));
    if (response.statusCode != 200)
      throw ApiException.fromStatusCode(response.statusCode);

    final data = jsonDecode(response.body);
    return MovieList.fromJson(data["data"]);
  } catch (e) {
    rethrow;
  }
});

final searchProvider = FutureProvider.autoDispose
    .family<MovieList, MovieParameter>((ref, param) async {
      try {
        final searchUrl =
            '${baseUrl}list_movies.json'
            '?query_term=${Uri.encodeQueryComponent(param.orderBy)}'
            '&limit=20'
            '&page=${param.page}';
        final url = Uri.parse(searchUrl);
        final response = await http
            .get(url)
            .timeout(const Duration(seconds: 10));
        if (response.statusCode != 200)
          throw ApiException.fromStatusCode(response.statusCode);

        final data = jsonDecode(response.body);
        return MovieList.fromJson(data["data"]);
      } catch (e) {
        throw ApiException.fromException(e);
      }
    });

final movieDetailProvider = FutureProvider.family<MovieDetail, int>((
  ref,
  id,
) async {
  try {
    final movieDetailUrl =
        '${baseUrl}movie_details.json?movie_id=$id&with_cast=true';
    final url = Uri.parse(movieDetailUrl);
    final response = await http.get(url).timeout(const Duration(seconds: 10));
    if (response.statusCode != 200)
      throw ApiException.fromStatusCode(response.statusCode);

    final data = jsonDecode(response.body);

    return MovieDetail.fromJson(data["data"]);
  } catch (e) {
    throw ApiException.fromException(e);
  }
});

Future<void> checkImage() async {
  final url = Uri.parse(
    'https://yts.pw/assets/images/movies/crossfire_2026/large-cover.jpg',
  );

  final response = await http.get(
    url,
    headers: {'User-Agent': 'Mozilla/5.0', 'Referer': 'https://yts.pw/'},
  );

  print('Status: ${response.statusCode}');
  print('Content-Type: ${response.headers['content-type']}');
}

//................................................................Latest (Date Added.)............................................
final latestMovieProvider = FutureProvider.family<MovieList, MovieParameter>((
  ref,
  param,
) async {
  try {
    final latestMoviesUrl =
        '${baseUrl}list_movies.json?sort_by=date_added&order_by=${param.orderBy}&limit=20&page=${param.page}';
    final url = Uri.parse(latestMoviesUrl);
    final response = await http.get(url).timeout(const Duration(seconds: 10));
    if (response.statusCode != 200)
      throw ApiException.fromStatusCode(response.statusCode);

    final data = jsonDecode(response.body);
    return MovieList.fromJson(data["data"]);
  } catch (e) {
    throw ApiException.fromException(e);
  }
});

//.................................................................Top Rated Movies..................................................
final topRatedProvider = FutureProvider.family<MovieList, MovieParameter>((
  ref,
  param,
) async {
  try {
    final topRatedUrl =
        '${baseUrl}list_movies.json?sort_by=rating&order_by=${param.orderBy}&limit=20&page=${param.page}';
    final url = Uri.parse(topRatedUrl);
    final response = await http.get(url).timeout(const Duration(seconds: 10));
    if (response.statusCode != 200)
      throw ApiException.fromStatusCode(response.statusCode);

    final data = jsonDecode(response.body);
    return MovieList.fromJson(data["data"]);
  } catch (e) {
    throw ApiException.fromException(e);
  }
});

//.................................................................Top Rated Movies..................................................
final mostDownloadProvider = FutureProvider.family<MovieList, MovieParameter>((
  ref,
  param,
) async {
  try {
    final mostDownloadUrl =
        '${baseUrl}list_movies.json?sort_by=download_count&order_by=${param.orderBy}&limit=20&page=${param.page}';
    final url = Uri.parse(mostDownloadUrl);
    final response = await http.get(url).timeout(const Duration(seconds: 10));
    if (response.statusCode != 200)
      throw ApiException.fromStatusCode(response.statusCode);

    final data = jsonDecode(response.body);
    return MovieList.fromJson(data["data"]);
  } catch (e) {
    throw ApiException.fromException(e);
  }
});

//............................................................Parametes.....................................
final mostDownloadParamProvider = StateProvider<MovieParameter>(
  (ref) => MovieParameter(page: 1, orderBy: 'desc'),
);
final topRatedParamProvider = StateProvider<MovieParameter>(
  (ref) => MovieParameter(page: 1, orderBy: 'desc'),
);
final latestParamProvider = StateProvider<MovieParameter>(
  (ref) => MovieParameter(page: 1, orderBy: 'desc'),
);
final searchParamProvider = StateProvider<MovieParameter>(
  (ref) => MovieParameter(page: 1, orderBy: ''),
);
final generParamProvider = StateProvider<MovieParameter>(
  (ref) => MovieParameter(page: 1, orderBy: 'All'),
);

final fetchListMovies = FutureProvider.family<MovieList, MovieParameter>((
  ref,
  param,
) async {
  try {
    final queryParameters = <String, String>{
      'limit': '20',
      'page': param.page.toString(),
    };

    if (param.orderBy.trim().toLowerCase() != 'all') {
      queryParameters['genre'] = param.orderBy.trim();
    }

    final url = Uri.https(
      'movies-api.accel.li',
      '/api/v2/list_movies.json',
      queryParameters,
    );

    final response = await http.get(url).timeout(const Duration(seconds: 25));
    if (response.statusCode != 200)
      throw ApiException.fromStatusCode(response.statusCode);

    final data = jsonDecode(response.body);
    return MovieList.fromJson(data['data']);
  } catch (e) {
    throw ApiException.fromException(e);
  }
});

final genresProvider = StateProvider<Set<String>>((ref) => {"All"});
>>>>>>> origin/main
