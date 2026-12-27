<<<<<<< HEAD
// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'fetch_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MovieList _$MovieListFromJson(Map<String, dynamic> json) => MovieList(
  movies: (json['movies'] as List<dynamic>)
      .map((e) => Movies.fromJson(e as Map<String, dynamic>))
      .toList(),
  limit: (json['limit'] as num?)?.toInt(),
  movie_count: (json['movie_count'] as num?)?.toInt(),
);

Map<String, dynamic> _$MovieListToJson(MovieList instance) => <String, dynamic>{
  'movies': instance.movies.map((e) => e.toJson()).toList(),
  'limit': instance.limit,
  'movie_count': instance.movie_count,
};

MovieDetail _$MovieDetailFromJson(Map<String, dynamic> json) => MovieDetail(movie: Movies.fromJson(json['movie'] as Map<String, dynamic>));

Map<String, dynamic> _$MovieDetailToJson(MovieDetail instance) =>
    <String, dynamic>{'movie': instance.movie.toJson()};

Movies _$MoviesFromJson(Map<String, dynamic> json) => Movies(
  url: json['url'] as String? ?? 'N/a',
  title: json['title'] as String? ?? 'N/a',
  id: (json['id'] as num?)?.toInt(),
  year: (json['year'] as num?)?.toInt(),
  rating: (json['rating'] as num?)?.toDouble(),
  runtime: (json['runtime'] as num?)?.toInt(),
  language: json['language'] as String? ?? 'N/a',
  yt_trailer_code: json['yt_trailer_code'] as String? ?? 'N/a',
  description_full: json['description_full'] as String? ?? 'N/a',
  mpa_rating: json['mpa_rating'] as String? ?? 'N/a',
  large_cover_image: json['large_cover_image'] as String? ?? 'N/a',
  medium_cover_image: json['medium_cover_image'] as String? ?? 'N/a',
  small_cover_image: json['small_cover_image'] as String? ?? 'N/a',
  genres: (json['genres'] as List<dynamic>?)?.map((e) => e as String?).toList(),
  cast: (json['cast'] as List<dynamic>?)
      ?.map((e) => Cast.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$MoviesToJson(Movies instance) => <String, dynamic>{
  'url': instance.url,
  'title': instance.title,
  'id': instance.id,
  'year': instance.year,
  'rating': instance.rating,
  'runtime': instance.runtime,
  'language': instance.language,
  'yt_trailer_code': instance.yt_trailer_code,
  'description_full': instance.description_full,
  'mpa_rating': instance.mpa_rating,
  'large_cover_image': instance.large_cover_image,
  'medium_cover_image': instance.medium_cover_image,
  'small_cover_image': instance.small_cover_image,
  'genres': instance.genres,
  'cast': instance.cast?.map((e) => e.toJson()).toList(),
};

Cast _$CastFromJson(Map<String, dynamic> json) => Cast(
  name: json['name'] as String? ?? 'N/a',
  character_name: json['character_name'] as String? ?? 'N/a',
  url_small_image: json['url_small_image'] as String? ?? 'N/a',
);

Map<String, dynamic> _$CastToJson(Cast instance) => <String, dynamic>{
  'name': instance.name,
  'character_name': instance.character_name,
  'url_small_image': instance.url_small_image,
};
=======
// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'fetch_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MovieList _$MovieListFromJson(Map<String, dynamic> json) => MovieList(
  movies: (json['movies'] as List<dynamic>)
      .map((e) => Movies.fromJson(e as Map<String, dynamic>))
      .toList(),
  limit: (json['limit'] as num?)?.toInt(),
  movie_count: (json['movie_count'] as num?)?.toInt(),
);

Map<String, dynamic> _$MovieListToJson(MovieList instance) => <String, dynamic>{
  'movies': instance.movies.map((e) => e.toJson()).toList(),
  'limit': instance.limit,
  'movie_count': instance.movie_count,
};

MovieDetail _$MovieDetailFromJson(Map<String, dynamic> json) => MovieDetail(movie: Movies.fromJson(json['movie'] as Map<String, dynamic>));

Map<String, dynamic> _$MovieDetailToJson(MovieDetail instance) =>
    <String, dynamic>{'movie': instance.movie.toJson()};

Movies _$MoviesFromJson(Map<String, dynamic> json) => Movies(
  url: json['url'] as String? ?? 'N/a',
  title: json['title'] as String? ?? 'N/a',
  id: (json['id'] as num?)?.toInt(),
  year: (json['year'] as num?)?.toInt(),
  rating: (json['rating'] as num?)?.toDouble(),
  runtime: (json['runtime'] as num?)?.toInt(),
  language: json['language'] as String? ?? 'N/a',
  yt_trailer_code: json['yt_trailer_code'] as String? ?? 'N/a',
  description_full: json['description_full'] as String? ?? 'N/a',
  mpa_rating: json['mpa_rating'] as String? ?? 'N/a',
  large_cover_image: json['large_cover_image'] as String? ?? 'N/a',
  medium_cover_image: json['medium_cover_image'] as String? ?? 'N/a',
  small_cover_image: json['small_cover_image'] as String? ?? 'N/a',
  genres: (json['genres'] as List<dynamic>?)?.map((e) => e as String?).toList(),
  cast: (json['cast'] as List<dynamic>?)
      ?.map((e) => Cast.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$MoviesToJson(Movies instance) => <String, dynamic>{
  'url': instance.url,
  'title': instance.title,
  'id': instance.id,
  'year': instance.year,
  'rating': instance.rating,
  'runtime': instance.runtime,
  'language': instance.language,
  'yt_trailer_code': instance.yt_trailer_code,
  'description_full': instance.description_full,
  'mpa_rating': instance.mpa_rating,
  'large_cover_image': instance.large_cover_image,
  'medium_cover_image': instance.medium_cover_image,
  'small_cover_image': instance.small_cover_image,
  'genres': instance.genres,
  'cast': instance.cast?.map((e) => e.toJson()).toList(),
};

Cast _$CastFromJson(Map<String, dynamic> json) => Cast(
  name: json['name'] as String? ?? 'N/a',
  character_name: json['character_name'] as String? ?? 'N/a',
  url_small_image: json['url_small_image'] as String? ?? 'N/a',
);

Map<String, dynamic> _$CastToJson(Cast instance) => <String, dynamic>{
  'name': instance.name,
  'character_name': instance.character_name,
  'url_small_image': instance.url_small_image,
};
>>>>>>> origin/main
